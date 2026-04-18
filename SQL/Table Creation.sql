CREATE DATABASE ecommerce;
SHOW DATABASES;
USE ecommerce;

CREATE TABLE orders (
	InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10.2),
    CustomerID INT,
    Country VARCHAR(100),
    Revenue DECIMAL(10,2),
    Month TINYINT UNSIGNED,
    Year SMALLINT UNSIGNED,
    YearMonth CHAR(7)
);

DESCRIBE orders;

ALTER TABLE orders 
MODIFY COLUMN UnitPrice DECIMAL(10, 4),
MODIFY COLUMN Revenue DECIMAL(15, 4);