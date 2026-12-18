-----Projec _Name-----
----SQL Retail Sales Analysis---P1-
CREATE DATABASE sql_project_p2;

--Create TABLE--
DROP TABLE IF  EXISTS retail_sales;
CREATE TABLE  retail_sales
      (

        transactions_id INT PRIMARY KEY,
        sale_date DATE,
	    sale_time TIME,
	    customer_id INT,
	    gender varchar(15),
		age INT,
		category VARCHAR(15),
		quantiy INT,
		price_per_unit  FLOAT,
		cogs FLOAT,
		total_sale  FLOAT
);


SELECT * FROM retail_sales
limit 10;
--count all recoard
SELECT count(*)
from retail_sales;

---Data Cleaning
select * from retail_sales
where transactions_id IS NULL;

select * from retail_sales
where sale_date IS NULL;


select * from retail_sales
where sale_time IS NULL;


select * from retail_sales
where
       transactions_id IS NULL
        OR
	    sale_date IS NULL 
        OR
		sale_time IS NULL
		OR 
		gender IS NULL
		OR
		quantiy IS NULL
		OR
		price_per_unit IS NULL
		OR 
		cogs IS NULL
		OR
		total_sale IS NULL;

----Delete
DELETE FROM retail_sales
where
       transactions_id IS NULL
        OR
	    sale_date IS NULL 
        OR
		sale_time IS NULL
		OR 
		gender IS NULL
		OR
		quantiy IS NULL
		OR
		price_per_unit IS NULL
		OR 
		cogs IS NULL
		OR
		total_sale IS NULL;

--Data Exploration--

-- How many  sales we have 

SELECT COUNT(*) AS Total_sealse
FROM retail_sales;

---How Many Customer We Have---
SELECT COUNT(*) AS Total_Customer
FROM retail_sales;

---How Many Unique Customer We Have---
SELECT COUNT(DISTINCT customer_id)AS Unique_Customer
FROM retail_sales;

---How Many Category We Have---

SELECT COUNT(*)AS Total_Category
FROM retail_sales;

---How Many Unique Category We Have---
 SELECT COUNT(DISTINCT  category )AS unique_Category
 FROM retail_sales;

---Show Name Uniques Catgory---
SELECT DISTINCT category
FROM retail_sales;


---Data Analysis & Business Key Probleam----------


---Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05:

select * from retail_sales
where sale_date='2022-11-05';

---Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:

SELECT * FROM retail_sales
where  category='Clothing'
and  quantiy >=4
and 
TO_CHAR(sale_date,'yyyy-mm') = '2022-11';


--Q.3 Write a SQL query to calculate the total sales (total_sale) for each category:

select category,
       sum(total_sale) As Net_sale,
	   count(category) as Totoal_Order
from retail_sales
group by category;


-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select
   round(avg(age),2)AS Average_Age	  
from retail_sales
where category ='Beauty' ;


-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.


select *
from retail_sales
where total_sale >=1000;


-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select category, 
        gender, 
        count(*) AS Total_trans
from retail_sales
group
by 
category, 
        gender ;


-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year


select  YEAR,
        MONTH,
		 avg_sale
FROM
(
SELECT
     EXTRACT(YEAR FROM sale_date) AS YEAR,
	 EXTRACT(MONTH FROM sale_date)As MONTH,
	 avg(total_sale)AS avg_sale,
	 RANK()OVER(PARTITION BY  EXTRACT(YEAR FROM sale_date)ORDER BY  avg(total_sale) DESC )AS RANK
FROM retail_sales
GROUP BY 1,2
)AS T1

WHERE RANK=1;


-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT customer_id,
       SUM(total_sale)AS Total_sale
FROM retail_sales
group by  1
order by 2 DESC
limit 5;


-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.

select category,
     count(DISTINCT customer_id)as Unique_Customers
FROM retail_sales
group by category ;



-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
WITH hourly_sale
AS 
(
SELECT * ,
CASE
   WHEN EXTRACT(HOUR FROM sale_time)>12 THEN 'MORNING'
   WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12  AND 17 THEN 'AFTERNOON'
   ELSE 'EVENING'
      END AS shift
	FROM  retail_sales
)
SELECT 
      shift,
	  COUNT(*)AS total_orders
       FROM hourly_sale
	   GROUP BY shift


-----End-Of---Project----










