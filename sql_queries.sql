use financialKPIDB;

-- Total Actual Revenue and Total Budgeted Revenue
SELECT 
    SUM(Budgeted_Revenue) AS Total_Budgeted_Revenue,
    SUM(Actual_Revenue) AS Total_Actual_Revenue
FROM finance_clean;

-- Total Actual Expense and Total Budgeted Expense
SELECT 
    SUM(Budgeted_Expense) AS Total_Budgeted_Expense,
    SUM(Actual_Expense) AS Total_Actual_Expense
FROM finance_clean;

-- Overall Revenue Variance and Expense Variance
SELECT 
    SUM(Actual_Revenue) - SUM(Budgeted_Revenue) AS Net_Revenue_Variance,
    SUM(Actual_Expense) - SUM(Budgeted_Expense) AS Net_Expense_Variance
FROM finance_clean;

-- Department-wise Revenue and Expense Variance
SELECT 
    Department,
    SUM(Actual_Revenue) - SUM(Budgeted_Revenue) AS Dept_Revenue_Variance,
    SUM(Actual_Expense) - SUM(Budgeted_Expense) AS Dept_Expense_Variance
FROM finance_clean
GROUP BY Department;

-- Monthly Revenue and Expense Trend
SELECT 
    Month,
    SUM(Budgeted_Revenue) AS Budgeted_Revenue,
    SUM(Actual_Revenue) AS Actual_Revenue,
    SUM(Budgeted_Expense) AS Budgeted_Expense,
    SUM(Actual_Expense) AS Actual_Expense
FROM finance_clean
GROUP BY Month
ORDER BY Month ASC;

-- Profit Margin by Department
SELECT 
    Department,
    SUM(Profit) AS Total_Profit,
    SUM(Actual_Revenue) AS Total_Actual_Revenue,
    -- Uses NULLIF to safely prevent any fatal "divide by zero" errors if a department has 0 revenue
    (SUM(Profit) / NULLIF(SUM(Actual_Revenue), 0)) * 100 AS Department_Profit_Margin_Percent
FROM finance_clean
GROUP BY Department
ORDER BY Department_Profit_Margin_Percent DESC;

-- Departments with Highest Negative Variance
SELECT 
    Department,
    SUM(Actual_Revenue) - SUM(Budgeted_Revenue) AS Revenue_Shortfall
FROM finance_clean
GROUP BY Department
ORDER BY Revenue_Shortfall ASC; -- Lowest (most negative) numbers show up at the top
