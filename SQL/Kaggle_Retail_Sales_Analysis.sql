USE Retail_Sales_Kaggle;
SHOW TABLES;
SELECT COUNT(*) AS Total_Records
FROM retail_sales_dataset;
SELECT *
FROM retail_sales_dataset
LIMIT 10;
DESCRIBE retail_sales_dataset;
SHOW COLUMNS FROM retail_sales_dataset;
SELECT *
FROM retail_sales_dataset
LIMIT 1; 
USE Retail_Sales_Kaggle;
SELECT
    `Product Category`,
    SUM(Quantity) AS Units_Sold
FROM retail_sales_dataset
GROUP BY `Product Category`
ORDER BY Units_Sold DESC;
USE Retail_Sales_Kaggle;

SELECT * FROM retail_sales_dataset;

SELECT * FROM retail_sales_dataset
LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM retail_sales_dataset;

DESCRIBE retail_sales_dataset;
SELECT
    COUNT(DISTINCT `Transaction ID`) AS Total_Transactions,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(`Total Amount`) AS Total_Revenue,
    AVG(`Total Amount`) AS Average_Transaction_Value
FROM retail_sales_dataset;
SELECT
    `Product Category`,
    SUM(`Total Amount`) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY `Product Category`
ORDER BY Total_Revenue DESC;
SELECT
    `Product Category`,
    SUM(Quantity) AS Total_Quantity,
    AVG(`Price per Unit`) AS Average_Price
FROM retail_sales_dataset
GROUP BY `Product Category`
ORDER BY Total_Quantity DESC;
SELECT
    Gender,
    COUNT(DISTINCT `Customer ID`) AS Total_Customers,
    SUM(`Total Amount`) AS Total_Revenue,
    AVG(`Total Amount`) AS Average_Spending
FROM retail_sales_dataset
GROUP BY Gender;
SELECT
    DATE_FORMAT(`Date`, '%Y-%m') AS Sales_Month,
    SUM(`Total Amount`) AS Monthly_Revenue
FROM retail_sales_dataset
GROUP BY Sales_Month
ORDER BY Sales_Month;
SELECT
    CASE
        WHEN Age < 20 THEN 'Below 20'
        WHEN Age BETWEEN 20 AND 30 THEN '20-30'
        WHEN Age BETWEEN 31 AND 40 THEN '31-40'
        WHEN Age BETWEEN 41 AND 50 THEN '41-50'
        ELSE 'Above 50'
    END AS Age_Group,
    COUNT(*) AS Total_Transactions,
    SUM(`Total Amount`) AS Total_Revenue
FROM retail_sales_dataset
GROUP BY Age_Group
ORDER BY Total_Revenue DESC;
-- Highest transaction
SELECT *
FROM retail_sales_dataset
ORDER BY `Total Amount` DESC
LIMIT 1;

-- Lowest transaction
SELECT *
FROM retail_sales_dataset
ORDER BY `Total Amount` ASC
LIMIT 1;