Create Database sql_project_p1;

USE sql_project_p1;

----Create Table 

Create Table retail_sales (
				transactions_id	INT PRIMARY KEY,
				sale_date DATE,
				sale_time TIME,
				customer_id	INT ,
				gender VARCHAR(50),
				age	VARCHAR(50),
				category VARCHAR (50),
				quantiy	INT ,
				price_per_unit FLOAT,
				cogs FLOAT,
				total_sale FLOAT
) ;


Select * from retail_sales 

Select count (*) from retail_sales;

Select * from retail_sales
WHERE quantiy IS NULL

Select COUNT (*) from retail_sales
Where transactions_id IS NULL
				OR
 sale_date IS NULL
				OR
 sale_time IS NULL
				OR
	customer_id	IS NULL 
				OR
	gender IS NULL
				Or
 age	IS NULL
				OR
 category IS NULL
				OR
	quantiy IS NULL
				OR
	price_per_unit IS NULL
				OR
	cogs IS NULL
				OR
	total_sale IS NULL ;


--------How many sales we have ?_------
SELECT COUNT(*) total_sales FROM retail_sales

------- How many customer we have ----
----- Distinct will avoid the duplicay of the records

SELECT COUNT (DISTINCT customer_id) as total_sales FROM retail_sales


------How many distinct category we have -----

SELECT DISTINCT category FROM retail_sales ;


------ DATA Analysis & Business key problems and Answers----


---🔹 My Analysis & Findings

---Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'.

---Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 3 in the month of Nov-2022.
-
---Q3. Write a SQL query to calculate the total sales (total_sale) for each category.

--Q4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

--Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000.

--Q6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

--Q7. Write a SQL query to calculate the average sale for each month. Find out the best selling month in each year.

--Q8. Write a SQL query to find the top 5 customers based on the highest total sales.

--Q9. Write a SQL query to find the number of unique customers who purchased items from each category.

--Q10. Write a SQL query to create each shift and number of orders
--(Example: Morning <=12, Afternoon between 12 & 17, Evening >17)------


---Q1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'.


Select * FROM retail_sales

Select transactions_id,	sale_date ,sale_time ,
				customer_id	 ,
				gender ,
				age	,
				category ,
				quantiy	 ,
				price_per_unit ,
				cogs ,
				total_sale 
				FROM retail_sales

Where sale_date = '2022-11-05'

---Q2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 3 in the month of Nov-2022.

Select transactions_id,	sale_date ,sale_time ,
				customer_id	 ,
				gender ,
				age	,
				category ,
				quantiy	 ,
				price_per_unit ,
				cogs ,
				total_sale 
				FROM retail_sales

Where sale_date Between '2022-11-01' and '2022-11-30'
and category = 'Clothing'
and quantiy > 3

---Q3. Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT category,
SUM (total_sale) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC


--- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT 
	AVG (age) AS avg_age
FROM retail_sales
Where category = 'Beauty'

ALTER TABLE retail_sales
ALTER COLUMN age TYPE INT USING age::INT;


--Q5. Write a SQL query to find all transactions where the total_sale is greater than 1000.


Select * 
FROM retail_sales
WHERE total_sale > 1000

--Q6. Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

Select * FROM retail_sales


Select transactions_id from retail_sales
GROUP BY Category 

SELECT category, COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY category;

SELECT category,gender, COUNT (transactions_id) AS total_transactions, AVG(age) As avg_age
from retail_sales
GROUP BY category,gender;

--Q7. Write a SQL query to calculate the average sale for each month. Find out the best selling month in each year.



SELECT 
    EXTRACT(YEAR FROM sale_date) AS year,
    EXTRACT(MONTH FROM sale_date) AS month,
	AVG(total_sale) as avg_monthly_sales
FROM retail_sales
GROUP BY year, month
ORDER BY year, month ASC;

Select * FROM retail_sales



--Q8. Write a SQL query to find the top 5 customers based on the highest total sales.

SELECT 
    customer_id,
    SUM(total_sale) AS highest_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY highest_sales DESC
LIMIT 5;

--Q9. Write a SQL query to find the number of unique customers who purchased items from each category.

Select customer_id 
from retail_sales
Where category = ('Clothing''Beauty''Electronics')


SELECT 
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;

SELECT customer_id
FROM retail_sales
WHERE category IN ('Clothing', 'Beauty', 'Electronics')
GROUP BY customer_id
HAVING COUNT(DISTINCT category) = 3;


--Q10. Write a SQL query to create each shift and number of orders
--(Example: Morning <=12, Afternoon between 12 & 17, Evening >17)------

SELECT 
    CASE 
        WHEN EXTRACT(HOUR FROM sale_time) <= 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) > 12 AND EXTRACT(HOUR FROM sale_time) <= 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS number_of_orders
FROM retail_sales
GROUP BY shift
ORDER BY shift;



