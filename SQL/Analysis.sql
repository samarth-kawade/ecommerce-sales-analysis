USE ecommerce;

-- 1. Preview data
SELECT * FROM orders LIMIT 10;

-- 2. Check total rows
SELECT COUNT(*) FROM orders;

-- 3. Check for nulls
SELECT 
  SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS null_customers,
  SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS null_revenue,
  SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS null_price
FROM orders;

-- 4. Total Revenue
SELECT ROUND(SUM(Revenue), 2) AS Total_Revenue 
FROM orders;

-- 5. Total Orders
SELECT COUNT(DISTINCT InvoiceNo) AS Total_Orders 
FROM orders;

-- 6. Total Customers
SELECT COUNT(DISTINCT CustomerID) AS Total_Customers 
FROM orders;

-- 7. Average Order Value
SELECT ROUND(SUM(Revenue) / COUNT(DISTINCT InvoiceNo), 2) 
AS Avg_Order_Value 
FROM orders;

-- 8. Monthly Revenue Trend
SELECT 
    YEAR(InvoiceDate) AS Year,
    MONTH(InvoiceDate) AS Month,
    ROUND(SUM(Revenue), 2) AS Monthly_Revenue
FROM orders
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY YEAR(InvoiceDate), MONTH(InvoiceDate);

-- 9. Monthly Active Customers
SELECT 
    YEAR(InvoiceDate) AS Year,
    MONTH(InvoiceDate) AS Month,
    COUNT(DISTINCT CustomerID) AS Active_Customers
FROM orders
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY YEAR(InvoiceDate), MONTH(InvoiceDate);

-- 10. Revenue by Day of Week
SELECT 
    DAYNAME(InvoiceDate) AS Day,
    ROUND(SUM(Revenue), 2) AS Revenue
FROM orders
GROUP BY DAYNAME(InvoiceDate)
ORDER BY Revenue DESC;

-- 11. Top 10 Countries by Revenue
SELECT 
    Country,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM orders
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- 12. Top 10 Best Selling Products
SELECT 
    Description,
    SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY Description
ORDER BY Total_Quantity DESC
LIMIT 10;

-- 13. Top 10 Customers by Revenue
SELECT 
    CustomerID,
    ROUND(SUM(Revenue), 2) AS Total_Spent
FROM orders
GROUP BY CustomerID
ORDER BY Total_Spent DESC
LIMIT 10;