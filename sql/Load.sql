CREATE DATABASE BankDW;
GO

USE BankDW;
GO

CREATE SCHEMA staging;
GO

CREATE SCHEMA dw;
GO

DROP TABLE IF EXISTS staging.credit_risk_raw;


CREATE TABLE staging.credit_risk_raw (
    account_number VARCHAR(50),
    total_investment FLOAT,
    current_balance FLOAT,
    marital_status VARCHAR(20),
    gender VARCHAR(10),
    due_payment FLOAT,
    compensation_charged FLOAT,
    client_type VARCHAR(50),
    loan_quality VARCHAR(50),
    repay_mode VARCHAR(50)
);

select *from staging.credit_risk_raw