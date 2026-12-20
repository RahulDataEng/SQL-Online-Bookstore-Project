-- Create Database
CREATE DATABASE OnlineBookstore;

-- Switch to the database
\c OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'D:/SQL Project/Books.csv' 
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'D:/SQL Project/Customers.csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'D:/SQL Project/Orders.csv' 
CSV HEADER;

-- Basic Questions :-

-- 1) Retrieve all books in the "Fiction" genre:
SELECT * FROM Books
WHERE genre LIKE 'Fiction%';

SELECT * FROM Books
WHERE Genre = 'Fiction';


-- 2) Find books published after the year 1950:
SELECT * FROM Books
WHERE Published_year > 1950;

-- 3) List all customers from the Canada:
SELECT * FROM Customers
WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023:
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-1' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(stock)AS total_available_stock
FROM books;

-- 6) Find the details of the most expensive book:

SELECT * FROM Books
ORDER BY Price DESC LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:

SELECT * FROM Orders
WHERE Quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:

SELECT * FROM Orders
WHERE total_amount > 20;

-- 9) List all genres available in the Books table:

SELECT DISTINCT Genre AS Book FROM Books;


-- 10) Find the book with the lowest stock:

SELECT * FROM Books
ORDER BY stock ASC LIMIT 1;


-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(total_amount)AS totak_revenue
FROM Orders;



-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:
SELECT b.Genre,SUM(o.Quantity)AS total_books_sold
FROM Orders o
JOIN Books b
ON b.Book_id = o.Book_id
GROUP BY b.Genre;


-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(price)AS avg_price_fantasy
FROM Books
WHERE genre = 'Fantasy';


-- 3) List customers who have placed at least 2 orders:
SELECT o.customer_id,c.name,COUNT(o.Order_id)AS order_count
FROM Orders o
JOIN Customers c
ON c.customer_id = o.customer_id
GROUP BY o.customer_id,c.name
HAVING COUNT(Order_id) >= 2;


SELECT Customer_id,COUNT(Order_id)AS order_count
FROM Orders
GROUP BY Customer_id
HAVING COUNT(order_id) >= 2;


-- 4) Find the most frequently ordered book:
SELECT Book_id, COUNT(Order_id)AS Order_count
FROM Orders
GROUP BY Book_id
ORDER BY Order_count DESC LIMIT 1;


SELECT o.Book_id,b.title, COUNT(o.Order_id)AS Order_count
FROM Orders o
JOIN Books b
ON o.Book_id = b.Book_id
GROUP BY o.Book_id,b.title
ORDER BY Order_count DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

SELECT * FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.author,SUM(o.QUANTITY)AS TOTAL_BOOKS_SOLD
FROM Orders o
JOIN Books b
ON b.Book_id = o.Book_id
GROUP BY b.author;

-- 7) List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.city,o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
WHERE o.total_amount >= 30;


SELECT * FROM orders;
-- 8) Find the customer who spent the most on orders:
SELECT c.customer_id,c.name,SUM(o.total_amount)AS total_amount_spent
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name
ORDER BY total_amount_spent DESC;

--9) Calculate the stock remaining after fulfilling all orders:

SELECT  b.Book_id,b.title,b.stock,COALESCE(SUM(o.quantity),0)AS Order_quantity,
        b.stock - COALESCE(SUM(o.quantity),0)AS Remaining_quantity
FROM Books b
LEFT JOIN Orders o
ON b.book_id = o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;






