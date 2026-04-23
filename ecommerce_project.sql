CREATE DATABASE ecommerce;
USE ecommerce;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50),
    phone VARCHAR(15),
    city VARCHAR(50)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
USE ecommerce;
INSERT INTO Customers VALUES
(1, 'Ravi', 'ravi@gmail.com', '9876543210', 'Hyderabad'),
(2, 'Sita', 'sita@gmail.com', '9876543211', 'Chennai'),
(3, 'Rahul', 'rahul@gmail.com', '9876543212', 'Bangalore'),
(4, 'Priya', 'priya@gmail.com', '9876543213', 'Delhi'),
(5, 'Arjun', 'arjun@gmail.com', '9876543214', 'Mumbai');
SELECT * FROM Customers;
INSERT INTO Products VALUES
(101, 'Laptop', 50000, 10),
(102, 'Mobile', 20000, 20),
(103, 'Headphones', 2000, 50),
(104, 'Keyboard', 1500, 30),
(105, 'Mouse', 800, 40);
INSERT INTO Orders VALUES
(1001, 1, '2026-04-01'),
(1002, 2, '2026-04-02'),
(1003, 3, '2026-04-03'),
(1004, 1, '2026-04-04'),
(1005, 4, '2026-04-05');
SELECT * FROM Orders;
INSERT INTO Order_Items VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 1),
(5, 1004, 105, 3);
INSERT INTO Payments VALUES
(1, 1001, 'Credit Card', 54000),
(2, 1002, 'Debit Card', 20000),
(3, 1003, 'UPI', 1500),
(4, 1004, 'Cash', 2400),
(5, 1005, 'UPI', 800);
SELECT * FROM Payments;
SELECT c.name, o.order_id
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;
SELECT SUM(amount) AS total_sales
FROM Payments;
SELECT customer_id, COUNT(order_id) AS total_orders
FROM Orders
GROUP BY customer_id;
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;
SELECT c.name, p.amount, p.payment_method
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Payments p ON o.order_id = p.order_id;
