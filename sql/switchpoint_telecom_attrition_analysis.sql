
-- ============================================================
-- SWITCHPOINT: TELECOM CUSTOMER ATTRITION & RETENTION ANALYTICS
-- ============================================================
-- Author   : Saurabh Prajapati
-- Database : customer_churn_analysis
-- Table    : cleaned_telco_churn
-- Dataset  : IBM Telco Customer Churn
-- Tools    : MySQL Workbench 8.0.39
-- ============================================================


-- ============================================================
-- DATABASE SETUP
-- ============================================================

CREATE DATABASE IF NOT EXISTS customer_churn_analysis;

USE customer_churn_analysis;


-- ============================================================
-- SECTION 1: CUSTOMER OVERVIEW
-- ============================================================


-- Query 1: Total Number of Customers

SELECT
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn;


-- Query 2: Customer Distribution by Churn Status

SELECT
    `Churn Label`,
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn
GROUP BY `Churn Label`;


-- Query 3: Overall Customer Churn Rate

SELECT
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn;


-- ============================================================
-- SECTION 2: DEMOGRAPHIC ANALYSIS
-- ============================================================


-- Query 4: Customer Distribution by Gender

SELECT
    Gender,
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn
GROUP BY Gender;


-- Query 5: Churn Analysis by Gender

SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Gender
ORDER BY Churn_Rate_Percentage DESC;


-- Query 6: Churn Analysis by Senior Citizen Status

SELECT
    `Senior Citizen`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Senior Citizen`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 7: Churn Analysis by Partner and Dependents

SELECT
    Partner,
    Dependents,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Partner, Dependents
ORDER BY Churn_Rate_Percentage DESC;


-- ============================================================
-- SECTION 3: SERVICE ANALYSIS
-- ============================================================


-- Query 8: Internet Service Distribution

SELECT
    `Internet Service`,
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn
GROUP BY `Internet Service`;


-- Query 9: Churn Analysis by Internet Service

SELECT
    `Internet Service`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Internet Service`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 10: Churn Analysis by Phone Service

SELECT
    `Phone Service`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Phone Service`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 11: Churn Analysis by Multiple Lines

SELECT
    `Multiple Lines`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Multiple Lines`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 12: Churn Analysis by Online Security

SELECT
    `Online Security`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Online Security`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 13: Churn Analysis by Online Backup

SELECT
    `Online Backup`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Online Backup`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 14: Churn Analysis by Tech Support

SELECT
    `Tech Support`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Tech Support`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 15: Churn Analysis by Device Protection

SELECT
    `Device Protection`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Device Protection`
ORDER BY Churn_Rate_Percentage DESC;


-- ============================================================
-- SECTION 4: CONTRACT & PAYMENT ANALYSIS
-- ============================================================


-- Query 16: Customer Distribution by Contract Type

SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn
GROUP BY Contract;


-- Query 17: Churn Analysis by Contract Type

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Contract
ORDER BY Churn_Rate_Percentage DESC;


-- Query 18: Customer Distribution by Payment Method

SELECT
    `Payment Method`,
    COUNT(*) AS Total_Customers
FROM cleaned_telco_churn
GROUP BY `Payment Method`;


-- Query 19: Churn Analysis by Payment Method

SELECT
    `Payment Method`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Payment Method`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 20: Churn Analysis by Paperless Billing

SELECT
    `Paperless Billing`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY `Paperless Billing`
ORDER BY Churn_Rate_Percentage DESC;


-- ============================================================
-- SECTION 5: CHARGES & TENURE ANALYSIS
-- ============================================================


-- Query 21: Monthly Charges Statistics

SELECT
    ROUND(MIN(`Monthly Charges`), 2) AS Minimum_Monthly_Charges,
    ROUND(MAX(`Monthly Charges`), 2) AS Maximum_Monthly_Charges,
    ROUND(AVG(`Monthly Charges`), 2) AS Average_Monthly_Charges
FROM cleaned_telco_churn;


-- Query 22: Average Monthly Charges by Churn Status

SELECT
    `Churn Label`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Monthly Charges`), 2) AS Average_Monthly_Charges
FROM cleaned_telco_churn
GROUP BY `Churn Label`;


-- Query 23: Total Charges Statistics

SELECT
    ROUND(MIN(`Total Charges`), 2) AS Minimum_Total_Charges,
    ROUND(MAX(`Total Charges`), 2) AS Maximum_Total_Charges,
    ROUND(AVG(`Total Charges`), 2) AS Average_Total_Charges
FROM cleaned_telco_churn;


-- Query 24: Average Total Charges by Churn Status

SELECT
    `Churn Label`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Total Charges`), 2) AS Average_Total_Charges
FROM cleaned_telco_churn
GROUP BY `Churn Label`;


-- Query 25: Overall Customer Tenure Statistics

SELECT
    MIN(`Tenure Months`) AS Minimum_Tenure_Months,
    MAX(`Tenure Months`) AS Maximum_Tenure_Months,
    ROUND(AVG(`Tenure Months`), 2) AS Average_Tenure_Months
FROM cleaned_telco_churn;


-- Query 26: Average Customer Tenure by Churn Status

SELECT
    `Churn Label`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(`Tenure Months`), 2) AS Average_Tenure_Months
FROM cleaned_telco_churn
GROUP BY `Churn Label`;


-- Query 27: Average Monthly Charges by Contract

SELECT
    Contract,
    ROUND(AVG(`Monthly Charges`), 2) AS Average_Monthly_Charges
FROM cleaned_telco_churn
GROUP BY Contract
ORDER BY Average_Monthly_Charges DESC;


-- Query 28: Average Tenure by Contract

SELECT
    Contract,
    ROUND(AVG(`Tenure Months`), 2) AS Average_Tenure_Months
FROM cleaned_telco_churn
GROUP BY Contract
ORDER BY Average_Tenure_Months DESC;


-- Query 29: Average Total Charges by Contract

SELECT
    Contract,
    ROUND(AVG(`Total Charges`), 2) AS Average_Total_Charges
FROM cleaned_telco_churn
GROUP BY Contract
ORDER BY Average_Total_Charges DESC;


-- ============================================================
-- SECTION 6: BUSINESS INSIGHTS
-- ============================================================


-- Query 30: Top 5 Churn Reasons

SELECT
    `Churn Reason`,
    COUNT(*) AS Churned_Customers,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM cleaned_telco_churn
         WHERE `Churn Value` = 1),
        2
    ) AS Percentage_Of_Churned_Customers
FROM cleaned_telco_churn
WHERE `Churn Value` = 1
  AND `Churn Reason` IS NOT NULL
GROUP BY `Churn Reason`
ORDER BY Churned_Customers DESC
LIMIT 5;


-- Query 31: Top 5 Cities by Number of Churned Customers

SELECT
    City,
    COUNT(*) AS Total_Churned_Customers
FROM cleaned_telco_churn
WHERE `Churn Value` = 1
GROUP BY City
ORDER BY Total_Churned_Customers DESC
LIMIT 5;


-- Query 32: Top 5 Cities by Churn Rate
-- Note: Cities with fewer customers may have unstable rates.

SELECT
    City,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY City
HAVING COUNT(*) >= 10
ORDER BY Churn_Rate_Percentage DESC
LIMIT 5;


-- Query 33: Top 5 Customers by Total Charges

SELECT
    CustomerID,
    `Total Charges`
FROM cleaned_telco_churn
ORDER BY `Total Charges` DESC
LIMIT 5;


-- Query 34: Average Customer Lifetime Value by Churn Status

SELECT
    `Churn Label`,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(CLTV), 2) AS Average_CLTV
FROM cleaned_telco_churn
GROUP BY `Churn Label`;


-- Query 35: Churn Rate by Customer Tenure Group

SELECT
    CASE
        WHEN `Tenure Months` <= 12 THEN '0-12 Months'
        WHEN `Tenure Months` <= 24 THEN '13-24 Months'
        WHEN `Tenure Months` <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Tenure_Group
ORDER BY
    CASE Tenure_Group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-72 Months' THEN 4
    END;


-- ============================================================
-- SECTION 7: CUSTOMER SEGMENTATION
-- ============================================================


-- Query 36: Churn Analysis by Contract and Internet Service

SELECT
    Contract,
    `Internet Service`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Contract, `Internet Service`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 37: Churn Analysis by Contract and Payment Method

SELECT
    Contract,
    `Payment Method`,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Contract, `Payment Method`
ORDER BY Churn_Rate_Percentage DESC;


-- Query 38: High Monthly Charge Customer Churn Analysis

SELECT
    CASE
        WHEN `Monthly Charges` < 35 THEN 'Low Charges'
        WHEN `Monthly Charges` < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS Monthly_Charge_Group,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Monthly_Charge_Group
ORDER BY Churn_Rate_Percentage DESC;


-- Query 39: Churn Analysis by Gender and Contract

SELECT
    Gender,
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Gender, Contract
ORDER BY Churn_Rate_Percentage DESC;


-- Query 40: Customer Retention Distribution by Tenure and Contract

SELECT
    Contract,
    CASE
        WHEN `Tenure Months` <= 12 THEN '0-12 Months'
        WHEN `Tenure Months` <= 24 THEN '13-24 Months'
        WHEN `Tenure Months` <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(`Churn Value`) AS Churned_Customers,
    ROUND(
        SUM(`Churn Value`) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM cleaned_telco_churn
GROUP BY Contract, Tenure_Group
ORDER BY Contract, Churn_Rate_Percentage DESC;


-- =====================================================
-- PROJECT COMPLETION SUMMARY
-- SWITCHPOINT: Telecom Customer Attrition & Retention Analytics
-- =====================================================

-- Database: customer_churn_analysis
-- Main Table: cleaned_telco_churn
-- Total Records Analyzed: 7,043
-- Total Columns: 33
-- SQL Analysis Queries: 40

-- Analysis Completed:
-- 1. Overall Customer Churn Analysis
-- 2. Customer Demographics Analysis
-- 3. Contract and Payment Method Analysis
-- 4. Internet Service Analysis
-- 5. Tenure and Billing Analysis
-- 6. Customer Segmentation Analysis
-- 7. Customer Retention Insights

-- Dataset Source: Python Data Cleaning & EDA
-- Output: Business Insights for Customer Retention

-- =====================================================
-- END OF SQL ANALYSIS
-- =====================================================
