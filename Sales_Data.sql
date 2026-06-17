CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE sales (
Order_ID INT,
Order_Date DATE,
Customer_Name VARCHAR(100),
Region VARCHAR(50),
Category VARCHAR(50),
SubCategory VARCHAR(50),
Product VARCHAR(100),
Sales DECIMAL(10,2),
Profit DECIMAL(10,2),
Quantity INT
);


select * from sales;

SELECT COUNT(*) FROM sales;
SELECT * FROM sales LIMIT 10;
SELECT MAX(Sales) FROM sales;
SELECT MIN(Sales) FROM sales;
SELECT SUM(Profit) FROM sales;

SELECT *
FROM sales
WHERE Customer_Name IS NULL;

SELECT Order_ID, COUNT(*)
FROM sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

SELECT Order_Date
FROM sales;

SELECT *
FROM sales
WHERE Profit < 0;

SELECT SUM(Sales) AS Total_Sales
FROM sales;

SELECT SUM(Profit) AS Total_Profit
FROM sales;

SELECT COUNT(Order_ID) AS Total_Orders
FROM sales;

SELECT Category,
SUM(Sales) AS Sales
FROM sales
GROUP BY Category;

SELECT Region,
SUM(Sales) AS Sales
FROM sales
GROUP BY Region;

SELECT Customer_Name,
SUM(Sales) AS Sales
FROM sales
GROUP BY Customer_Name
ORDER BY Sales DESC
LIMIT 10;

SELECT Product,
SUM(Sales) AS Sales
FROM sales
GROUP BY Product
ORDER BY Sales DESC
LIMIT 10;

SELECT MONTH(Order_Date) AS Month,
SUM(Sales) AS Sales
FROM sales
GROUP BY MONTH(Order_Date)
ORDER BY Month;

SELECT Category,
SUM(Profit) AS Profit
FROM sales
GROUP BY Category;

SELECT AVG(Sales) AS Avg_Order_Value
FROM sales;