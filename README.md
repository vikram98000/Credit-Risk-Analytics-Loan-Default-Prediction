# Credit-Risk-Analytics-Loan-Default-Prediction

Project Overview

This project analyzes borrower credit data to identify key factors influencing loan default risk and develops machine learning models to predict potential defaults.

Objectives
Analyze borrower behavior and credit risk patterns
Identify major factors contributing to loan defaults
Build and compare machine learning models
Develop an interactive Power BI dashboard for business insights
Dataset
150,000 borrower records
10 financial and behavioral features
Target Variable: SeriousDlqin2yrs
0 = Non-Default
1 = Default
Tools & Technologies
Python
Pandas
Scikit-learn
Power BI
Excel
Data Preparation
Removed unnecessary columns
Handled missing values using median imputation
Performed exploratory data analysis
Conducted correlation analysis
Machine Learning Models
Model	ROC-AUC
Logistic Regression	0.714
Decision Tree	0.845
Random Forest	0.867
Best Model

Random Forest

Accuracy: 93.77%
Precision: 62.41%
Recall: 17.06%
F1 Score: 26.79%
ROC-AUC: 0.867
Key Findings
Default rate across borrowers was 6.68%
Previous 90-day delinquency was the strongest predictor of default
High credit utilization significantly increased default risk
Delinquency history and debt burden were major risk drivers
Feature Importance
NumberOfTimes90DaysLate
RevolvingUtilizationOfUnsecuredLines
NumberOfTime60-89DaysPastDueNotWorse
NumberOfTime30-59DaysPastDueNotWorse
DebtRatio
Power BI Dashboard
Page 1: Executive Summary
Borrower Distribution
Age Group Analysis
Debt Ratio Analysis
Credit Utilization Analysis
Page 2: Risk Driver Analysis
Delinquency Impact Analysis
Age Risk Analysis
Income & Debt Burden Analysis
Page 3: Model Performance
Model Comparison
Feature Importance
Key Findings
Conclusion

The Random Forest model achieved the highest predictive performance with a ROC-AUC score of 0.867, demonstrating strong capability in identifying high-risk borrowers and supporting credit risk assessment.
