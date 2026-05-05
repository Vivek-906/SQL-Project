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

1. Display all customer names and cities.
SELECT customer_name, city
FROM Customers;

2. Show all products under Electronics category.
SELECT *
FROM Products
WHERE category = 'Electronics';

3. Display orders placed in February 2025.
SELECT *
FROM Orders
WHERE order_date BETWEEN '2025-02-01' AND '2025-02-28';

4. Show customer names along with their order IDs and order dates.
SELECT c.customer_name, o.order_id, o.order_date
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

5. Display product names purchased in each order.
SELECT od.order_id, p.product_name, od.quantity
FROM Order_Details od
JOIN Products p
ON od.product_id = p.product_id;

6. Show complete order report with customer name, product name, quantity.
SELECT c.customer_name, o.order_id, p.product_name, od.quantity
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id;

7. Find total number of orders placed by each customer.
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

8. Find total quantity sold for each product.
SELECT p.product_name, SUM(od.quantity) AS total_quantity_sold
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_name;

9. Find total sales amount for each product.
SELECT p.product_name,
       SUM(p.price * od.quantity) AS total_sales
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_name;

10. Find total revenue generated from all orders.
SELECT SUM(p.price * od.quantity) AS total_revenue
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id;

11. Find the highest selling product based on quantity.
SELECT TOP 1 p.product_name, SUM(od.quantity) AS qty
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY qty DESC;

17. Generate customer purchase summary report.
SELECT c.customer_name,
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(od.quantity) AS total_items,
       SUM(p.price * od.quantity) AS total_amount
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY c.customer_name;

18. Monthly sales trend analysis.
SELECT MONTH(o.order_date) AS sales_month,
       SUM(p.price * od.quantity) AS monthly_sales
FROM Orders o
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products p ON od.product_id = p.product_id
GROUP BY MONTH(o.order_date);
