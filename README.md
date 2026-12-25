📊 Financial Data Analysis Project

A data analysis project focused on financial performance evaluation using Python, SQL, and Excel. The project involves cleaning raw financial data, calculating key financial metrics, and performing SQL-based analysis to understand revenue, expenses, profit, and budget variances.

🎯 Project Objectives

- Clean and preprocess raw financial data.
- Convert financial and date columns into appropriate data types.
- Calculate actual revenue, budgeted revenue, actual expenses, and budgeted expenses.
- Analyze revenue and expense variances.
- Calculate profit and profit margins.
- Perform department-wise and monthly financial analysis.
- Identify departments with significant negative revenue variances.

🛠️ Technologies Used

- Python – Data cleaning and preprocessing.
- Pandas – Data manipulation and transformation.
- SQL – Financial data analysis and querying.
- MySQL – Database management.
- Microsoft Excel – Spreadsheet-based data handling and analysis.

📁 Project Structure

DA_Project/
│
├── sql_outputs/          # SQL query output files
│
├── Excel.xlsx            # Excel workbook
│
├── cleaning.py           # Python data cleaning script
│
├── creation.sql          # Database and table creation
│
├── sql_queries.sql       # Financial analysis SQL queries
│
├── financial_raw.csv     # Original financial dataset
│
├── finance_clean.csv     # Processed financial dataset
│
├── README.md             # Project documentation
└── .gitignore            # Git ignored files

⚙️ Project Workflow

1. Data Collection

The project starts with the raw financial dataset ("financial_raw.csv"), which contains financial information used for analysis.

2. Data Cleaning Using Python

The "cleaning.py" script uses Pandas to:

- Load the raw CSV dataset.
- Convert revenue and expense columns into numeric formats.
- Convert the date column into datetime format.
- Calculate revenue variance.
- Calculate expense variance.
- Calculate profit and profit margin.
- Extract the month from the date.
- Export the cleaned dataset as "finance_clean.csv".

3. Database Creation

The "creation.sql" file contains the SQL commands for creating the database and required table structure.

4. Financial Analysis Using SQL

The "sql_queries.sql" file contains queries for:

- Total Actual Revenue vs. Budgeted Revenue.
- Total Actual Expenses vs. Budgeted Expenses.
- Overall Revenue and Expense Variance.
- Department-wise Revenue and Expense Variance.
- Monthly Revenue and Expense Trends.
- Department-wise Profit Margin.
- Departments with the Highest Negative Revenue Variance.

5. Output and Analysis

The analysis outputs are organized in the "sql_outputs/" directory, with an Excel workbook also included in the project.

🚀 How to Run the Project

Prerequisites

- Python 3.x
- MySQL Server
- MySQL Workbench (recommended)
- Visual Studio Code (optional)

Step 1: Clone the Repository

git clone https://github.com/sounikchakravarthy-droid/DA_Project.git

Step 2: Navigate to the Project Folder

cd DA_Project

Step 3: Install Required Python Library

pip install pandas

Step 4: Run the Python Cleaning Script

python cleaning.py

This generates the cleaned dataset "finance_clean.csv".

Step 5: Set Up the Database

1. Open MySQL Workbench.
2. Execute the commands in "creation.sql".
3. Import the cleaned CSV data into the "finance_clean" table.

Step 6: Execute SQL Queries

Open "sql_queries.sql" in MySQL Workbench and execute the queries to perform financial analysis.

📈 Key Analysis Areas

Analysis              |   Purpose
----------------------------------------------------------------------------------
Revenue Analysis      |   Compare actual and budgeted revenue
Expense Analysis      |   Evaluate actual and budgeted expenses
Variance Analysis     |   Identify differences between actual and budgeted values
Profit Analysis       |   Calculate overall financial performance
Profit Margin         |   Measure profitability
Monthly Trends        |   Understand financial performance over time
Department Analysis   |   Compare financial performance across departments

🎓 Learning Outcomes

- Practical experience with Python-based data cleaning.
- Understanding of financial KPIs and variance analysis.
- Hands-on experience with SQL aggregation and grouping.
- Working with CSV datasets and relational databases.
- Integrating Python and SQL in a data analysis workflow.

👨‍💻 Author

Sounik Chakravarthy

GitHub: "@sounikchakravarthy-droid" (https://github.com/sounikchakravarthy-droid)

---
