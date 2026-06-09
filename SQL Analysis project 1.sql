--creating schema
create schema lux_sql;
set search_path to lux_sql;
--creating customer tables
create table customers(
customer_id serial primary key,
First_name varchar(50)not null,
Last_name Varchar(50)not null,
email Varchar(50)unique not null,
Phone_Number Char(13)
);
--inserting data
INSERT INTO customers (first_name, last_name, email, phone_number)
VALUES 
('John','Doe','john.doe@example.com','+254712345678'),
('Jane','Smith','jane.smith@example.com','+254798765432'),
('Paul','Otieno','paul.otieno@example.com','+254701234567'),
('Mary','Okello','mary.okello@example.com','+254711223344');

select * from customers;

--creating books table
CREATE TABLE books ( 
book_id SERIAL PRIMARY KEY,
title VARCHAR(150) NOT NULL,
author VARCHAR(100),
price NUMERIC(8, 2) NOT NULL, 
published_date DATE ); 

--inserting data into books table
 INSERT INTO books (title, author, price, published_date) 
 VALUES 
 ('Understanding SQL', 'David Kimani', 1500.00, '2023-01-15'), 
 ('Advanced PostgreSQL', 'Grace Achieng', 2500.00, '2023-02-20'),
 ('Learning Python', 'James Mwangi', 3000.00, '2022-11-10'),
 ('Data Analytics Basics', 'Susan Njeri', 2200.00, '2023-03-05');
select * 
from books;

--creating orders table
CREATE TABLE orders ( 
order_id SERIAL PRIMARY KEY, 
customer_id INT REFERENCES customers(customer_id),
book_id INT REFERENCES books(book_id), 
order_date DATE DEFAULT CURRENT_DATE ); 

--inserting into orders table
select  * from orders;
INSERT INTO orders (customer_id, book_id, order_date) 
VALUES 
(1, 3, '2023-04-01'),
(2, 1, '2023-04-02'), 
(3, 2, '2023-04-03'), 
(4, 4, '2023-04-04'), 
(1, 2, '2023-04-05');
select *
from orders;


--table manipulation
--adding a column to a table 
alter table customers
add column city varchar(100);
select * from customers;

alter table orders
add column quantity numeric default 1 ;

--updating the existing data
update customers 
set city='Nairobi'
where customer_id=1;

--updating multiple rows with case statement 
update customers 
set city=case customer_id
when 1 then 'Nairobi'
when 2 then 'Mombasa'
when 3 then 'Kisumu'
when 4 then 'Nakuru'
else city
end;

--updating orders with specific quantity 
update orders
set quantity=case order_id
when 1 then 2
when 2 then 1
when 3 then 3
when 4 then 2
when 5 then 1 
else quantity 
end;

--deleting columns in sql
alter table books
drop column published_date;
select * from books;

-- deleting a specific row 
delete from orders 
where order_id=3;
--inserting data into a table
--inserting single row
insert into customers(first_name,last_name,email,phone_number,city)
values
('Ali','Hassan','ali.hassan@email.com', '+25463527739','Nairobi');

--inserting multiple rows 
insert into books (title,author,price)
values
('intro to sql','kimani',1001.00),
('datascience 101','sarah mwangi',2000);


--common sql keywords
--select is used to retrieve data 
--example you list book titles with authors
select book_id,title,author
from books;
--list all orders with customer_id and order_id
select customer_id, order_id

from orders;
--list all orders with customer_id and order_id
select first_name,last_name,city
from customers
where city='Nairobi';

--order quantity was greater than one
select order_id, order_date 
from orders o
where quantity>1;

--customer orders for customer id onne
select  order_id
from orders 
where customer_id=1;

---order by used sorting ascending to decending ot from ascending
--title and price from lowest to highest
select title,price
from books 
order by price asc;
---list all orders by date 
select order_id,customer_id,book_id,order_id,order_date
from orders
order by order_date desc

---Group By  group and summarise data
--each book author has alter 
select author, count(*) as total_books
from books b 
group by author;

select city, count(*) as totalcustomerspercity
from customers
group by city;

--having 
--used to filter after grouping
--show authors with more than one book
select author, count(*) as booksmorethanone
from books b group by author having count(*)>1;

--show customers with more than one order
select orders.customer_id, count(*) as customerswithmorethanoneorder
from orders group by orders.customer_id having count(*)>1;

--LIMIT -restrict  number of results 
-- example show top2 most expensive books
select title, price from books order by price desc limit 2;
--cheapest book
select title,price from books order by price asc limit 1;
--select from(table)join where group having order by limit)0RDER 
--aggregate functions
--COUNT used to count the no of rows that match a condition 
--example count total customers
select count(*) as total_customers from customers;
--count customers in Kisumu 
select count(*) as  customersinkisumu from customers where city='Kisumu';
---count sum avg max min research on them 
--research hoew to insert a table in sql

--average minimum price 
select Min(price) as Minimumprice
from Books;
--average maximum price 
select max(price) as Maximumprice
from books;
--average aggregation
select avg(price) as averageprice
from books;
--average aggregation into two decimal places 
select avg(price)  ::numeric (10,2) as averageprice2dps
from books;

--how many books are in the books table 
select count(*) from books;
--sum aggregate function
--sum for numeric column
--eg what is the total quantity of all orders
select sum(quantity) as totalquantities from orders 

--total What is the total quantity of books ordered for book_id = 2?
select sum(quantity) as quantities from orders where book_id=2;
--average mean of value in a numeric value
--aversge price of books
select avg(price) as averageprice from books;
--average quantity of books orders for customer id 3
select avg(quantity) as averagebookorders from orders where customer_id=3;
select * from orders;

--MAX - finds the largest value of a numeric column 
--higehest quantity of orders made
select max(quantity) as maxquantity from orders;
--latest order date in the orders table
select max(order_date) as latestorderdate from orders;

--Minimum value
--finds the smallest value in a numeric column
--earliest order date in orders table
select min(order_date) as earliestorderdate from orders;


---SQL OPERATORS
--SQL COMPARISON OPERATORS
---
--EQUALS OPERATOR
--SELECTS ROWS WHERE COLUMNS ,ATCHES EXACT VALUE
--FIND BOOKS WITH PRICE = 2500
select * from books where price=2500;
--get books titled learning python
select * from books where title='Learning Python';
-- not equals (<>,!=)
--list customers not in eldoret 
select * from customers where city !='eldoret';
-- find books not by grace achieng 
select * from books where author <>'Grace Achieng';
---The greater than
--select rows where value is greater that the given value(>)
--customers with customer id greater that 2
select * from customers where customer_id >2;
--orders placed after 2023-04-04
select * from orders where order_date >'2023-04-04';
--less than(<)
--colum value is less than the given value
-- show orders with quantities less than 2
select * from orders where quantity <2;
--list books price under 2000
select * from books where price<2000;
--greater than or equal to (>=)
--value is greater than or equal to
--Orders with quantity ≥ 2
select * from orders where quantity >=2;
--Show orders placed on or after '2023-04-03'.
select * from orders where order_date>='2023-04-03';
--less than or equal to (<=)
--column value is less than or equal to the given value 
--books priced less than or equal to 2200
select * from books where price <=2200;
--customer id less than or equal to 3 
select * from customers where customer_id<=3;
--BETWEEN 
--rows with columns between given valuers
--books priced betn 2000 and 3000
select * from  books where price between 2000 and 3000;
-- Get orders placed between '2023-04-01' and '2023-04-03'.
select * from orders where order_date between '2023-04-01' and '2023-04-03';
--Show orders with quantity between 1 and 2.
select * from orders where quantity between 1 and 2;
--List customers with customer_id between 1 and 2.
select * from customers where customer_id between 1 and 2;

--LIKE(MATCHES)(%),
--first name starting with J
select * from customers where first_name like 'J%';
--books with title containing  'advanced'
select * from books where title like '%Advanced%';
---authores with last name starting with Achieng 
select * from books where author like '%Achieng';
--Find books with title containing 'Python'

select * from books where title like '%Python%';
--List customers with email ending with 'gmail.com'
select * from customers where email like '%gmail.com';

delete from customers 
where customer_id = 5;

select *
from customers;

insert into customers (customer_id, first_name, last_name, email,phone_number, city)
values
(5, 'ali', 'hassan', 'ali.hassan@gmail.com', '+25478965432','Nairobi');
--Show books with title starting with 'U'
select * from books where title like 'U%';
--Get customers with first name containing 'a'
select * from customers where first_name like '%a%';
--books with title containing analytics
select * from books where title like '%Analytics%';
--IN 
-- filters record by matching any value in a list 
--customers in KIsumu or in Nairobi
select * from customers where city in ('Kisumu', 'Nairobi');
-- books authored by james mwangi or susan Njeri
select * from books where author in ('James Mwangi','Susan Njeri');

-- LOGICAL OPERATORS 
--ALLOW US TO COMBINE CONDITIONS
--AND
--combines 2 or more coditioms and must be correct for a row to be included
--orders with quatity greater or equal to 2 or customer id equals to 1
select * from orders where quantity >=2 and customer_id=1;
--books PRICEDover 2000 and authoered by JAMES MWANGI
select * from books where price>2000 and author='James Mwangi';

---OR
-- combines two or more conditions and if and of the condition is true the row is included 
--customers from nairobi or kisumu
select * from customers where city='Nairobi' or city='Kisumu';
-- find order with quantity 3 or customer id=4
select * from orders where quantity=3 or customer_id=4;
--List customers from 'Kisumu' or 'Mombasa'. 
select * from customers where city='Kisumu' or city='Mombasa';

--2. Show books priced over 2500 or authored by 'Grace Achieng'. 
select * from books where price>2500 or author='Grace Achieng';

--3. Find orders with quantity = 1 or order date = '2023-04-02'. 

select * from orders where quantity=1  or order_date='2023-04-02';

--NOT reverses the result of a condition
--customers not in Kisumu
select * from customers where not CITY='Kisumu';
--NOT AUTHORED BY david Kimani
select * from books where not author ='David Kimani';

--1. List books not priced at 1500.
select * from books where not price=1500;

 --2. Find customers not from 'Nairobi'. 
select * from customers where not city='Nairobi';

--3. Show orders not with quantity = 2
select * from orders where not quantity =2;

--SQL ARITHMETIC APERATORS
-- + ADDS TWO NUMBERS TOGETHER 
--add 200 to every BOOK PRICE
select title,price,price+200 as newprice from books;
-- add 10 to each order quantity
select  order_id,customer_id,quantity,quantity+10 as newquantity from orders;
--two numbers dirrectly in a query 87 plus 169
select 87+169 as total;
--SUBTRACTION
--REDUCE BOOK PRICE BY 150
select title,price,price-150 as newestprice from books;
-- subtract 500-275
select 500-275 as subtractionexample;

--MULTIPLICATION
--DOUBLE THE BOOK PRICES
select title, price, price*2 as doubled  from books;
--15 TIMES 75
select 15*75 as multipliedexample;
-- DIVISION
-- DIVIDE QUANTITY BY 4 
select order_id,quantity,quantity/4 as dividedquantity from orders;

--modulus
--remainder of books price divided by 3 
select title,price,price%3 as percentageprice from books;
--RESEARCH ON 
-- WINDOWS FUNCTIONS
set search_path to lux_sql;
select * from customers;
show search_path;

--Row number 
select order_id,first_name,last_name,order_date, 
row_number() over(partition by orders.customer_id order by orders.order_date) 
as row_num from orders join customers on orders.customer_id=customers.customer_id;

--Rank,
--customers based on the total quantity of books ordered
select customers.first_name,customers.last_name,SUM(orders.quantity) as total_quantity ,
dense_rank() over(order by sum(orders.quantity) desc)as rank 
from orders join customers on orders.customer_id=customers.customer_id
group by customers.first_name,customers.last_name;

select*from orders;

alter table orders
add column quantity int;
select * from orders;

--LEAD 
--COMPARE CURRENT WITH NEXT
-- CUSTOMER ORDERS WITH CURRENT ROW WITH ONE IN NEXT ROW 
select order_id,customer_id,quantity, lead(quantity) over(order by order_id) as next_quantity 
from orders;

--LAG
--current quantity with previous quantity
select order_id,customer_id,quantity, lag(quantity) over(order by order_id) as previous_quantity
from orders;

---NTILE
--used to didide data into groups 
--customers into 2 groups based on total order quantity
select customers.first_name,customers.last_name,SUM(orders.quantity) as total_quantity,
ntile(3)over(order by sum(orders.quantity) desc) as quantity_tile
from orders join customers on orders.customer_id=customers.customer_id
group by customers.first_name, customers.last_name;

--PARTION BY
--TOTAL QUANTITY OF ORDERS FOR EACH CUSTOMER AND AVR PRICE OF BOOKS ORDERED BY EACH CUSTOMER
select customers.first_name,customers.last_name,Sum(orders.quantity) as total_quantity,avg(books.price) as avg_price,
sum(orders.quantity)over(partition by orders.customer_id ) as total_order_quantity 
from orders join customers on orders.customer_id=customers.customer_id 
join books on orders.book_id=books.book_id 
group by customers.first_name , customers.last_name, orders.quantity, orders.customer_id;

--JOINS at least two tables
--INNER JOINS- returns matching values in the two tables
create table Employees(
employee_id serial primmary key,
first_name varchar(50)not null,
last_name varchar(50)not null,
department_id int);

create table department(
department_id serial primary key,
department_name varchar(50));

insert into Employees(first_name,last_name,department_id)
values('Michael','Musyimi',1),
('Tabitha','Musyimi',2),
('Monicah','Musyimi',3),
('Lydiah','Mwake',4),
('Josphat','Mbuuko',5),
('Dickson','Mwangangi',6);

select * from department;
insert into department(department_name)
values('Engineering'),
('Sales'),
('Marketing'),
('Finance');

create table Employees_clean as
select distinct * from Employees;

drop table Employees;
alter table Employees_clean rename to Employees;



--INNER JOIN
select Employees.first_name,department.department_name
from Employees
inner join department on Employees.department_id=department.department_id;

select distinct Employees.first_name,department_name
from Employees
inner join department on Employees.department_id=department.department_id;

--List all customers and their order ids
select
 c.first_name,
 c.last_name,
 o.order_id
from customers c
inner join orders o
on c.customer_id=o.customer_id;

--show the full name of customers and the title of the books they've ordered
select 
 c.first_name,
 c.last_name,
 b.title
from customers c
inner join orders o
on c.customer_id=o.customer_id 
inner join books b
on o.book_id=b.book_id;

--Left join
--List all orders with book titles even if some book details are missing
--order id book title quantity
select orders.order_id,books.title,orders.quantity
from orders 
left join books on orders.book_id=books.book_id;

--all customers with total quantity of books if any
--customer name,total quantity
select customers.first_name,customers.last_name,sum(orders.quantity)as total_quantity
from customers
left join orders on customers.customer_id=orders.customer_id 
group by customers.first_name,customers.last_name;
select * from orders;

--Right Join
select customers.first_name,customers.last_name,sum(orders.quantity)as total_quantity
from orders
right join customers on orders.customer_id=customers.customer_id 
group by customers.first_name,customers.last_name;

--Employees and all departments
--Employee name and department name
select Employees.first_name,Employees.last_name,department.department_name
from Employees
right join department on Employees.department_id=department.department_id;

select distinct Employees.first_name,Employees.last_name,department.department_name
from Employees
right join department on Employees.department_id=department.department_id;

--Full outer join combines the left and right join and with match it gives null
--Combine employee and department table
--employee name and department name
select distinct Employees.First_name,Employees.Last_name,department.department_name
from Employees
full outer join department on Employees.department_id=department.department_id;


-- Table: mental_health_patients
CREATE TABLE mental_health_patients (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    diagnosis VARCHAR(100)
);
 select * from mental_health_patients;

-- Table: mental_health_doctors
CREATE TABLE mental_health_doctors (
    doctor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialization VARCHAR(100)
);
select * from mental_health_doctors;
 
-- Table: mental_health_visits
CREATE TABLE mental_health_visits (
    visit_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_date DATE,
    visit_type VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES mental_health_patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES mental_health_doctors(doctor_id)
);
select * from mental_health_visits;

--Calculate Total visits per patient
--First name,last name then subquery that calculates total visits
--Subquery and Alias
select first_name,last_name,
(select count(*)from mental_health_visits where patient_id=mental_health_patients.patient_id)as total_visits
from mental_health_patients;
--the subquery will execute first.

--Latest date of doctors visits per patient
select first_name,last_name,
(select max (visit_date) from mental_health_visits where patient_id=mental_health_patients.patient_id)as latest_doctors_visits
from mental_health_patients;

-- Count visits per diagnosis
--subquery will count the total visits per diagnosis
--Subquery in from clause
--creates a temporary table that the outer query can use 
--count the visits per diagnosis outer subquery retrives diagnosis and total visit count
select diagnosis,total_visits 
from (select diagnosis,count(*) as total_visits
	from mental_health_patients 
	group by diagnosis)
as diagnosis_visits;

--AVR AGE PER DIAGNOSIS
select diagnosis,Avg_age
from (select diagnosis,avg(age) as Avg_age 
	from mental_health_patients
	group by diagnosis)
as diagnosis_age;

--sub queries in Where clause 
--filter records based on results of another query
--patients who visited a psychologist
select first_name,last_name
from mental_health_patients 
where patient_id in (
	select patient_id from mental_health_visits 
	join mental_health_doctors on mental_health_visits.doctor_id=mental_health_doctors.doctor_id 
	where mental_health_doctors.specialization like 'Psychologist');

--patients diagnosed with depression 
select first_name,last_name 
from mental_health_patients where diagnosis='Depression' 
and patient_id in (select patient_id from mental_health_visits 
 	where visit_type='Consultation');

select patient_id from mental_health_visits 
 	where visit_type='Consultation';

--Correlated subquery--references column from the outer query and subquery is executed by each row processed by the outer query
 --patients with more than one emergency visits
--count no of emergency visits for each patient outer query will return patients with more than one visits
select first_name,last_name 
from mental_health_patients
where (select count(*) 
	from mental_health_visits 
	where mental_health_visits.patient_id=mental_health_patients.patient_id 
	and mental_health_visits.visit_type='Emergency')>1;

select count(*) 
	from mental_health_visits 
	where mental_health_visits.patient_id=mental_health_patients.patient_id 
	and mental_health_visits.visit_type='Emergency';



INSERT INTO mental_health_patients (patient_id, first_name, last_name, age, diagnosis) VALUES
(1, 'Alice', 'Wanjiku', 28, 'Depression'),
(2, 'Brian', 'Odhiambo', 35, 'Anxiety'),
(3, 'Catherine', 'Kamau', 42, 'PTSD'),
(4, 'David', 'Mutua', 30, 'Bipolar Disorder'),
(5, 'Eunice', 'Omondi', 22, 'Depression'),
(6, 'Frank', 'Chege', 50, 'Anxiety'),
(7, 'Grace', 'Wambui', 27, 'Depression'),
(8, 'Henry', 'Kiptoo', 38, 'Schizophrenia'),
(9, 'Irene', 'Njeri', 45, 'PTSD'),
(10, 'James', 'Mwangi', 33, 'Depression');

INSERT INTO mental_health_doctors (doctor_id, first_name, last_name, specialization) VALUES
(1, 'Dr. Sheila', 'Mutiso', 'Psychologist'),
(2, 'Dr. Kevin', 'Mulei', 'Psychiatrist'),
(3, 'Dr. Linda', 'Barasa', 'Therapist'),
(4, 'Dr. Thomas', 'Ouma', 'Psychologist'),
(5, 'Dr. Nancy', 'Kariuki', 'Psychiatrist'),
(6, 'Dr. Peter', 'Otieno', 'Therapist'),
(7, 'Dr. Janet', 'Mutheu', 'Psychologist'),
(8, 'Dr. Dennis', 'Kimani', 'Psychologist'),
(9, 'Dr. Susan', 'Munyao', 'Therapist'),
(10, 'Dr. Robert', 'Ndegwa', 'Psychiatrist');

INSERT INTO mental_health_visits (visit_id, patient_id, doctor_id, visit_date, visit_type) VALUES
(1, 1, 1, '2024-01-10', 'Consultation'),
(2, 1, 4, '2024-03-15', 'Emergency'),
(3, 2, 2, '2024-01-20', 'Consultation'),
(4, 3, 3, '2024-02-05', 'Therapy'),
(5, 4, 4, '2024-01-25', 'Emergency'),
(6, 4, 2, '2024-03-01', 'Emergency'),
(7, 5, 1, '2024-02-28', 'Consultation'),
(8, 5, 1, '2024-04-10', 'Consultation'),
(9, 6, 5, '2024-03-17', 'Consultation'),
(10, 7, 6, '2024-05-01', 'Therapy'),
(11, 8, 7, '2024-04-05', 'Emergency'),
(12, 8, 1, '2024-06-12', 'Consultation'),
(13, 9, 4, '2024-03-12', 'Consultation'),
(14, 10, 2, '2024-04-15', 'Therapy'),
(15, 10, 5, '2024-05-25', 'Emergency');

SELECT department, AVG(salary) AS avg_sal
FROM Employees
WHERE hire_date >= '2020-01-01'
GROUP BY department
HAVING AVG(salary) > 50000
ORDER BY avg_sal DESC
LIMIT 5;

--patients who have visited multiple doctors 
select first_name,last_name
from mental_health_patients 
where (select count(distinct doctor_id)
	from mental_health_visits 
	where mental_health_visits.patient_id=mental_health_patients.patient_id)>1;

--EXECUTION ORDER OF SQL QUERIES
--from/joins tables first if needed,
--where clause-filtering no aggregates
--Group By--aggregates ..
--Having --aggregate functions 
--selcect-- chooses columns to be displayed 
--DISTINCT--Removes duplicates 
--ORDER BY--sorts the data 
--Limit/offset/fetch-- returns only a subset of rows


SELECT department, AVG(salary) AS avg_sal
FROM Employees
WHERE hire_date >= '2020-01-01'
GROUP BY department
HAVING AVG(salary) > 50000
ORDER BY avg_sal DESC
LIMIT 5;

---CTE is a temporary result set in sql that can be reffered to within a select insert update or delete clause 
--mostly for readability and maintainability of queries 
--With keyword makes cte stand out ---cte name and the query 
--syntax for ctes
--start with WITH CTE NAME AS(SELECT COLUMN 1 COLUMN 2 
	--FROM TABLE NAME WHERE CONDITIONS
---RECURSIVE CTES-- FOR HIERARCHIAL DATA
--CTE TO SUM UP THE ORDER QUANTITIES

set search_path to lux_sql;
select * from customers;
with total_order_quantity as (
	select orders.customer_id,sum(orders.quantity) as total_quantity
	from orders 
	group by orders.customer_id)
select customers.first_name,customers.last_name,total_order_quantity.total_quantity
from customers join total_order_quantity on customers.customer_id=total_order_quantity.customer_id
order by total_order_quantity.total_quantity desc;

---cte to rank customers based on total quantity
with ranking_customers as (
 	select orders.customer_id ,sum(orders.quantity) as total_quantity, 
 	row_number()over(order by sum(orders.quantity) desc) as customer_rank
 	from orders 
 	group by orders.customer_id ) 
 select customers.first_name, customers.last_name, ranking_customers.total_quantity, ranking_customers.customer_rank
 from customers
 join ranking_customers on customers.customer_id=ranking_customers.customer_id
 order by ranking_customers.customer_rank;
---cte to filter data based on 
--customers who have made more than 2 orders
with customer_order_count as (
 	select orders.customer_id, count(orders.order_id) as order_count
 	from orders
 	group by orders.customer_id 
 	having count(orders.order_id)>=2)
select customers.first_name, customers.last_name, customer_order_count.order_count
from customers 
join customer_order_count on customers.customer_id=customer_order_count.customer_id;

--stored procedures--improves performance --reduce network traffic-- enhnce db security 
--syntax--
create procedure Procedure_name 
as 
begin 
	(query) 
end



