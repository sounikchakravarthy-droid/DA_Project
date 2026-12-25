CREATE DATABASE financialKPIDB;

USE financialKPIDB;

-- 1. Clear out the previous import rows
TRUNCATE TABLE finance_clean;

-- 2. Expand all remaining decimal fields to handle long floating numbers
ALTER TABLE finance_clean 
    MODIFY COLUMN Budgeted_Expense DECIMAL(25,2),
    MODIFY COLUMN Actual_Expense DECIMAL(25,2),
    MODIFY COLUMN Budgeted_Revenue DECIMAL(25,2),
    MODIFY COLUMN Actual_Revenue DECIMAL(25,2),
    MODIFY COLUMN Expense_Variance DECIMAL(25,2),
    MODIFY COLUMN Revenue_Variance DECIMAL(25,2),
    MODIFY COLUMN Profit_Margin DECIMAL(25,2),
    MODIFY COLUMN Profit DECIMAL(25,2);

-- 3. Run the import query one last time
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/finance_clean.csv'
INTO TABLE finance_clean
FIELDS TERMINATED BY ',' 
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;

Select * from finance_clean;