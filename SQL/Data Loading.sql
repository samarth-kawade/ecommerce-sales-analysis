TRUNCATE TABLE orders;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/clean_ecommerce.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice,
 CustomerID, Country, Revenue, Month, Year, YearMonth);
 
SELECT * FROM orders;

SELECT Revenue FROM orders 
WHERE Revenue != ROUND(Revenue, 4) 
LIMIT 5;

SELECT MIN(Revenue), MAX(Revenue), AVG(Revenue) FROM orders;

SELECT Revenue FROM orders ORDER BY Revenue DESC LIMIT 10;
