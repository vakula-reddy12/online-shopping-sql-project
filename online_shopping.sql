create database online_shopping;
use online_shopping;


-- creating a customers table 

create table customers (customer_id int primary key ,
customer_name varchar(30),
email varchar(50),
phone varchar(15),
city varchar(30),
created_date date);

-- inserting customers information in a customers table

insert into customers values(1,"vakula","suda@gmail.com","111-111-111","pulivendula","2025-07-12"),
(2,"mounikaa","mouni@gmail.com","222-222-222","kadapa","2025-05-11"),
(3,"sailu","sudasailaja@gmail.com","333-333-333","tirupati","2025-11-08"),
(4,"loki","loki@gmail.com","444-444-444","kurnool","2025-02-18"),
(5,"gangaa","ganga@gmail.com","555-555-555","vizag","2025-12-21"),
(6,"vakula","srinivasula@gmail.com","666-666-666","nellore","2025-11-30");

-- retriveing the customers table

select * from customers;


-- creating products table

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- inserting values in a product tables

INSERT INTO Products VALUES
(101, 'Laptop', 50000, 20),
(102, 'Mobile', 20000, 50),
(103, 'Headphones', 2000, 100),
(104, "Tv",  50000,25),
(105, "bluetooth" ,25000, 10),
(106,"laptop_bags",3000,30);


-- retriving the data 

select * from Products;

-- creating orders table 

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- inserting values to a orders table

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2024-02-21'),
(1002, 2, 102, 2, '2024-02-20'),
(1003, 5, 103, 3, '2024-03-05'),
(1004, 3, 102, 1, '2024-05-25'),
(1005, 4, 101, 1, '2024-12-11'),
(1006, 5, 102, 2, '2024-12-30'),
(1007, 1, 103, 3, '2024-03-05'),
(1008, 6, 102, 1, '2024-07-25');


-- retriving  the data
select * from Orders;

-- creating a payments table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_mode VARCHAR(20),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- inserting a values into a Payments table

INSERT INTO Payments VALUES
(12, 1001, '2024-02-01', 50000, 'Card'),
(11, 1002, '2024-02-10', 40000, 'UPI'),
(10, 1003, '2024-03-05', 6000, 'Cash'),
(9, 1004, '2024-03-15', 20000, 'Card'),
(1, 1001, '2024-02-01', 50000, 'Card'),
(2, 1002, '2024-02-10', 40000, 'UPI'),
(3, 1003, '2024-03-05', 6000, 'Cash'),
(4, 1004, '2024-03-15', 20000, 'Card'),
(5, 1005, '2024-02-01', 50000, 'UPI'),
(6, 1008, '2024-02-10', 40000, 'UPI'),
(7, 1002, '2024-03-05', 6000, 'Cash'),
(8, 1004, '2024-03-15', 20000, 'Card');


-- retriving the data from payments table

select * from Payments;

-- finding top selling products


SELECT p.product_name,
       SUM(o.quantity) AS total_sold
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- monthly revenue

SELECT 
    MONTH(payment_date) AS month,
    SUM(amount) AS revenue
FROM Payments
GROUP BY MONTH(payment_date)
ORDER BY month limit 5;


-- product revenue 
SELECT pr.product_name,
       SUM(o.quantity * pr.price) AS product_revenue
FROM orders o
JOIN products pr ON o.product_id = pr.product_id
GROUP BY pr.product_name
ORDER BY product_revenue DESC;

-- city wise revenue

SELECT c.city,
       SUM(p.amount) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.city
ORDER BY revenue DESC;

-- top customers by revenue

SELECT c.customer_name,
       SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;














