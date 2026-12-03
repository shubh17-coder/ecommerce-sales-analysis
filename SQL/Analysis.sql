-- Creating Database E_commerce Sales Analysis
CREATE DATABASE E_Commerce;
USE E_Commerce;

SELECT 
    *
FROM
    Sales
LIMIT 10;

-- Updating Order_date column Data Type
SET SQL_SAFE_UPDATES = 0;

UPDATE sales 
SET 
    Order_Date = STR_TO_DATE(Order_Date, '%d-%b-%y');
ALTER TABLE sales MODIFY COLUMN Order_Date DATE;

SET SQL_SAFE_UPDATES = 1;

-- INSIGHTS

SELECT 
    SUM(sales_amount) AS Total_Sales
FROM
    sales;

-- Total Profit
SELECT 
    ROUND(SUM(profit), 2) AS Total_Profit
FROM
    sales;

-- Total Orders
SELECT 
    COUNT(﻿Order_ID) AS Total_Orders
FROM
    sales;

-- Average Discount
SELECT
    ROUND(AVG(Discount), 2) AS Average_Discount
FROM
    sales;

-- Total Quantity Sold
SELECT 
    SUM(Quantity) AS Total_Quantity
FROM
    sales;

-- BUSINESS INSIGHTS 

SELECT 
    State, ROUND(SUM(Sales_Amount), 2) AS Net_Total_Sales
FROM
    sales
GROUP BY state
ORDER BY Net_Total_Sales DESC;

-- Sales By Product Category
SELECT 
    Product_Category,
    ROUND(SUM(Sales_Amount), 2) AS Net_Total_Sales
FROM
    sales
GROUP BY Product_Category
ORDER BY Net_Total_Sales DESC;

-- Top 10 Products By Sales
SELECT 
    Product_Name, ROUND(SUM(Sales_Amount), 2) AS Net_Total_Sales
FROM
    sales
GROUP BY Product_Name
ORDER BY Net_Total_Sales DESC
LIMIT 10;

-- Most Popular Payment Mode
SELECT 
    Payment_Mode
FROM
    sales
GROUP BY Payment_Mode
ORDER BY COUNT(Payment_Mode) DESC
LIMIT 1;

-- Profit By Product Category
SELECT 
    Product_Category, ROUND(SUM(profit), 2) AS Net_Total_Profit
FROM
    sales
GROUP BY Product_Category
ORDER BY Net_Total_Profit DESC;

-- Monthly Sales Trend
SELECT 
    DATE_FORMAT(Order_Date, '%Y-%M') AS Order_Month,
    COUNT(﻿Order_ID) AS Total_Orders,
    ROUND(SUM(Quantity), 2) AS Total_Quantity,
    ROUND(SUM(Sales_Amount), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM
    sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m') , Order_Month
ORDER BY DATE_FORMAT(Order_Date, '%Y-%m') ASC;
