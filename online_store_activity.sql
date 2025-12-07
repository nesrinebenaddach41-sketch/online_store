USE OnlineStore;
GO

create table client (
    client_id int IDENTITY(1,1) primary key,
    client_name varchar(50) not null,
    street varchar(50) not null,
    city varchar(50) not null,
    postal_code int not null,
    country varchar(50) not null
);

create table products(
   product_id int IDENTITY(1,1) primary key,
   product_name varchar(50),
   product_category varchar(50),
   product_price int check (product_price>0),

);


CREATE TABLE sales(
    transaction_id int  IDENTITY(1,1) primary key,
    customer_id int,
    product_id int,
    quantity int check (quantity>0) DEFAULT 1,
    transaction_date DATE DEFAULT CURRENT_DATE ,


FOREIGN KEY (customer_id) REFERENCES client(client_id),
FOREIGN KEY (product_id) REFERENCES products(product_id)
);
GO

--pour ajouter la contrainte not null 
ALTER TABLE products
ALTER COLUMN product_name VARCHAR(100) NOT NULL;


insert into client (client_name,street,city,postal_code,country)
VALUES  ('Smith', '123 Oak Ave', 'Springfield', 12345, 'USA'),
('Johnson', '45 Main St', 'Shelbyville', 67890, 'USA'),
('Williams', '789 Pine Rd', 'Capital City', 10112, 'Canada'),
('Brown', '10 Elm Blvd', 'Metropolis', 31415, 'USA'),
('Jones', '20 Maple Dr', 'Gotham', 92606, 'UK'),
('Garcia', '30 Birch Ln', 'Star City', 55555, 'USA'),
('Miller', '40 Cedar Ct', 'Central City', 77777, 'Germany'),
('Davis', '50 Willow Way', 'Oakhaven', 88888, 'Australia'),
('Rodriguez', '60 Poplar Pl', 'Riverdale', 99999, 'USA'),
('Martinez', '70 Spruce St', 'Sunnydale', 11223, 'France');

select* from client;

insert into products (product_name,product_category,product_price)
VALUES ('Laptop Pro', 'Electronics', 1200.00),
('Mechanical Keyboard', 'Electronics', 99.99),
('Noise-Cancelling Headphones', 'Electronics', 249.00),
('SQL for Beginners', 'Books', 35.50),
('Advanced Python', 'Books', 55.00),
('The Great Novel', 'Books', 18.75),
('Smart Speaker', 'Home Goods', 79.99),
('Robot Vacuum', 'Home Goods', 300.00),
('Air Fryer 5L', 'Home Goods', 85.00),
('Wireless Mouse', 'Electronics', 25.00);

select* from products;

insert into sales (customer_id,product_id,quantity,transaction_date)
VALUES (1, 1, 1, '2023-01-05'),
(2, 4, 2, '2023-01-05'),
(3, 7, 1, '2023-01-06'),
(4, 2, 3, '2023-01-07'),
(5, 5, 1, '2023-01-08'),
(6, 8, 1, '2023-01-08'),
(7, 3, 2, '2023-01-09'),
(8, 6, 1, '2023-01-10'),
(9, 9, 5, '2023-01-11'),
(10, 10, 1, '2023-01-12'),
(1, 2, 1, '2023-01-12'),
(2, 3, 4, '2023-01-13'),
(3, 1, 1, '2023-01-14'),
(4, 4, 1, '2023-01-15'),
(5, 7, 2, '2023-01-16'),
(6, 10, 1, '2023-01-17'),
(7, 5, 3, '2023-01-18'),
(8, 8, 1, '2023-01-19'),
(9, 1, 1, '2023-01-20'),
(10, 6, 2, '2023-01-21');

select * from sales;
go

--pour creer view 

CREATE VIEW Transactions_Qty_1 AS(
SELECT * FROM sales
WHERE (quantity = 1));

go
select * from Transactions_Qty_1;

update sales
set quantity=10
where quantity=1;


CREATE VIEW Transactions_Qty_10 AS(
SELECT * FROM sales
WHERE (quantity = 10));

select * from Transactions_Qty_10;

DELETE FROM sales
WHERE transaction_id=2;

select*from sales;

TRUNCATE TABLE sales;
select*from sales;
