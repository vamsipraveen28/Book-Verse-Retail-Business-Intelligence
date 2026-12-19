-- =====================================================
-- SPRINT 1: BUSINESS UNDERSTANDING AND DATA UNDERSTANDING
-- =====================================================

--1.1 Company Background

--BookVerse Retail Pvt. Ltd. is a growing online and offline bookstore specializing in books
--across multiple genres, including Fiction, Fantasy, Biography, Mystery, Romance, Science
--Fiction, and Non-Fiction.

--The company manages three core business operations:
--Book Catalog Management
--Customer Management
--Order & Sales Management

--As the business continues to expand, management wants to use historical transactional data to
--understand sales performance, customer purchasing behaviour, product demand, and
--inventory availability.

-- 1.2 ROLE

--My role is a Junior Data Analyst supporting the business team.

-- Responsibilities:

-- Understand the business requirements.
--Understand the relational data model.
--Design and build the postgreSQL database.
--Import and validate the datasets.
--Explore the available data.
--Formulate analytical questions from business objectives.
--Write SQL queries to answer those questions.
--Interpret the results.
--Identify business insights.
--Prepare recommendations for management.

-- 1.3 UNDERSTANDING THE ER DIAGRAMles

-- The BookVerse Retail Business Intelligence & Sales Analytics consists of three
-- interconnected tables

--1. Books Table

--Stores information about books available in the bookstore.
-- Book_ID – Unique identification of each book (Primary Key).
--- Title – Name of the book.
--Author – Name of the author.
-- Genre – Category of the book.
-- Published_Year – Year of publication.
-- Price – Price of the book.
-- Stock – Available quantity of books.

--2. Customers Table

--Stores information about customers registered with BookVerse.
-- Customer_ID – Unique identification of each customer (Primary Key).
-- Name – Customer's name.
-- Email – Customer's email address.
--Phone – Customer's contact number.
-- City – Customer's city.
-- Country – Customer's country.

--3. Orders Table

--Stores information about customer purchases.
-- Order_ID – Unique identification of each order (Primary Key).
-- Customer_ID – References the Customers table (Foreign Key).
-- Book_ID – References the Books table (Foreign Key).
-- Order_Date – Date of purchase.
-- Quantity – Number of books purchased.
--Total_Amount – Total amount of the order record.

-- TABLE RELATIONSHIPS

--There are two main relationships in the BookVerse database.

--Relationship 1: Customers and Orders
-- One customer can place multiple orders.
--Each order belongs to one customer.
-- Customer_ID is the Primary Key in Customers and Foreign Key in Orders.
--One-to-Many (1:M)

--Relationship 2: Books and Orders
-- One book can appear in multiple orders.
-- Each order record refers to one book.
--Book_ID is the Primary Key in Books and Foreign Key in Orders.

-- =====================================================
-- 1.4 ANALYTICAL THINKING FROM THE ER DIAGRAM
-- =====================================================

--1. Identify customers who have placed multiple orders.

--Business Requirement: Management wants to identify customers who frequently place orders.
-- Tables Required: Customers and Orders.
--Relevant Columns:
-- Customers: Customer_ID, Name.
-- Orders: Order_ID, Customer_ID.
-- Relationship: Customers and Orders have a One-to-Many (1:M) relationship through Customer_ID.
--Information to Examine: Customer names and the number of orders placed by each customer.
--Logical Flow: Connect Customers with Orders using Customer_ID, count the orders for each customer and identify customers who have placed more than one order.

--2. Identify books that have sold the highest number of copies.
--Business Requirement: The Sales team wants to identify the best-selling books.
--Tables Required: Books and Orders.
--Relevant Columns:
-- Books: Book_ID, Title, Author.
-- Orders: Book_ID, Quantity.
-- Relationship: Books and Orders have a One-to-Many (1:M) relationship through Book_ID.
--Information to Examine: Book titles and total quantities sold.
-- Logical Flow: Connect Books with Orders using Book_ID, calculate the total quantity sold for each book and compare the results to identify the highest-selling books.

--3. Compare customers based on their total purchase amount.
--Business Requirement: Management wants to identify customers who contribute the highest revenue.
--- Tables Required: Customers and Orders.
-- Relevant Columns:
-- Customers: Customer_ID, Name.
-- Orders: Customer_ID, Total_Amount.
-- Relationship: Customers and Orders are connected through Customer_ID with a One-to-Many relationship.
-- Information to Examine: Customer names and their total purchase amounts.
--Logical Flow: Connect Customers with Orders, calculate the total purchase amount for each customer and compare customers based on their spending.

--4. Compare customer purchasing behaviour across different countries.
--Business Requirement: The Marketing team wants to understand purchasing patterns in different countries.
-- Tables Required: Customers and Orders.
-- Relevant Columns:
-- Customers: Customer_ID, Name, Country.
-- Orders: Customer_ID, Quantity, Total_Amount, Order_Date.
-- Relationship: Customers and Orders are connected through Customer_ID.
-- Information to Examine: Country-wise customer count, number of orders, quantity purchased and total revenue.
-- Logical Flow: Connect Customers with Orders, group the purchasing information by country and compare sales revenue, order volume and customer purchasing behaviour across countries.

--5. Identify which genres generate the highest revenue.
--Business Requirement: Management wants to identify the most profitable book genres based on sales revenue.
-- Tables Required: Books and Orders.
-- Relevant Columns:
-- Books: Book_ID, Title, Genre.
-- Orders: Book_ID, Total_Amount.
-- Relationship: Books and Orders are connected through Book_ID.
-- Information to Examine: Genre-wise total revenue generated from book sales.
-- Logical Flow: Connect Books with Orders, classify books based on their genres, calculate total revenue for each genre and compare the results to identify the highest revenue-generating genres.

--6. Identify books with low stock levels.
--Business Requirement: The Inventory team wants to identify books that have limited stock availability.
--Tables Required: Books.
--Relevant Columns:
--Books: Book_ID, Title, Author, Genre, Stock.
--Relationship: Only the Books table is required, so no table relationship is necessary.
--Information to Examine: Available stock quantity for each book.
--Logical Flow: Examine the Stock column, compare the available quantities against a defined minimum stock level and identify books that require replenishment.

--7. Understand whether highly stocked genres also generate high sales.
--Business Requirement: The Operations team wants to compare inventory availability with sales performance across genres.
--Tables Required: Books and Orders.
--Relevant Columns:
-- Books: Book_ID, Title, Genre, Stock.
-- Orders: Book_ID, Quantity, Total_Amount.
--Relationship: Books and Orders are connected through Book_ID.
---Information to Examine: Genre-wise available stock, total quantity sold and revenue generated.
--Logical Flow: Connect Books with Orders, group the information by genre, calculate total available stock and sales performance, and compare both values to understand whether high-stock genres also generate high sales.

--8. Identify books that have never been purchased.
--Business Requirement: Management wants to identify books that have not received any orders.
--Tables Required: Books and Orders.
--Relevant Columns:
-- Books: Book_ID, Title, Author.
-- Orders: Book_ID, Order_ID.
-- Relationship: Books and Orders are connected through Book_ID.
--Information to Examine: All available books and their corresponding order records.
--Logical Flow: Compare the Books table with the Orders table using Book_ID, identify books that do not have matching order records and list those books as never purchased.

--9. Compare sales performance across different years and months.
--Business Requirement: The Sales team wants to understand sales trends and identify periods with high and low revenue.
--Tables Required: Orders.
-- Relevant Columns:
-- Orders: Order_ID, Order_Date, Quantity, Total_Amount.
-- Relationship: Only the Orders table is required, so no table relationship is necessary.
--Information to Examine: Year-wise and month-wise revenue, order count and quantity sold.
--Logical Flow: Examine the Order_Date column, separate the data by year and month, calculate total revenue and order quantities for each period, and compare the results to understand sales trends over time.

-- END OF SPRINT 1

---sprint 2:Database Setup

--2.1 Create  database
--create a data base name BookVerse_DB

CREATE DATABASE BookVerse_DB;

--2.2 Create tables
--create a table with name books

CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(250) NOT NULL,
    Author VARCHAR(150) NOT NULL,
    Genre VARCHAR(80),
    Published_Year INT,
    Price DECIMAL(10,2),
    Stock INT
);

--create a table with name customers

CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(120),
    Email VARCHAR(150) UNIQUE,
    Phone VARCHAR(20),
    City VARCHAR(100),
    Country VARCHAR(100)
);

--create a table with name orders

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2),

    CONSTRAINT FK_Order_Customer
        FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID),

    CONSTRAINT FK_Order_Book
        FOREIGN KEY (Book_ID)
        REFERENCES Books(Book_ID)
);

-- 2.3 Import CSV files
--It's provides three datasets:
-- Books CSV
--Customers CSV
--Orders CSV

select * from books;

select * from customers;

select * from orders;

-- END OF SPRINT 2

--sprint 3:Basic Analysis /Data Exploration

--Q1. What is the total number of books
select count(*) as total_books from books;

--Q2. What is the total number of customers?
select count(*) as total_customers from customers;

--Q3. What is the total number of orders?
select count(*) as total_orders from orders;

---Q4. What are the different genres available?
select distinct genre from books;

---Q5. What are the different countries represented in customer data?
select distinct country from customers;

---Q6. What is the total quantity of books sold?
select sum(quantity) as total_quantity from orders;

--Q7. What is the total revenue generated?
select sum(total_amount) as total_revenue from orders;

--Q8. What is the average order value?
select avg(total_amount) as avg_order_value from orders;

-- END OF SPRINT 3

--sprint 4:objective based Analysis
--4.1 Sales Performance Analysis

---Q1. What is the overall sales revenue?
select sum(total_amount) as revenue from orders;

--Q2. How many total orders were placed?
select count(*) as total_orders from orders;

---Q3. What is the total quantity of books sold?
select sum(quantity) as total_quantity from orders;

--Q4. Which books generate the highest revenue?
select b.Book_ID,b.Title,sum(o.Total_Amount) as total_revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title
order by total_revenue desc;

--Q5. Which authors generate the highest revenue?
select b.Author,sum(o.Total_Amount) as total_revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Author
order by total_revenue desc;

---Q6. Which genres generate the highest revenue?
select b.Genre,sum(o.Total_Amount) as total_revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Genre
order by total_revenue desc;

--Q7. What are the yearly sales trends?
select extract(year from Order_Date) as sales_year, sum(Total_Amount) as yearly_revenue
from Orders
group by extract(year from Order_Date)
order by sales_year;

---Q8. What are the monthly sales trends?
select extract(month from Order_Date) as sales_month,sum(Total_Amount) as monthly_revenue
from Orders
group by extract(month from Order_Date)
order by sales_month;

--Q9. Which books have the highest selling quantity?
select b.Title,sum(o.Quantity) as total_quantity_sold
from Books b
join Orders on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title
order by total_quantity_sold desc;

---Q10. Which books generate the highest revenue per order?
select b.Title,max(o.Total_Amount) as highest_order_amount
from Books b
join Orders o
on b.Book_ID= o.Book_ID
group by b.Book_ID, b.Title
order by highest_order_amount desc;

--4.2 Customer Purchasing Behaviour

---Q1. Which customers placed the highest number of orders?
select c.Customer_ID,c.Name,count(o.Order_ID) as total_orders 
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
order by total_orders desc;

--Q2. Which customers contribute the highest purchase amount?
select c.Customer_ID,c.Name,sum(o.Total_Amount) as total_purchase
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
order by total_purchase desc;

---Q3. Who are the repeat customers?
select
    c.Customer_ID,
    c.Name,
    count(o.Order_ID) as total_orders
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
having count(o.Order_ID) > 1
order by total_orders desc;

---Q4. What is the average spending of each customer?
select c.Customer_ID,c.Name,round(avg(o.Total_Amount), 2) as avg_spending
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
order by avg_spending desc;

--Q5. Which countries generate the highest revenue?
select Country,sum(o.Total_Amount) as total_revenue
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Country
order by total_revenue desc;

---Q6. How many customers are there in each country?
select Country,count(*) as total_customers
from Customers
group by Country
order by total_customers desc;

--Q7. Which customers purchased books from multiple genres?
select c.Customer_ID,c.Name,count(distinct b.Genre) as genres_purchased
from Customers c
joinOrders o
on c.Customer_ID = o.Customer_ID
join Books b
ON o.Book_ID = b.Book_ID
group by c.Customer_ID, c.Name
having count(distinct b.Genre) > 1
order by genres_purchased desc;

--Q8. How does customer purchasing behaviour change over time?
select
    extract(month from o.Order_Date) as order_month,
    count(distinct o.Customer_ID) as active_customers,
    count(o.Order_ID) as total_orders,
    sum(o.Total_Amount) as total_revenue
from Orders o
group by  extract(month from o.Order_Date)
order by order_month;

--Q9. Which customers have never placed an order?
select c.Customer_ID,c.Name
from Customers c
left join Orders o
on c.Customer_ID = o.Customer_ID
where o.Order_ID isnull;

--4.3 Product and Genre Performance

--Q1. Which books have the highest quantity sold?
select b.Title,sum(o.Quantity) as quantity_sold
from Books b
join Orders o
on b.Book_ID = o.Boodk_ID
group by b.Book_ID, b.Title
order by quantity_sold desc ;

---Q2. Which books generate the highest revenue?
select b.Title, sum(o.Total_Amount) as revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title
order by revenue desc;

---Q3. What are the genre-wise sales quantities?
select b.Genre,sum(o.Quantity) as total_quantity_sold
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Genre
order by total_quantity_sold desc;

---Q4. What is the genre-wise revenue?
select b.Genre,sum(o.Total_Amount) as total_revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Genre
order by total_revenue desc;

---Q5. Which authors have the highest book sales?
select b.Author,sum(o.Quantity) as books_sold,sum(o.Total_Amount) as revenue
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Author
order by revenue desc;

--Q6. Which books have the highest prices?
select Title,Author,Price
from Books
order by Price desc;

--Q7. Which books have low sales?
select b.Title,coalesce(sum(o.Quantity), 0) as quantity_sold
from Books b
left join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title
order by quantity_sold asc;

--Q8. Which books have never been ordered?
select b.Book_ID,b.Title
from Books b
left join Orders o
on b.Book_ID = o.Book_ID
where o.Book_ID is null;

--Q9. Is there a relationship between product price and sales quantity?
select b.Title,b.Price,coalesce(sum(o.Quantity), 0) as quantity_sold
from Books b
left join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Price
order by b.Price desc;

--4.4 Inventory Position Analysis
---Q1. What are the current stock levels of all books?
select Book_ID,Title,Stock
from Books
order by Stock asc;

---Q2. Which books have low stock?
select Book_ID,Title,Stock
from Books
where Stock <= 10
order by Stock asc;

--Q3. How much stock is available in each genre?
select Genre,sum(Stock) as total_stock
from Books
group by Genre
order by total_stock desc;

---Q4. What is the inventory value by genre?
select Genre,sum(Price * Stock) as inventory_value
from Books
group by Genre
order by inventory_value desc;

--Q5. What is the inventory value by author?
select Author,sum(Price * Stock) as inventory_value
from Books
group by Author
order by inventory_value desc;

---Q6. Which books have the highest inventory value?
select Title,Price,Stock,(Price * Stock) as inventory_value
from Books
order by inventory_value desc;

---Q7. Which books have high stock but low sales?
select b.Title,b.Stock,coalesce(sum(o.Quantity), 0) asquantity_sold
from Books b
left join  Orders o
on b.Book_ID = o.Book_ID
group by  b.Book_ID, b.Title, b.Stock
having b.Stock > 50 and coalesce(sum(o.Quantity), 0) < 10
order by b.Stock desc;

---Q8. Which books have low stock but high sales?
select b.Title,b.Stock,sum(o.Quantity) as quantity_sold
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Stock
having  b.Stock <= 10 and sum(o.Quantity) > 20
order by quantity_sold desc;

---Q9. Which books have never been ordered and still have stock?
select b.Book_ID,b.Title,b.Stock
from Books b
left join Orders o
on b.Book_ID = o.Book_ID
where o.Book_ID is null and b.Stock > 0;

---4.5 Sales and Inventory Opportunities

---Q1. Which high-selling books have low stock?
select b.Title,b.Stock,
    sum(o.Quantity) as quantity_sold
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Stock
having b.Stock <= 10 and sum(o.Quantity) > 20
order by quantity_sold desc;

---Q2. Which books have high stock but low sales?
select b.Title,b.Stock,
    coalesce(sum(o.Quantity), 0) as quantity_sold
from Books b
left join Orders o
on b.Book_ID = o.Book_ID
 b.Book_ID, b.Title, b.Stock
having  b.Stock > 50 and coalesce(sum(o.Quantity), 0) < 10;

---Q3. Which genres have high revenue but low stock?
select b.Genre,
    sum(b.Stock) as total_stock,
    sum(b.Price * b.Stock) as inventory_value,
    coalesce(sum(s.quantity_sold), 0) as quantity_sold,
    coalesce(sum(s.revenue), 0) as total_revenue
from Books b
left join (
    select Book_ID,
        sum(Quantity) as quantity_sold,
        sum(Total_Amount) as revenue
    from Orders
    group by Book_ID
) s
on b.Book_ID = s.Book_ID
group by b.Genre
order by total_revenue desc;

---Q4. Who are the high-value customers?
selectb c.Customer_ID,c.Name,count(o.Order_ID) as total_orders,
        sum(o.Total_Amount) as total_spending
from Customers c
join Orders o
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
order by total_spending desc
limit 10;

--Q5. Which books have strong demand?
select b.Title,sum(o.Quantity) as total_quantity_sold,b.Stock
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Stock
order by total_quantity_sold desc
limit 10;

---Q6. Which customers purchase across multiple genres?
select c.Name,
    count(distinct b.Genre) as genres_purchased,
    sum(o.Total_Amount) as total_spending
from Customers c
Join Orders o
on c.Customer_ID = o.Customer_ID
join Books b
on o.Book_ID = b.Book_ID
group by c.Customer_ID, c.Name
having count(distinct b.Genre) > 1
order by genres_purchased desc;

--Q7. Which books may require promotional attention?
select b.Title,b.Genre,b.Price,b.Stock,
       coalesce(sum(o.Quantity), 0) as quantity_sold
from Books b
left join Orders o
onb.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Genre, b.Price, b.Stock
having coalesce(sum(o.Quantity), 0) < 5 and b.Stock > 20
order by b.Stock desc;

---Q8. Which books may require replenishment?
select b.Title,b.Stock,sum(o.Quantity) as quantity_sold
from Books b
join Orders o
on b.Book_ID = o.Book_ID
group by b.Book_ID, b.Title, b.Stock
having b.Stock <= 10 and sum(o.Quantity) > 20
order by quantity_sold desc;

--Findings and Business Insights

--Project: BookVerse Retail Business Intelligence & Sales Analytics

--1. Introduction
--Findings and Business Insights are important parts of a Data Analytics project. After analysing the business data, we identify useful patterns, trends and problems that help management make better business decisions.

--In the BookVerse project, we analyse book sales, customer purchasing behaviour, genre performance and inventory levels to understand overall business performance.

--2. Key Findings and Business Insights

--1. Customer Purchasing Behaviour

--Findings:
--Identifying customers who place multiple orders.
--Finding customers who contribute the highest purchase amount.
--Understanding customer purchasing behaviour across countries.
--Identifying customers who purchase books from multiple genres.

--Business Insights:
--Repeat customers indicate customer loyalty.
--High-value customers can be targeted with loyalty programmes.
--Country-wise purchasing patterns help identify potential markets.
--Customer preferences can help the Marketing team create targeted campaigns.

--2. Sales Performance

--Findings:
--Identifying books with the highest sales quantity.
--Finding books and authors generating the highest revenue.
--Comparing monthly and yearly sales performance.
--Identifying the highest revenue-generating genres

--Business Insights:
--Best-selling books can be prioritised for inventory replenishment.
--High-revenue authors can be included in promotional campaigns.
--Monthly sales trends help identify seasonal demand.
--High-performing genres can receive greater marketing attention.

--3. Product and Genre Performance

--Findings:
--Identifying the most popular books.
--Comparing genre-wise sales performance.
--Identifying books with low sales.
--Finding books that have never been purchased.

--Business Insights:
--Popular books should be maintained in sufficient stock.
--High-performing genres can be promoted to increase revenue.
--Low-selling books may require discounts or promotional activities.
--Books with no purchases may require pricing or marketing reviews.

--4. Inventory Analysis

--Findings:
--Identifying books with low stock levels.
--Finding books with high stock but low sales.
--Comparing inventory availability across genres.
--Calculating the total inventory value.

--Business Insights:

--Low-stock, high-demand books should be replenished.
--Excess inventory should be monitored to reduce holding costs.
--Inventory planning should be based on sales demand.
--Regular stock monitoring helps prevent stock shortages.

--5. Sales and Inventory Opportunities

--Findings:
--Identifying high-selling books with low stock.
--Finding high-stock books with low sales.
--Comparing genre-wise revenue and inventory.
--Identifying high-value and repeat customers.

--Business Insights:

-- Replenish books with strong demand and limited stock.
--Introduce promotional campaigns for slow-moving books.
--Focus on genres that generate strong revenue.
--Introduce loyalty rewards to retain valuable customers.

--3. Overall Business Recommendations

--Based on the analysis, BookVerse management can consider the following recommendations:

--1. Improve Customer Retention: Provide special discounts and rewards to repeat customers.

--2. Increase Sales Revenue: Focus on best-selling books and high-performing genres.

--3. Optimize Inventory: Maintain sufficient stock for high-demand books and avoid overstocking slow-moving products.

--4. Improve Marketing Strategies: Run targeted campaigns based on customer preferences and purchasing behaviour.

--5. Monitor Sales Trends: Regularly analyse monthly and yearly sales to improve business planning.

--6. Identify Growth Opportunities: Explore countries, genres and customer segments with potential for increased sales.

--4. Conclusion

--The BookVerse Retail Business Intelligence & Sales Analytics project helps understand overall business performance through data analysis.

--By analysing customer behaviour, sales performance, product performance and inventory levels, management can identify business opportunities, improve customer satisfaction, increase revenue and make better inventory decisions.

--The insights generated through PostgreSQL can also be presented using Power BI dashboards for effective business monitoring and decision-making.



