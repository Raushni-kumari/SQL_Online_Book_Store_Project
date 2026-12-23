create DATABASE OnlineBookStore;

USE onlinebookstore;

-- DROP TABLE IF EXISTS books;
CREATE TABLE books(Book_id SERIAL PRIMARY KEY,
Tital VARCHAR(100),
Author VARCHAR(100),
Genre VARCHAR(50),
Published_year INT,
Price NUMERIC,
Stock INT);

-- DROP TABLE IF EXISTS customers;
CREATE TABLE customers(Customer_Id SERIAL PRIMARY KEY,
name VARCHAR(100),
Email VARCHAR(100),
Phone VARCHAR(15),
City VARCHAR(50),
Country VARCHAR(100));

-- DROP TABLE IF EXISTS orders;
CREATE TABLE orders(Order_Id SERIAL PRIMARY KEY,
Customers_Id INT REFERENCES customers(customer_id),
book_id INT REFERENCES books(book_id),
Order_Date DATE,
Quantity INT ,
Total_Amount NUMERIC(1,10));


-- 1) Retrieve all books in the "Fiction Genre";
SELECT * FROM books 
WHERE Genre = "Fiction";

-- 2) Find books publish after the year 1950;
SELECT * FROM books
WHERE Published_Year >  1950;

-- 3) List all customers from the canada;
SELECT * FROM customers
WHERE Country = "canada";

-- 4) Show order placed in november 2023;
SELECT * FROM orders
WHERE Order_Date BETWEEN "2023-11-01" AND "2023-11-30"
ORDER BY Order_Date ASC;

-- 5)Retrieve the total stock of books availaable;
SELECT SUM(stock) as Total_Stock
FROM books;

-- 6) Find the details of the most expensive books;
SELECT * FROM books 
ORDER BY Price DESC;

-- 7) Show all the customers who ordered more than 1 quantity of a book;
SELECT * FROM orders 
WHERE Quantity>1
ORDER BY Quantity DESC
LIMIT 10;

-- 8) Retrieve all orders where the total amouny axceeds $20;
SELECT * FROM orders
WHERE Total_Amount >= 20
ORDER BY Total_Amount DESC;

-- 9) List all the genres availbale in the book table;
-- Distinct - uniqe value show karta hai
SELECT DISTINCT Genre
FROM books;

-- 10) Find the book with the lowest stock;
SELECT * FROM books
ORDER BY Stock ASC;

-- 11)Retrieve the total number of book sold for each genre;
SELECT b.genre ,sum(o.quantity )   AS total_book_sold
FROM books b
JOIN orders o ON o.book_id = b.book_id
GROUP by b.genre;

-- 12) find the avgerage price of book in the "fantacy" genre;
SELECT AVG(price) 
FROM books
WHERE genre = "fantasy";

-- 13) list customer who have ordered at least 2 orders;
SELECT c.name ,count(o.Order_id)
FROM customers c
JOIN orders o on c.customer_id = o.customer_id
GROUP by c.name 
HAVING COUNT(order_id ) <=3 ;

-- 14) find the most frequently ordered books;
SELECT book_id , COUNT(order_id) as order_count
FROM orders
GROUP by book_id 
ORDER BY order_count DESC LIMIT 1;

SELECT b.title, o.book_id, COUNT(o.order_id) AS order_count
FROM books  b
JOIN orders o ON b.book_id = o.book_id
GROUP by b.title, b.book_id
ORDER BY order_count DESC LIMIT 1;

-- 15) show the top 3 most expencive book of "fantacy " genre;
SELECT * FROM books
WHERE genre = "fantasy"
ORDER BY Price
LIMIT 3 ;

SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM orders;

-- 16) Retrieve the total Quantity of book sold by each auther;
SELECT b.author, SUM(o.quantity ) AS total_quantity_sold
FROM books b 
JOIN orders o ON b.book_id = o.book_id
GROUP by b.author;

-- 17) List the cities wherw customer who spent over 30$ are loacted;
SELECT DISTINCT c.city ,total_amount 
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.Total_Amount <= 300;

-- 18) find the customer who spent the most an order;
SELECT c.customer_id, c.name , sum(o.total_amount ) as total_spent
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
GROUP by c.name , c.customer_id
ORDER BY total_spent DESC
LIMIT 1;

-- 19) calculate the stock remaining after fulfilling all orders;

SELECT b.book_id , b.title , b.Stock, COALESCE(sum(o.quantity),0) AS order_quantity,
b.stock- COALESCE(sum(o.quantity),0) as remming_quantity
FROM books b 
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP by b.book_id, b.title , b.stock;



























































