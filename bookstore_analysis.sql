CREATE DATABASE BOOKSTORE;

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

- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\SQL_PROJECTS\Books.csv'
CSV HEADER;

 select* from books;
 
-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'C:\SQL_PROJECTS\Customers.csv'
CSV HEADER;

 select* from customers;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\SQL_PROJECTS\Orders.csv'
CSV HEADER;

 select* from orders;

-- retrive all books in the 'fiction' genre
select * from books
where genre = 'Fiction';

-- find the books published after the year 1950
select * from books
where published_year > 1950;

-- list all costumers from canada 
select * from customers
where country ='Canada';

-- show order placed in mov 2023
select * from orders
where order_date between '2023-11-01' and '2023-11-30';

-- retrive the total stocks of book avalaible
select sum (stock) as stocks_avaliable
from books;


-- find the details of the most expensive book  price only 
select 	max(price) as price_x
from books limit 1;

select title , price from books 
order by price desc ;

--  show all customers who order more than 1 quantity of book 
select * from orders
where quantity > 1;

-- list all genre avaliable in the books table 
select distinct genre
from books ;

-- find the book with lowest stock
select title,stock
from books order by stock;

-- retrive all  orders where the total amount exceeds  $20 
select * from orders
where total_amount > 20.00;

-- calculate the total revenue genereated from all orders
select sum(total_amount) as total_revenue
from orders;

-- advance quries

--retrive total number of books  sold for each genere
select b.genre , sum(o.quantity)
from books b
join
orders o 
on
b.book_id = o.book_id
group by b.genre;

--same releated practise 
select genre, avg(price) as stock from books 
group by genre;

-- find the highest price  book in each genre
select genre , max(price) as highest from books
group by genre ;

--find the avereage price of the book in the fantasy genere
select avg(price) as averegae  
from books where genre = 'Fantasy'; 

--show the top3 most expensive books of fantasy genre 
select *
from books
where genre  = 'Fantasy' order by price desc limit 3;

-- retrive the total quantity of books sold by each author
select b.author , sum(o.quantity)
from orders o
join
books b
on 
o.book_id = b.book_id
group by b.author;
 
-- list customers  who have placed atleas 2 orders
select c.name ,  count(*)
from customers c
join 
orders o
on
c.customer_id = o.customer_id
group by c.name
having   count(*) >=2;

select c.customer_id ,c.name, count(o.order_id) as order 
from customers c
join
orders o	
on 
c.customer_id = o.customer_id
group by c.customer_id
having count(Order_id)>=2;

-- find the most frequently order book
select b.title ,b.book_id , count(o.order_id) as order_book
from books b
join
orders o 
on
b.book_id = o.book_id
group by b.book_id , b.title
order by order_book desc  limit 1;

-- list the cities where customers who spent over $30 are located
select distinct c.city , o.total_amount
from customers c
join
orders o
on
c.customer_id = o.customer_id
where o.total_amount>30;

-- find the customers  who spent  the most on orders;
select c.name , c.customer_id , sum(o.total_amount) as total
from customers c
join
orders o
on 
c.customer_id = o.customer_id
group by c.name , c.customer_id
order by total desc limit 3;

-- calculate the stock remeaning after fulfuling all orders
select b.book_id , b.title,b.stock , coalesce(sum(o.quantity),0) as total_quantity , b.stock-coalesce(sum(o.quantity),0) as remeaning 
from books b
left join
orders o
on 
b.book_id = o.book_id 
group by b.book_id 
order by b.book_id;



select * from books;
select* from customers;
select* from orders;



