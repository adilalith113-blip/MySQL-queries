show databases;
USE ecommerce_db;
CREATE TABLE ecommerce (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Order_Date DATE,
    Time TIME,
    Aging INT,
    Customer_Id INT,
    Gender VARCHAR(20),
    Device_Type VARCHAR(50),
    Customer_Login_type VARCHAR(50),
    Product_Category VARCHAR(100),
    Product VARCHAR(255),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2),
    Shipping_Cost DECIMAL(10,2),
    Order_Priority VARCHAR(50),
    Payment_method VARCHAR(50)
);
DESCRIBE  TABLE ECOMMERCE;
SELECT * FROM ECOMMERCE;
LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/E-commerce Dataset.csv'
INTO TABLE ecommerce
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Order_Date, Time, Aging, Customer_Id, Gender, Device_Type, Customer_Login_type,
 Product_Category, Product, Sales, Quantity, Discount, Profit, Shipping_Cost,
 Order_Priority, Payment_method);
SET GLOBAL local_infile = 1;
SELECT COUNT(*) FROM ecommerce;
SELECT * FROM ecommerce LIMIT 10;
SELECT Product_Category, SUM(Sales) AS total_sales
FROM ecommerce
GROUP BY Product_Category
ORDER BY total_sales DESC
LIMIT 10;
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS month, SUM(Sales) AS monthly_sales
FROM ecommerce
GROUP BY month
ORDER BY month;
SELECT AVG(Sales) AS avg_order_value FROM ecommerce;
SELECT Payment_method, COUNT(*) AS num_orders, SUM(Sales) AS total_sales
FROM ecommerce
GROUP BY Payment_method
ORDER BY total_sales DESC;
SELECT Device_Type, SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM ecommerce
GROUP BY Device_Type
ORDER BY total_sales DESC;

SELECT Product, SUM(Profit) AS total_profit
FROM ecommerce
GROUP BY Product
ORDER BY total_profit DESC
LIMIT 10;

SELECT Product, Sales, Profit
FROM ecommerce
LIMIT 10;
SELECT *
FROM ecommerce
WHERE Gender = 'Female' AND Order_Priority = 'High'
ORDER BY Sales DESC
LIMIT 5;

SELECT Product_Category, SUM(Sales) AS total_sales, SUM(Profit) AS total_profit
FROM ecommerce
GROUP BY Product_Category
ORDER BY total_sales DESC;

CREATE TABLE category_info (
    Product_Category VARCHAR(100) PRIMARY KEY,
    Department VARCHAR(100)
);

INSERT INTO category_info VALUES
('Electronics', 'Technology'),
('Clothing', 'Fashion'),
('Furniture', 'Home'),
('Sports', 'Outdoors');


SELECT e.Product, e.Sales, c.Department
FROM ecommerce e
INNER JOIN category_info c
    ON e.Product_Category = c.Product_Category;
    
SELECT e.Product, e.Sales, c.Department
FROM ecommerce e
LEFT JOIN category_info c
    ON e.Product_Category = c.Product_Category;

SELECT e.Product, e.Sales, c.Department
FROM ecommerce e
RIGHT JOIN category_info c
    ON e.Product_Category = c.Product_Category;

SELECT Product, Sales
FROM ecommerce
WHERE Sales > (SELECT AVG(Sales) FROM ecommerce)
ORDER BY Sales DESC
LIMIT 10;

SELECT Product_Category, SUM(Sales) AS total_sales
FROM ecommerce
GROUP BY Product_Category
HAVING SUM(Sales) = (
    SELECT MAX(cat_sales) FROM (
        SELECT SUM(Sales) AS cat_sales
        FROM ecommerce
        GROUP BY Product_Category
    ) AS sub
);

SELECT SUM(Sales) AS total_revenue, SUM(Profit) AS total_profit
FROM ecommerce;



CREATE OR REPLACE VIEW category_performance AS
SELECT Product_Category,
       SUM(Sales) AS total_sales,
       SUM(Profit) AS total_profit,
       AVG(Discount) AS avg_discount
FROM ecommerce
GROUP BY Product_Category;








