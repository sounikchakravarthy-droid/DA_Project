import pandas as pd

df = pd.read_csv("financial_raw.csv")
# print(df)

c = df.copy()
c["Actual_Revenue"] = pd.to_numeric(c["Actual_Revenue"], errors = 'coerce')
c["Budgeted_Revenue"] = pd.to_numeric(c["Budgeted_Revenue"], errors = 'coerce')
c["Actual_Expense"] = pd.to_numeric(c["Budgeted_Expense"], errors = 'coerce')
c["Budgeted_Expense"] = pd.to_numeric(c["Budgeted_Expense"], errors = 'coerce')
c["Date"] = pd.to_datetime(c["Date"], format = '%d-%m-%Y') 
# print(c)
# print(c.duplicated().sum())
# print(c.isna())

c["Revenue_Variance"] = c["Actual_Revenue"] - c["Budgeted_Revenue"]
c["Expense_Variance"] = c["Actual_Expense"] - c["Budgeted_Expense"]
c["Profit"] = c["Actual_Revenue"] - c["Actual_Expense"]
c["Profit_Margin"] = (c["Profit"].div(c["Actual_Revenue"].replace(0, pd.NA)) * 100).fillna(0)
c["Month"] = c["Date"].dt.month
print(c)

c.to_csv("finance_clean.csv", index=False)