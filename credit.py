import pandas as pd
df = pd.read_csv('cs-training.csv')
df.head()
df.describe()
df.isnull().sum()
df.duplicated().sum()
df['age'].describe()
df.describe()
df['SeriousDlqin2yrs'].value_counts(normalize=True)
df.drop(columns=['Unnamed: 0'],inplace=True)

df.fillna({'MonthlyIncome': df['MonthlyIncome'].median()}, inplace=True)

df.fillna({'NumberOfDependents': df['NumberOfDependents'].median()}, inplace=True)

print(df.columns)

print(df['SeriousDlqin2yrs'].value_counts())

print(df['SeriousDlqin2yrs'].value_counts(normalize=True) * 100)
print(df['SeriousDlqin2yrs'].isnull().sum())

print(
    df.groupby('SeriousDlqin2yrs')['MonthlyIncome'].median()
)
print(
    df.groupby('SeriousDlqin2yrs')['age'].agg(
        ['mean','max','min','median'])
)
print(
    df.groupby('SeriousDlqin2yrs')['DebtRatio'].median()
)
print(
    df.groupby('SeriousDlqin2yrs')['NumberOfTimes90DaysLate'].agg(
        ['mean','median','max']
    )
)
print(
    df.groupby('SeriousDlqin2yrs')['NumberOfTime30-59DaysPastDueNotWorse']
    .agg(['mean','median','max'])
)

print(
    df.groupby('SeriousDlqin2yrs')['NumberOfTime60-89DaysPastDueNotWorse']
    .agg(['mean','median','max'])
)

print(
    df.groupby('SeriousDlqin2yrs')['RevolvingUtilizationOfUnsecuredLines']
    .median()
)

corr = df.corr(numeric_only=True)

print(
    corr['SeriousDlqin2yrs']
    .sort_values(ascending=False)
)