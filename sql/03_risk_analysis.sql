-- Credit Risk Analytics | Step 3: risk-factor analysis
USE credit_risk;

-- 1. Overall portfolio KPIs
SELECT COUNT(*)                            AS borrowers,
       SUM(default_flag)                   AS defaults,
       ROUND(100 * AVG(default_flag), 2)   AS default_rate_pct,
       ROUND(AVG(monthly_income), 0)       AS avg_monthly_income
FROM credit_train;

-- 2. Default rate by credit-utilisation band (CASE + GROUP BY)
SELECT CASE WHEN revolving_util < 0.2 THEN '1. 0-20%'
            WHEN revolving_util < 0.4 THEN '2. 20-40%'
            WHEN revolving_util < 0.6 THEN '3. 40-60%'
            WHEN revolving_util < 0.8 THEN '4. 60-80%'
            ELSE '5. 80%+' END                   AS utilisation_band,
       COUNT(*)                                  AS borrowers,
       SUM(default_flag)                         AS defaults,
       ROUND(100 * AVG(default_flag), 2)         AS default_rate_pct
FROM credit_train
GROUP BY utilisation_band
ORDER BY utilisation_band;

-- 3. Default rate by age group, keeping only groups with 1,000+ borrowers (HAVING)
SELECT CASE WHEN age < 30 THEN '18-29'
            WHEN age < 40 THEN '30-39'
            WHEN age < 50 THEN '40-49'
            WHEN age < 60 THEN '50-59'
            ELSE '60+' END                       AS age_group,
       COUNT(*)                                  AS borrowers,
       ROUND(100 * AVG(default_flag), 2)         AS default_rate_pct
FROM credit_train
GROUP BY age_group
HAVING COUNT(*) >= 1000
ORDER BY age_group;

-- 4. Default rate by prior 90+ day delinquency history (CTE)
WITH history AS (
    SELECT CASE WHEN late_90_plus = 0 THEN '0 times'
                WHEN late_90_plus = 1 THEN '1 time'
                WHEN late_90_plus BETWEEN 2 AND 3 THEN '2-3 times'
                ELSE '4+ times' END AS late_90_group,
           default_flag
    FROM credit_train
)
SELECT late_90_group,
       COUNT(*)                          AS borrowers,
       ROUND(100 * AVG(default_flag), 2) AS default_rate_pct
FROM history
GROUP BY late_90_group
ORDER BY default_rate_pct;

-- 5. Risk lift by utilisation decile (CTE + NTILE window function)
--    lift = decile default rate / overall default rate
--    Note: many borrowers share the same utilisation value, so NTILE splits ties
--    arbitrarily; read deciles as approximate, not exact boundaries.
WITH deciles AS (
    SELECT default_flag,
           NTILE(10) OVER (ORDER BY revolving_util) AS util_decile
    FROM credit_train
),
decile_rates AS (
    SELECT util_decile,
           COUNT(*)          AS borrowers,
           SUM(default_flag) AS defaults,
           AVG(default_flag) AS default_rate
    FROM deciles
    GROUP BY util_decile
)
SELECT util_decile,
       borrowers,
       defaults,
       ROUND(100 * default_rate, 2)                                         AS default_rate_pct,
       ROUND(default_rate / (SELECT AVG(default_flag) FROM credit_train), 2) AS lift_vs_overall
FROM decile_rates
ORDER BY util_decile;

-- 6. Cumulative share of all defaults captured as risk rises (window function)
WITH deciles AS (
    SELECT default_flag,
           NTILE(10) OVER (ORDER BY revolving_util DESC) AS risk_tier   -- 1 = highest utilisation
    FROM credit_train
),
tier_defaults AS (
    SELECT risk_tier, SUM(default_flag) AS defaults
    FROM deciles
    GROUP BY risk_tier
)
SELECT risk_tier,
       defaults,
       ROUND(100 * SUM(defaults) OVER (ORDER BY risk_tier)
                 / SUM(defaults) OVER (), 1) AS cumulative_pct_of_defaults
FROM tier_defaults
ORDER BY risk_tier;

-- 7. Highest-risk segments: utilisation band x delinquency, ranked (subquery + RANK)
SELECT *
FROM (
    SELECT CASE WHEN revolving_util >= 0.8 THEN 'High utilisation (80%+)' ELSE 'Lower utilisation' END AS util_segment,
           CASE WHEN late_90_plus > 0 THEN 'Has 90+ day late' ELSE 'No 90+ day late' END AS delinquency_segment,
           COUNT(*)                                 AS borrowers,
           ROUND(100 * AVG(default_flag), 2)        AS default_rate_pct,
           RANK() OVER (ORDER BY AVG(default_flag) DESC) AS risk_rank
    FROM credit_train
    GROUP BY util_segment, delinquency_segment
) ranked
ORDER BY risk_rank;
