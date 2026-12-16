# Online Bookstore Data Analysis Using PostgreSQL

## Project Overview

This project focuses on analysing an online bookstore database using PostgreSQL. It explores book information, customer details and order transactions to understand sales performance, customer purchasing behaviour, book popularity and revenue.

The project demonstrates practical SQL skills through data retrieval, filtering, aggregation and table joins to answer business-related questions.

## Tools & Technologies

- **Database:** PostgreSQL
- **SQL Environment:** pgAdmin 4
- **Language:** SQL
- **Data Format:** CSV

## Database Structure

The project consists of three relational tables:

### 1. Books
Stores information about the books available in the bookstore.

| Column | Description |
|---|---|
| Book_ID | Unique book identifier |
| Title | Book title |
| Author | Book author |
| Genre | Book category |
| Published_Year | Year of publication |
| Price | Book price |
| Stock | Stock value recorded in the dataset |

### 2. Customers
Stores customer information.

| Column | Description |
|---|---|
| Customer_ID | Unique customer identifier |
| Name | Customer name |
| Email | Customer email |
| Phone | Customer phone number |
| City | Customer city |
| Country | Customer country |

### 3. Orders
Stores customer order transactions.

| Column | Description |
|---|---|
| Order_ID | Unique order identifier |
| Customer_ID | Reference to the Customers table |
| Book_ID | Reference to the Books table |
| Order_Date | Date of the order |
| Quantity | Number of books ordered |
| Total_Amount | Total order amount |

## SQL Concepts Practised

This project covers the following SQL concepts:

- SELECT statements
- WHERE conditions
- DISTINCT
- ORDER BY
- LIMIT
- Aggregate functions: SUM(), COUNT(), AVG(), MAX()
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- COALESCE()
- Primary Keys and Foreign Keys
- Data filtering and aggregation

## Business Questions Explored

The SQL queries explore questions such as:

1. How many books are available in each genre?
2. Which books were published after 1950?
3. Which customers are from Canada?
4. What is the total revenue generated from orders?
5. Which genre has the highest book sales?
6. What is the average book price in each genre?
7. Which are the three most expensive Fantasy books?
8. How many books has each author sold?
9. Which customers have placed at least two orders?
10. Which book is ordered most frequently?
11. Which customers have spent the most?
12. Which orders have a total amount greater than $20?

## Repository Structure

```text
SQL-Online-Bookstore-Analysis/
│
├── bookstore_analysis.sql
├── Books.csv
├── Customers.csv
├── Orders.csv
└── README.md
```

## How to Run the Project

1. Install PostgreSQL and pgAdmin 4.
2. Clone or download this repository.
3. Create a database named `BOOKSTORE`.
4. Open pgAdmin 4 and connect to the `BOOKSTORE` database.
5. Open the `bookstore_analysis.sql` file in Query Tool.
6. Update the CSV file paths in the COPY statements to match your local computer.
7. Execute the SQL statements to create the tables, import the data and run the analysis queries.

**Note:** The CSV import statements use local Windows file paths. Update these paths before executing the script on another computer.

## Project Objective

The objective of this project is to develop practical SQL skills by working with a relational database and performing data analysis on bookstore transactions.

It demonstrates how SQL can be used to extract meaningful information from structured data and answer real-world business questions.

## Author

**Vivek Viraktamath**

Aspiring Data Analyst | SQL | PostgreSQL | Data Analysis
