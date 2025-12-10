CREATE DATABASE onlinebookstore;
USE onlinebookstore;
create table Authors(
author_id INT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
age INT NOt NULL,
country VARCHAR(50)
);
INSERT INTO Authors 
(author_id, name, email, age, country)
VALUES(1, "J.K.Rowling", "jk@gmail.com", 44, "UK"),
(2, "R.RMartin", "martin@gmail.com", 45, "USA"),
(3, "R.Rathod", "rathod@gmail.com", 46, "GERMANY"),
(4, "Harry.K", "harry@gmail.com", 47, "UK");
 SELECT * FROM Authors;

 CREATE TABLE books(
 book_id INT PRIMARY KEY,
 title CHAR(50),
 author_id INT,
 price DECIMAL(6,2),
 genre VARCHAR(50),
 FOREIGN KEY (author_id) REFERENCES Authors(author_id)
 );
 INSERT INTO books 
 (book_id, title, author_id, price, genre)
 VALUES(1, "Harry Poter", 1, 500.0, "Fantasy"),
 (2, "Games Of Thrones", 2, 700.0, "Fantasy"),
 (3, "The Plated Prisoner", 3 , 800.0, "Fantasy"),
 (4, "The Serpent and the Wings of Night", 4, 1000.0, "Fantasy");
SELECT * FROM books;

create table Customers(
customer_id INT PRIMARY KEy,
name VARCHAR(50),
email VARCHAR(50),
phone VARCHAR(15)
);
INSERT INTO customers
VALUES(1, "Alice", "alice@gmail.com", "1234567890"),
(2, "Bob", "bob@gmail.com", "9876543210");
SELECT * FROM customers;

CREATE TABLE Orders(
order_id INT PRIMARY KEY,
customer_id INT,
order_date DATE,
FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

INSERT INTO Orders
VALUES(1, 1, '2025-12-10'),
(2, 2, '2025-12-11');
SELECT * FROM Orders;

CREATE TABLE Order_Items(
order_item_id INT PRIMARY KEY,
order_id INT,
book_id INT,
quatity VARCHAR(25),
FOREIGN KEY (order_id) REFERENCES Orders (order_id),
FOREIGN KEY (book_id) REFERENCES books (book_id)
);
INSERT INTO Order_Items
VALUES(1, 1, 1, 2),
(2, 2, 2, 1);
SELECT * FROM Order_Items;

CREATE TABLE Payments(
payment_id INT PRIMARY KEY,
order_id INT,
amount DECIMAL(8, 2),
payment_date DATE,
FOREIGN KEY (order_id) REFERENCES Orders (order_id)
);

INSERT INTO Payments
VALUES( 1, 1, 1000.0, '2025-12-10'),
(2, 2, 700.0, '2025-12-11');
SELECT * FROM Payments;

-- List all books by J.K.ROWLING
SELECT title FROM Books b
JOIN Authors a On b.author_id = a.author_id
WHERE a.name = 'J.K.Rowling';
 
 -- Total sales by book
 SELECT b.title, SUM(oi.quatity* b.price)
 AS total_sales
 FROM Order_Items oi
 JOIN Books b ON oi.book_id = b.book_id
 GROUP BY b.title;
 
 -- Customer Order HIstory
 SELECT c.name, o.order_id, b.title, oi.quatity
 FROM Orders o
 JOIN Customers c ON o.customer_id = c.customer_id
 JOIN Order_Items oi ON o.order_id = oi.order_id
 JOIN books b ON oi.book_id = b.book_id;

 


