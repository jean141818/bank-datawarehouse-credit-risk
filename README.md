# 🏦 Bank Data Warehouse – Credit Risk Analysis

## 📌 Project Overview
This project implements a dimensional Data Warehouse for banking credit risk analysis using:
* SQL Server 2019
* Python (ETL pipeline)
* Power BI (analytics layer)

The architecture follows a star schema design inspired by dimensional modeling principles.

## 🏗️ Architecture
`Raw CSV` → `Python ETL` → `SQL Server Staging` → `Data Warehouse (Star Schema)` → `Power BI`

## ⭐ Dimensional Model
The warehouse follows a star schema:
* **Fact_Account**: total_investment, current_balance, due_payment, compensation_charged
* **Dim_Client**: account_number, marital_status, gender
* **Dim_ClientType**: client_type
* **Dim_LoanQuality**: loan_quality
* **Dim_RepayMode**: repay_mode

## 📊 Star Schema Diagram
*(Include your diagram here by placing it in the docs folder and linking it: `![Star Schema](docs/star_schema.png)`)*

## 🔄 ETL Process
The ETL pipeline was built using Python and performs:
* Data cleansing
* Numeric type normalization
* Null handling
* Bulk loading using pyodbc

## 📈 Analytical Capabilities
The warehouse supports:
* Total portfolio analysis
* Delinquency ratio calculation
* Risk segmentation by loan quality
* Client type performance
* Top accounts by overdue balance

## 🧠 Technical Skills Demonstrated
* Dimensional modeling & Star schema design
* Surrogate key implementation
* ETL engineering
* SQL analytical queries
* Data quality handling & Referential integrity

## 🛠 Technologies Used
SQL Server 2019 | Python (pandas, pyodbc) | Power BI | Windows 11
