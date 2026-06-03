-- Database creation
create database internship_task3;
use internship_task3;

-- view all data
SELECT * FROM sales_dataset;

-- Total sales amount
SELECT SUM(amount) AS TotalSales
FROM sales_dataset;

-- Category wise sales
SELECT category, SUM(amount) AS TotalSales
FROM sales_dataset
GROUP BY category;

-- Profit by state
SELECT state, SUM(profit) AS TotalProfit
FROM sales_dataset
GROUP BY state
ORDER BY TotalProfit DESC;

-- Average profit
SELECT AVG(profit) AS AvgProfit
FROM sales_dataset;

-- Top 5 sales states
SELECT state, SUM(amount) AS TotalSales
FROM sales_dataset
GROUP BY state
ORDER BY TotalSales DESC
LIMIT 5;