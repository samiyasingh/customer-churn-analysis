CREATE DATABASE customer_churn;
USE customer_churn;

CREATE TABLE online_retail_analysis (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10,2),
    CustomerID INT,
    Country VARCHAR(100),
    Revenue DECIMAL(12,2)
);
-- Verify rows and customers 

USE customer_churn;
SELECT COUNT(*) AS total_rows
FROM online_retail_analysis;


SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

TRUNCATE TABLE online_retail_analysis;

SHOW SESSION VARIABLES LIKE 'local_infile';

USE customer_churn;

TRUNCATE TABLE online_retail_analysis;



ALTER TABLE online_retail_analysis
MODIFY UnitPrice DECIMAL(12,4),
MODIFY Revenue DECIMAL(14,4);

LOAD DATA LOCAL INFILE
'C:/Users/SAMIYA/Desktop/customer-churn-analysis/data/online_retail_analysis.csv'
INTO TABLE online_retail_analysis
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    @InvoiceDate,
    UnitPrice,
    @CustomerID,
    Country,
    Revenue
)
SET
    InvoiceDate = STR_TO_DATE(@InvoiceDate, '%Y-%m-%d %H:%i:%s'),
    CustomerID = CAST(@CustomerID AS UNSIGNED);
    
    SELECT
    InvoiceNo,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    Revenue
FROM online_retail_analysis
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerID) AS total_customers,
    COUNT(*) - COUNT(CustomerID) AS missing_customer_ids
FROM online_retail_analysis;


USE customer_churn;
-- Customer and row count
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerID) AS total_customers,
    COUNT(*) - COUNT(CustomerID) AS missing_customer_ids
FROM online_retail_analysis;

-- Inspect the first 10 records

SELECT
    InvoiceNo,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    Revenue
FROM online_retail_analysis
LIMIT 10;

SELECT
   Tables ROUND(SUM(Revenue), 2) AS total_revenue
FROM online_retail_analysis;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerID) AS total_customers,
    COUNT(*) - COUNT(CustomerID) AS missing_customer_ids
FROM online_retail_analysis;

SELECT
    InvoiceNo,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    Revenue
FROM online_retail_analysis
LIMIT 10;

select count(*)as totalrows
from online_retail_analysis;

-- unique customers are present in the cleaned dataset

select count( distinct CustomerID )as totalrows
from online_retail_analysis;

-- a query to check how many rows have a NULL

SELECT COUNT(*) AS totalrows
FROM online_retail_analysis
WHERE CustomerID IS NULL;

-- distinct invoice numbers are present in the dataset

select count( distinct InvoiceNo )as invoice
from online_retail_analysis;

-- average revenue generated per invoice

select sum( revenue)  / count( distinct InvoiceNo )as average_order_value 
from online_retail_analysis;

-- 10 customers generated the highest total revenue

select CustomerID , sum(Revenue)as totalrevenue
from online_retail_analysis
group by CustomerID
order by totalrevenue desc
limit 10;

-- customers have made only ONE purchase

SELECT COUNT(*) AS one_time_customers
FROM (
    SELECT CustomerID
    FROM online_retail_analysis
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT InvoiceNo) = 1
) AS customer_orders;

-- customers have made more than one purchase

select COUNT(*) as purchase_times
from (select CustomerID
    from online_retail_analysis
  group by CustomerID
  having COUNT(DISTINCT InvoiceNo) > 1)AS customer_orders;

-- average total revenue per customer

select sum(Revenue)/COUNT(DISTINCT CustomerID) as aov
from online_retail_analysis;

-- 10 countries generated the highest total revenue

select sum(revenue) as total ,Country
from online_retail_analysis
group by Country 
order by total desc
limit 10;

-- customers have not purchased in the last 150 days

SELECT COUNT(*) AS inactive_customers
FROM (
    SELECT
        CustomerID,
        TIMESTAMPDIFF(
            DAY,
            MAX(InvoiceDate),
            '2011-12-09 12:50:00'
        ) AS Recency
    FROM online_retail_analysis
    GROUP BY CustomerID
    HAVING Recency > 150
) AS customer_recency;

-- percentage of customers are inactive

with recent as (
    SELECT
        CustomerID,
        TIMESTAMPDIFF(
            DAY,
            MAX(InvoiceDate),
            '2011-12-09 12:50:00'
        ) AS Recency
    FROM online_retail_analysis
    GROUP BY CustomerID
    
) ,

customer_counts as (
select 
 count(*) as total,         SUM(Recency > 150) AS inactive_users

 from recent
)
 
select  inactive_users, (inactive_users/total *100)   AS percentage_inactive_customers
FROM customer_counts;

-- average number of days since customers last purchased

with recent as (
    SELECT
        CustomerID,
        TIMESTAMPDIFF(
            DAY,
            MAX(InvoiceDate),
            '2011-12-09 12:50:00'
        ) AS Recency
    FROM online_retail_analysis
    GROUP BY CustomerID
    
) 

select avg(recency)
from recent;

select CustomerID ,COUNT(DISTINCT InvoiceNo) as frequency
from online_retail_analysis

group by CustomerID
order by frequency ;

-- customers made exactly one purchase, two purchases, three purchases, and so on

with customer_frequency as( select CustomerID  ,COUNT(DISTINCT InvoiceNo) as frequency
from online_retail_analysis

group by CustomerID 
order by frequency )

select frequency , count(*) as numberof
from customer_frequency 
group by frequency 
order by frequency;

-- customers belong to the high-value segment based on their total revenue

select CustomerID , sum(Revenue) as total_revenue
from online_retail_analysis
group by CustomerID
having total_revenue > 3640.84
order by total_revenue desc

