SHOW DATABASES;
SELECT
    region,
    COUNT(*) AS Total_Orders,
    SUM(total_amount) AS Total_Sales
FROM ecommerce_sales_34500
GROUP BY region;
SELECT
    payment_method,
    COUNT(*) AS Total_Orders,
    SUM(total_amount) AS Total_Revenue
FROM ecommerce_sales_34500
GROUP BY payment_method;
SELECT
    customer_gender,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    ROUND(AVG(customer_age), 1) AS Average_Age,
    ROUND(AVG(total_amount), 2) AS Average_Spending
FROM ecommerce_sales_34500
GROUP BY customer_gender;
SELECT
    returned,
    COUNT(*) AS Total_Orders,
    ROUND(AVG(delivery_time_days), 2) AS Average_Delivery_Days
FROM ecommerce_sales_34500
GROUP BY returned;
SELECT
    category,
    ROUND(AVG(profit_margin), 2) AS Average_Profit_Margin,
    ROUND(SUM(total_amount * profit_margin / 100), 2) AS Estimated_Profit
FROM ecommerce_sales_34500
GROUP BY category
ORDER BY Estimated_Profit DESC;