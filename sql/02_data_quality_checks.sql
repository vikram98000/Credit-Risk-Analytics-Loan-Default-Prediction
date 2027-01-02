-- Credit Risk Analytics | Step 2: data quality checks
USE credit_risk;

-- 1. Missing values and duplicates
SELECT SUM(monthly_income IS NULL) AS null_income,
       SUM(dependents IS NULL)     AS null_dependents
FROM credit_train;

-- 2. Outliers that distort averages (utilisation above 100%, extreme debt ratios)
SELECT SUM(revolving_util > 1)  AS util_above_100pct,
       SUM(debt_ratio > 10)     AS debt_ratio_above_10x,
       ROUND(AVG(debt_ratio),2) AS avg_debt_ratio,
       MAX(debt_ratio)          AS max_debt_ratio
FROM credit_train;

-- 3. Age range sanity
SELECT MIN(age) AS min_age, MAX(age) AS max_age, SUM(age < 18) AS under_18
FROM credit_train;
