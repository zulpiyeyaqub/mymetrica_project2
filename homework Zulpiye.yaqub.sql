SELECT customer_id,
       last_name ,
       first_name,
       customer_segment ,
       customer_type AS individual,
       loyalty_tier
FROM sales.dim_customer
ORDER BY last_name, first_name
LIMIT 15;


select product_ID,
       product_name,
       brand_name ,
       unit_price 
from sales.dim_product dp 
where brand_name like '%Apple%'
order by dp.unit_price  desc;

select customer_id,
       first_name,
       last_name,
       loyalty_tier,
       customer_segment 
from sales.dim_customer  
where loyalty_tier  in ('Gold', 'Platinum')
limit 20;


select  store_ID,
        store_name,
        state_province,
        city,
        '24 Hours' as operating_hours 
        from sales.dim_store 
where is_24_hour = true 
order by state_province, city 

SELECT 
    employee_ID,
    full_name,
    hire_date,
    DATE_PART( 'year', AGE(CURRENT_DATE, hire_date)) AS "YearsWithCompany"
from hr.dim_employee de 
WHERE hire_date >= '2020-01-01'
ORDER BY hire_date desc
limit 10;


select product_id,
       product_name,
       brand_name,
       unit_price 
from sales.dim_product 
where unit_price is null or unit_price = 0
order by product_name ;


select customer_id,
       first_name ||' ' || last_name as full_name,
       email_address,
       length(first_name) as First_name_length 
       from sales.dim_customer 
limit 10;


select store_id,
       store_name,
       city,
       state_province 
from sales.dim_store 
where state_province in('CA', 'NY', 'NY')
order by state_province ,store_name ;


select distinct  category_level1 
from sales.dim_product 
order by category_level1 ;


select employee_id,
       upper(full_name),
       left(first_name, 3) as first_name_prefix,
       extract(year from hire_date) as hire_year 
       from hr.dim_employee 
 where first_name like 'John%'
 order by full_name;