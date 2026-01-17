CREATE DATABASE Minutes;
USE Minutes;

CREATE TABLE Customer(
    C_id INT PRIMARY KEY AUTO_INCREMENT,
    C_name VARCHAR(50),
    C_mobile VARCHAR(60)
);
CREATE TABLE Products(
    Prdct_id INT PRIMARY KEY AUTO_INCREMENT,
    C_id INT,
    Prdct_name VARCHAR(50),
    Prdct_mobile VARCHAR(11),
    FOREIGN KEY (C_id) REFERENCES Customer(C_id)
);

CREATE TABLE Orders(
    Order_id INT PRIMARY KEY AUTO_INCREMENT,
    C_id INT,
    Order_Name VARCHAR(50),
    Prdct_mobile VARCHAR(11),
    FOREIGN KEY (C_id) REFERENCES Customer(C_id)
);

INSERT INTO Customer (C_name, C_mobile) VALUES
('Arun Kumar', '9001234567'),
('Priya', '9012345678'),
('Suresh', '9023456789'),
('Meena', '9034567890');

INSERT INTO Products (C_id, Prdct_name, Prdct_mobile) VALUES
(1, 'iPhone 15', '9876543210'),
(2, 'Samsung S23', '9123456780'),
(3, 'Realme 12 Pro', '9988776655'),
(4, 'OnePlus Nord', '9090909090');

INSERT INTO Orders (C_id, Order_Name, Prdct_mobile) VALUES
(1, 'iPhone Case Order', '9876543210'),
(2, 'Samsung Charger Order', '9123456780'),
(3, 'Realme Earbuds Order', '9988776655'),
(4, 'OnePlus Cable Order', '9090909090');

--  INNER JOIN Tasks 

SELECT 
    Customer.C_name, Products.Prdct_name, Orders.Order_Name FROM Orders
INNER JOIN Customer ON Orders.C_id = Customer.C_id
INNER JOIN Products ON Orders.Prdct_mobile = Products.Prdct_mobile;


SELECT Products.Prdct_name,
    COUNT(Orders.Order_id) AS Total_Orders FROM Products
INNER JOIN Orders ON Products.Prdct_mobile = Orders.Prdct_mobile
GROUP BY Products.Prdct_id, Products.Prdct_name;

-- LEFT JOIN Tasks
-- TASK 1 (LEFT JOIN)
SELECT 
    Customer.C_name,
    COUNT(Orders.Order_id) AS Total_Orders FROM Customer
LEFT JOIN Orders ON Customer.C_id = Orders.C_id GROUP BY Customer.C_id, Customer.C_name;

-- TASK 2 
SELECT 
    Products.Prdct_name,
    MAX(IF(Orders.Order_id IS NOT NULL, 'Yes', 'No')) AS Was_Ordered FROM Products
LEFT JOIN Orders ON Products.Prdct_mobile = Orders.Prdct_mobile GROUP BY Products.Prdct_id, Products.Prdct_name;

-- RIGHT JOIN 
-- TASK 1 

SELECT  Orders.Order_id, Orders.Order_Name, IFNULL(Customer.C_name, 'Customer Deleted') 
AS Customer_Name FROM Customer RIGHT JOIN Orders ON Customer.C_id = Orders.C_id;

-- TASK 2 

SELECT  Orders.Order_id, Orders.Order_Name, IFNULL(Products.Prdct_name, 'Product Deleted') 
AS Product_Name FROM Products RIGHT JOIN Orders ON Products.Prdct_mobile = Orders.Prdct_mobile;

