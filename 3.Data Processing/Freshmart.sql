-- ORIGINAL TABLES:
-- 1. transactions
-- 2. stores
-- 3. stockoout


--Checking all the rows in the table
SELECT COUNT(*)
FROM casestudy.fresh.transactions;

--Checking the number of unique transaction ID
SELECT COUNT (DISTINCT transaction_id)
FROM casestudy.fresh.transactions;

--Checking the number of rows that do not have NULLS 
SELECT COUNT (customer_id) AS None_Null_Count
FROM casestudy.fresh.transactions;  

--Checking if we have nulls on our table
SELECT *
FROM casestudy.fresh.transactions
WHERE (transaction_id,store_id,transaction_date,
day_of_week,customer_id) IS NULL;

--Checking the rows that do not have nulls
SELECT*
FROM casestudy.fresh.transactions
WHERE customer_id IS NOT NULL;

--Counting how many people are using the each payment method
SELECT payment_method, COUNT(*) AS Count
FROM casestudy.fresh.transactions
GROUP BY payment_method;

--Checking the number of unique stores 
SELECT COUNT(DISTINCT store_id)
FROM casestudy.fresh.transactions; 

--Check the start date and the end date
SELECT MIN(transaction_date) AS Start_Date, MAX(transaction_date) AS End_Date
FROM casestudy.fresh.transactions;

--Finding the avarage of the basket size in ZAR
SELECT AVG(basket_value_zar) AS Average_Basket_Value
FROM casestudy.fresh.transactions;

------------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT*
FROM casestudy.fresh.stores;

--Checking the number of unique Store ID
SELECT COUNT (DISTINCT store_id)
FROM casestudy.fresh.stores;

--Checking the number of rows that do not have NULLS 
SELECT COUNT (store_id) AS None_Null_Count
FROM casestudy.fresh.stores;  

--Checking if we have nulls on our table
SELECT *
FROM casestudy.fresh.stores
WHERE (store_name,store_id,province,
store_format) IS NULL;

------------------------------------------------------------------------------------------------------------------------------------------------------------------
SELECT*
FROM casestudy.fresh.stockouts;

--Checking the number of unique Store ID
SELECT COUNT (DISTINCT stockout_id)
FROM casestudy.fresh.stockouts;

--Checking the number of rows that do not have NULLS 
SELECT COUNT (stockout_id) AS None_Null_Count
FROM casestudy.fresh.stockouts;  

-----------------------------------------------------------------------------------------------------------------------------------------------------
--BIG CODE

-- CLEAN TRANSACTION DATA
-- Standardise the transaction data and create new columns

CREATE OR REPLACE TEMP VIEW freshmart_visuals AS

WITH transaction_clean AS (

    SELECT

        CAST(transaction_id AS STRING) AS transaction_id,
        CAST(store_id AS STRING) AS store_id,

        TO_DATE(transaction_date) AS transaction_date,

        TRIM(day_of_week) AS day_of_week,

        COALESCE (NULLIF(
            TRIM(CAST(customer_id AS STRING)), ''), 'Unknown'
        ) AS customer_id,

        UPPER(
            TRIM(CAST(is_loyalty_member AS STRING))
        ) AS is_loyalty_member,

        CAST(num_items AS INT) AS num_items,

        CAST(basket_value_zar AS DECIMAL(12,2))
            AS basket_value_zar,

        INITCAP(TRIM(payment_method)) AS payment_method,

        -- New date columns.
        YEAR(TO_DATE(transaction_date)) AS transaction_year,

DATE_FORMAT(
            TO_DATE(transaction_date), 'MMMM'
        ) AS month_name,

        DATE_FORMAT(
            TO_DATE(transaction_date), 'yyyy-MM'
        ) AS month,

        CONCAT(
            'Q', QUARTER(TO_DATE(transaction_date))
        ) AS quarter,

        -- Divide the year into two periods.
        CASE
            WHEN MONTH(TO_DATE(transaction_date)) <= 6
            THEN 'H1'
            ELSE 'H2'
        END AS half_year,

        -- Identify weekdays and weekends.
        CASE
            WHEN LOWER(TRIM(day_of_week))
                IN ('saturday', 'sunday')
            THEN 'Weekend'
            ELSE 'Weekday'
        END AS day_type,

        -- Calculate average price per item.
        ROUND(
            CAST(basket_value_zar AS DOUBLE) /
            NULLIF(CAST(num_items AS DOUBLE), 0),
            2
        ) AS average_price_per_item,

        -- Classify basket values.
        CASE
            WHEN basket_value_zar < 100
            THEN 'Small Basket'
            WHEN basket_value_zar < 300
            THEN 'Medium Basket'
            ELSE 'Large Basket'
        END AS basket_band,

        -- Classify the number of items purchased.
        CASE
            WHEN num_items <= 5 THEN '1-5 Items'
            WHEN num_items <= 10 THEN '6-10 Items'
            WHEN num_items <= 20 THEN '11-20 Items'
            ELSE '21+ Items'
        END AS item_count_band,

        -- Identify potentially invalid records.
        CASE
            WHEN transaction_id IS NULL
              OR store_id IS NULL
              OR transaction_date IS NULL
              OR num_items IS NULL
              OR num_items <= 0
              OR basket_value_zar IS NULL
              OR basket_value_zar < 0
            THEN 'Check Record'
            ELSE 'Valid Basic Checks'
        END AS data_quality_status

    FROM casestudy.fresh.transactions
),


--CLEAN STORE DATA
-- Explanation:
-- Prepare store information so it can be joined to transactions.
-- Each store should have one record per store_id.

store_clean AS (

    SELECT

        CAST(store_id AS STRING) AS store_id,

        TRIM(store_name) AS store_name,

        TRIM(province) AS province,

        TRIM(store_format) AS store_format,

    CAST(opened_year AS INT) AS opened_year,

     UPPER(
            TRIM(CAST(has_nearby_competitor AS STRING))
        ) AS has_nearby_competitor,

        TO_DATE(competitor_open_date)
            AS competitor_open_date

FROM casestudy.fresh.stores
),


CLEAN AND SUMMARISE STOCKOUT DATA
-- Explanation:
-- Multiple stockout records can occur in the same store on
-- the same date. We group them first to prevent transactions
-- from being duplicated during the final join.

stockout_by_store_day AS (

    SELECT

        CAST(store_id AS STRING) AS store_id,

        TO_DATE(`date`) AS stockout_date

        FROM casestudy.fresh.stockouts
            WHERE store_id IS NOT NULL
      AND `date` IS NOT NULL

    GROUP BY
        CAST(store_id AS STRING),
        TO_DATE(`date`)
),


-- JOIN THE THREE DATA SOURCES
-- Explanation:
-- Combine transaction information with store information
-- and the stockout summary.
--
-- LEFT JOIN keeps transactions even when no matching store
-- or stockout record is found.

joined_data AS (

    SELECT

        -- Transaction information.
        t.transaction_id,
        t.transaction_date,
        t.transaction_year,
         t.month_name,
        t.month,
        t.quarter,
        t.half_year,

        -- Customer information.
        t.customer_id,
        t.is_loyalty_member,

        -- Shopping information.
        t.num_items,
        t.basket_value_zar,
        t.average_price_per_item,
        t.basket_band,
        t.item_count_band,
        t.day_of_week,
        t.day_type,
        t.payment_method,
        

-- Store information.
        t.store_id,
        s.store_name,
        s.province,
        s.store_format,
        
        s.opened_year,
        

        -- Competition information.
        s.has_nearby_competitor,
        

        -- Stockout information.
        CASE
            WHEN so.store_id IS NOT NULL
            THEN 'Stockout Day'
            ELSE 'No Recorded Stockout'
        END AS stockout_status,


 -- Compare the transaction date with the competitor date.
        CASE
            WHEN s.competitor_open_date IS NULL
            THEN 'No Opening Date Recorded'

            WHEN t.transaction_date < s.competitor_open_date
            THEN 'Before Competitor Opened'

            ELSE 'On or After Competitor Opened'
        END AS competitor_period

    FROM transaction_clean t

    LEFT JOIN store_clean s
        ON t.store_id = s.store_id

    LEFT JOIN stockout_by_store_day so
        ON t.store_id = so.store_id
       AND t.transaction_date = so.stockout_date
)

SELECT *

FROM joined_data;


--DISPLAY THE FINAL TABLE
-- Run this after the view has been created.

SELECT *

FROM freshmart_visuals

ORDER BY transaction_date, transaction_id;

