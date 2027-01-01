# Credit Risk Analytics & Loan Default Prediction

Analysis of 150,000 borrower records to identify the factors behind loan default, with SQL risk analysis, machine learning models and an interactive Power BI dashboard.

## Objectives
- Analyse borrower behaviour and credit risk patterns
- Identify the main factors contributing to loan default
- Build and compare machine learning models
- Build a Power BI dashboard for business insights

## Dataset
- 150,000 borrower records, 10 financial and behavioural features
- Target variable `SeriousDlqin2yrs`: 0 = non-default, 1 = default
- Default rate: 6.68% (10,026 defaults), so the target is imbalanced

## Tools & Technologies
Python (Pandas, Scikit-learn) · MySQL · Power BI · Excel

## Data Preparation
- Removed unnecessary columns
- Handled missing values using median imputation
- Exploratory data analysis and correlation analysis

## SQL Analysis (MySQL)
The `sql/` folder contains three scripts that load the cleaned data into MySQL and analyse default risk. Results are saved in [`sql/query_results.md`](sql/query_results.md).

| Script | Purpose |
|---|---|
| `01_create_and_load.sql` | Creates the database and table, loads `credit_cleaned.csv`, checks row count and default rate |
| `02_data_quality_checks.sql` | Checks missing values, outliers and age range |
| `03_risk_analysis.sql` | Default rate by utilisation, age and delinquency history; risk deciles and lift; cumulative defaults captured; ranked risk segments |

SQL concepts used: CASE, GROUP BY, HAVING, CTEs, subqueries, and the `NTILE`, `SUM() OVER` and `RANK` window functions.

**Findings from the SQL analysis**
- Default rate rises from 2.02% (0-20% credit utilisation) to 21.08% (80%+ utilisation)
- Borrowers 90+ days late four or more times default 62.54% of the time, versus 4.63% for those never 90+ days late
- The top 20% of borrowers by utilisation account for 59.5% of all defaults
- Default rate falls with age: 11.73% for ages 18-29 versus 3.10% for 60+
- Data quality: 28,877 rows have a debt ratio above 10x (maximum 329,664), which distorts the average debt ratio of 353.01; the median or a capped value is a better summary

**How to run**: clone the repo, then from the repo folder run `mysql --local-infile=1 -u root -p < sql/01_create_and_load.sql`, followed by scripts 02 and 03. The server must allow local infile (`SET GLOBAL local_infile = 1;`).

## Machine Learning Models
Stratified 80/20 train-test split.

| Model | ROC-AUC |
|---|---|
| Logistic Regression | 0.714 |
| Decision Tree | 0.845 |
| Random Forest (best) | 0.867 |

Random Forest: accuracy 93.77%, precision 62.41%, recall 17.06%, F1 26.79%.

## Key Findings
- Previous 90-day delinquency was the strongest predictor of default
- High credit utilisation significantly increased default risk
- Delinquency history and debt burden were the major risk drivers

**Top features (Random Forest):** `NumberOfTimes90DaysLate`, `RevolvingUtilizationOfUnsecuredLines`, `NumberOfTime60-89DaysPastDueNotWorse`, `NumberOfTime30-59DaysPastDueNotWorse`, `DebtRatio`

## Power BI Dashboard
- **Page 1, Executive Summary:** borrower distribution, age group, debt ratio and credit utilisation analysis
- **Page 2, Risk Driver Analysis:** delinquency impact, age risk, income and debt burden
- **Page 3, Model Performance:** model comparison and feature importance

## Limitations
- High accuracy largely reflects class imbalance. The model identifies only about 17% of actual defaults (recall), so it would need threshold tuning or resampling before any real use.
- The model was evaluated on a single train-test split and has not been deployed.

## Conclusion
Random Forest gave the best ROC-AUC (0.867) and ranks borrowers by risk well, while delinquency history and credit utilisation emerged as the clearest risk drivers in both the SQL analysis and the model.
