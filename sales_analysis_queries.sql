/*
Project Name: Online Retail Sales Analysis
File: sales_analysis_queries.sql
Purpose: Additional sales analysis queries.
Database: online_retail_analysis
*/

USE online_retail_analysis;

-- 1. Product-wise total quantity sold
SELECT
    StockCode,
    MAX(Description) AS Product_Name,
    SUM(Quantity) AS Total_Quantity_Sold
FROM physical_product_sales
GROUP BY StockCode
ORDER BY Total_Quantity_Sold DESC;

-- 2. Product-wise total revenue
SELECT
    StockCode,
    MAX(Description) AS Product_Name,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM physical_product_sales
GROUP BY StockCode
ORDER BY Total_Revenue DESC;

-- 3. Monthly revenue summary
SELECT
    DATE_FORMAT(
        STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i'),
        '%Y-%m'
    ) AS Sales_Month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM physical_product_sales
GROUP BY Sales_Month
ORDER BY Sales_Month;

-- 4. Country-wise order summary
SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM physical_product_sales
GROUP BY Country
ORDER BY Total_Revenue DESC;

-- 5. Top 10 customers by revenue
SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM physical_product_sales
WHERE CustomerID IS NOT NULL
  AND TRIM(CustomerID) <> ''
  AND CustomerID <> '0'
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;
