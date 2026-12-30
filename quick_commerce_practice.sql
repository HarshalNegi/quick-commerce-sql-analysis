
--------Phase 0: Data Audit-------------

select count( DISTINCT order_id)
from quick_commerce_orders;

-- Check NULL counts and MIN/MAX outliers
SELECT
    COUNT(*) FILTER (WHERE company IS NULL) AS null_company,
    COUNT(*) FILTER (WHERE order_value IS NULL) AS null_order_value,
    COUNT(*) FILTER (WHERE delivery_time_min IS NULL) AS null_delivery_time,
    COUNT(*) FILTER (WHERE customer_rating IS NULL) AS null_customer_rating,

    MIN(order_value) AS min_order_value,
    MAX(order_value) AS max_order_value,
    MIN(delivery_time_min) AS min_delivery_time,
    MAX(delivery_time_min) AS max_delivery_time,
    MIN(distance_km) AS min_distance_km,
    MAX(distance_km) AS max_distance_km,
    MIN(customer_rating) AS min_customer_rating,
    MAX(customer_rating) AS max_customer_rating
FROM quick_commerce_orders;



--------Phase 1: Platform with Highest Revenue-------------
select company,
SUM(order_value) as highest_total_revenue,
ROUND(SUM(order_value)*100.0/
( 
select SUM(order_value) from quick_commerce_orders),2)
 as percentage_share
from quick_commerce_orders
group by company
order by highest_total_revenue
desc;

--------Phase 2: Platform with Highest Average Order Value-------------

select 
company,
ROUND(AVG(order_value),2) as AOV,
ROUND(AVG(order_value)*100.0/
(
select AVG(order_value)
from quick_commerce_orders
),2) 
as aov_index
from quick_commerce_orders
group by company
order by AOV
desc
;

--------Phase 3: Customer Rating Variance-------------
select 
count(customer_rating) as total_rated,
ROUND(AVG(customer_rating),2) platform_avg_rating,
ROUND(STDDEV_POP(Customer_rating),2) as standard_deviation,
PERCENTILE_CONT(0.5) within group (order by customer_rating) As median_rating
from quick_commerce_orders
group by company
order by platform_avg_rating desc
nulls last
;

--------Phase 4: Does Delivery Time affect Delivery Partner Ratings-------------


--a)

select
CORR(delivery_time_min,delivery_partner_rating)
as time_rating_corr
from quick_commerce_orders
;

--b)

select 
case
when delivery_time_min <10 then '1'
when delivery_time_min <20 then '2'
when delivery_time_min<30 then '3'
else
'4'
end as delivery_bucket,
count(*) as order_count,
round(avg(delivery_partner_rating),2) as avg_partner_rating
from quick_commerce_orders
group by delivery_bucket
order by delivery_bucket
;


--------Phase 5: Popular product category across swiggy instamart-------------
--a) only across mumbai
select
product_category,
COUNT(order_id) as order_count,
round(SUM(order_value),2) as total_revenue,
ROW_NUMBER() OVER (
order by COUNT(order_id) desc
) as rnk
from quick_commerce_orders
where city = 'Mumbai' 
AND customer_age  BETWEEN 30 AND 40
AND company= 'Swiggy Instamart'
GROUP by product_category
order by rnk
;

--b) city wise partition
SELECT
    city,
    product_category,
    COUNT(order_id) AS order_count,
    DENSE_RANK() OVER (
        PARTITION BY city
        ORDER BY COUNT(order_id) DESC
    ) AS city_rnk
FROM quick_commerce_orders
GROUP BY city, product_category;


--------Phase 6: Dsicount Effectiveness-------------

select 
discount_applied,
COUNT(Order_id) as Total_orders,
ROUND(COUNT(Order_id)*100.0/NULLIF((select COUNT(Order_id) from quick_commerce_orders),0),2) 
                 as  percent_share,
ROUND(AVG(order_value),2) as Average_Order_value,
ROUND(AVG(items_count),2) as Average_items_count,
ROUND(AVG(customer_rating),2) as Average_customer_rating
from quick_commerce_orders
group by discount_applied
ORDER BY Total_orders DESC 
;


--------Phase 7: City-Level Demand & Unit Economics -------------
Select
city,
COUNT(Order_id) as Total_Orders,
SUM(order_Value) as Total_Revenue,
ROUND(SUM(order_Value)*100.0/NULLIF((Select SUM(order_value) from quick_commerce_orders),0),2) 
                                  As Market_share,
ROUND(AVG(order_value),2) as Average_order_value,
ROUND(AVG(delivery_time_min),2) as Average_delivery_time,
ROUND(AVG(distance_km),2) as Average_delivery_distance,
DENSE_RANK() OVER (ORDER BY SUM(order_value) DESC) AS revenue_rank
from quick_commerce_orders
Group by city
Order by revenue_rank
ASC;


--------Phase 8: Payment Method Behavior & Basket Size -------------
select
payment_method,
COUNT(order_id) as Total_orders,
ROUND(COUNT(order_id)*100.0/NULLIF((select Count(order_id) from quick_commerce_orders),0),2)
                              as total_order_share,
SUM(order_value) as Total_revenue,
ROUND(AVG(order_value),2) as Average_order_value,
ROUND(AVG(items_count),2) as Average_items_count,
DENSE_RANK() OVER( ORDER BY COUNT(order_id)  DESC ) as order_Volume_rank
from quick_commerce_orders
group by payment_method
order by order_Volume_rank
ASC;



















