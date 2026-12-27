CREATE DATABASE IF NOT EXISTS Retail_Sales;
USE Retail_Sales;
CREATE TABLE Sales (
    Sale_ID INT PRIMARY KEY,
    Sale_Date DATE,
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Total_Sales DECIMAL(10,2)
);
INSERT INTO Sales VALUES
(1, '2025-01-05', 'Laptop', 'Electronics', 2, 45000, 90000),
(2, '2025-01-10', 'Mouse', 'Accessories', 5, 500, 2500),
(3, '2025-01-15', 'Keyboard', 'Accessories', 3, 1200, 3600),
(4, '2025-02-02', 'Mobile', 'Electronics', 2, 20000, 40000),
(5, '2025-02-12', 'Headphones', 'Accessories', 4, 1500, 6000),
(6, '2025-02-20', 'Laptop', 'Electronics', 1, 50000, 50000),
(7, '2025-03-05', 'Mouse', 'Accessories', 10, 450, 4500),
(8, '2025-03-15', 'Mobile', 'Electronics', 3, 18000, 54000),
(9, '2025-03-20', 'Keyboard', 'Accessories', 2, 1000, 2000),
(10, '2025-03-25', 'Laptop', 'Electronics', 1, 48000, 48000);
SELECT * FROM Sales;
SELECT SUM(Total_Sales) AS Total_Revenue
FROM Sales;
SELECT COUNT(*) AS Total_Transactions
FROM Sales;
SELECT
    Category,
    SUM(Total_Sales) AS Category_Sales
FROM Sales
GROUP BY Category;
SELECT
    Product_Name,
    SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Quantity DESC;
SELECT
    MONTH(Sale_Date) AS Month_Number,
    SUM(Total_Sales) AS Monthly_Revenue
FROM Sales
GROUP BY MONTH(Sale_Date)
ORDER BY Month_Number;
SELECT
    Product_Name,
    Total_Sales
FROM Sales
ORDER BY Total_Sales DESC
LIMIT 1;
SELECT AVG(Total_Sales) AS Average_Sales
FROM Sales;
SELECT
    Category,
    SUM(Quantity) AS Total_Quantity
FROM Sales
GROUP BY Category;
SELECT
    Product_Name,
    SUM(Total_Sales) AS Total_Revenue
FROM Sales
GROUP BY Product_Name
ORDER BY Total_Revenue DESC
LIMIT 1;
SELECT
    Category,
    COUNT(*) AS Total_Transactions
FROM Sales
GROUP BY Category;
SELECT
    Product_Name,
    Total_Sales
FROM Sales
ORDER BY Total_Sales DESC
LIMIT 1;