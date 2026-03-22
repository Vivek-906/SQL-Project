CREATE DATABASE OnlineShopping;
USE OnlineShopping;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    email VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Details (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

 INSERT INTO Customers VALUES
(1, 'Raju', 'raju@gmail.com', 'Hyderabad'),
(2, 'Anjali', 'anjali@gmail.com', 'Bangalore'),
(3, 'Suresh', 'suresh@gmail.com', 'Chennai'),
(4, 'Priya', 'priya@gmail.com', 'Hyderabad'),
(5, 'Amit', 'amit@gmail.com', 'Delhi');
 INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mobile', 'Electronics', 25000),
(103, 'Headphones', 'Accessories', 3000),
(104, 'Keyboard', 'Accessories', 1500),
(105, 'Smart Watch', 'Electronics', 12000);
 INSERT INTO Orders VALUES
(1001, 1, '2025-01-05'),
(1002, 2, '2025-01-10'),
(1003, 3, '2025-01-15'),
(1004, 1, '2025-02-02'),
(1005, 4, '2025-02-10'),
(1006, 5, '2025-02-15');
 INSERT INTO Order_Details VALUES
(1, 1001, 101, 1),   -- Laptop
(2, 1001, 103, 2),   -- Headphones

(3, 1002, 102, 1),   -- Mobile
(4, 1002, 104, 1),   -- Keyboard

(5, 1003, 105, 1),   -- Smart Watch

(6, 1004, 102, 2),   -- Mobile
(7, 1004, 103, 1),   -- Headphones

(8, 1005, 101, 1),   -- Laptop

(9, 1006, 104, 2),   -- Keyboard
(10, 1006, 103, 1);  -- Headphones

select * from Customers
select * from Products
select * from Orders
select * from Order_Details