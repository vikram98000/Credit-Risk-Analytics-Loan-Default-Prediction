-- =====================================================================
-- Credit Risk Analytics | Step 1: create database, table, and load data
-- Run from the repo folder so the relative CSV path resolves:
--   mysql --local-infile=1 -u root -p < sql/01_create_and_load.sql
-- Server must allow it: SET GLOBAL local_infile = 1;
-- =====================================================================
CREATE DATABASE IF NOT EXISTS credit_risk;
USE credit_risk;

DROP TABLE IF EXISTS credit_train;

CREATE TABLE credit_train (
    borrower_id        INT AUTO_INCREMENT PRIMARY KEY,
    default_flag       TINYINT        NOT NULL,   -- SeriousDlqin2yrs (1 = defaulted)
    revolving_util     DECIMAL(14,6),             -- RevolvingUtilizationOfUnsecuredLines
    age                INT,
    late_30_59         INT,                       -- times 30-59 days past due
    debt_ratio         DECIMAL(16,6),
    monthly_income     DECIMAL(14,2),
    open_credit_lines  INT,
    late_90_plus       INT,                       -- times 90+ days late
    real_estate_loans  INT,
    late_60_89         INT,                       -- times 60-89 days past due
    dependents         DECIMAL(4,1)
);

-- The repo CSV uses Windows line endings (\r\n)
LOAD DATA LOCAL INFILE 'credit_cleaned.csv'
INTO TABLE credit_train
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(default_flag, revolving_util, age, late_30_59, debt_ratio, monthly_income,
 open_credit_lines, late_90_plus, real_estate_loans, late_60_89, dependents);

-- Sanity check: expect 150,000 rows and a 6.68% default rate
SELECT COUNT(*) AS borrowers,
       SUM(default_flag) AS defaults,
       ROUND(100 * AVG(default_flag), 2) AS default_rate_pct
FROM credit_train;
