
-- E-Commerce Sales Analysis (Oracle SQL)
-- Tables: CUSTOMERS, ORDERS, ORDER_ITEMS, PRODUCTS, RETURNS
-- ORDER_DATE is stored as text in DD-MM-YYYY format.
-- Revenue = quantity * unit_price * (1 - discount_pct)
-- Revenue is GROSS (all order statuses) unless a query says "delivered".

SELECT COUNT(*) AS TOTAL_ORDERS
FROM ORDERS;

SELECT ORDER_ID,CUSTOMER_ID,ORDER_DATE
FROM ORDERS;

SELECT * FROM ORDERS
WHERE ORDER_STATUS='Delivered';

select * from ORDERS
where ORDER_STATUS = 'Delivered'
and SALES_CHANNEL = 'Website';


select * from ORDERS
where ORDER_STATUS = 'Delivered'
or  order_status = 'Returned';

select * from orders
order by order_id desc;

SELECT COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS
FROM CUSTOMERS;

select * from ORDERS
order by to_date(order_date, 'DD-MM-YYYY') desc;

select order_id,order_date,order_status from orders;

select * from ORDERS
where order_status = 'Returned';

select * from ORDERS
where SHIPPING_TYPE = 'Express';

select distinct(SALES_CHANNEL) from orders;

SELECT COLUMN_NAME,DATA_TYPE
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'ORDERS';

-- One-time cleanup only; uncomment and run separately if COLUMN_8 exists.
-- ALTER TABLE ORDERS DROP COLUMN COLUMN_8;
select * from ORDERS
order by to_date(order_date,'DD-MM-YYYY') DESC;

select count(distinct PAYMENT_METHOD) from orders;
select * from orders 
order by to_date(order_date,'DD-MM-YYYY') desc;


SELECT COUNT(DISTINCT CITY)  FROM CUSTOMERS;

SELECT COUNT(DISTINCT SALES_CHANNEL) AS TOTAL_CHANNELS
FROM ORDERS;


SELECT COUNT(DISTINCT PRODUCT_ID) AS TOTAL_PRODUCTS
FROM PRODUCTS;

SELECT DISTINCT SALES_CHANNEL FROM ORDERS;

SELECT DISTINCT PAYMENT_METHOD FROM ORDERS;

select order_status , count(order_id) as  total_order from ORDERS
group by ORDER_STATUS;

select order_status ,count(*) as delivered from ORDERS
where order_status = 'Delivered'
group by order_status;

select o.order_id,
c.customer_name,
c.city
from orders o
inner join customers c
on o.CUSTOMER_ID = c.customer_id;

select o.order_id,c.customer_name,city
from orders o
right join customers c
on o.customer_id = c.customer_id;

select o.order_id,c.customer_name,city
from orders o
full join customers c
on o.customer_id = c.customer_id;

select o.order_id,c.customer_name,oi.product_id,oi.quantity
from orders o
inner join customers c
on o.customer_id = c.customer_id

inner join order_items oi
on o.order_id = oi.order_id;

SELECT
    O.ORDER_ID,
    OI.ORDER_ID,
    OI.PRODUCT_ID,
    OI.QUANTITY
FROM ORDERS O
INNER JOIN ORDER_ITEMS OI
ON O.ORDER_ID = OI.ORDER_ID
FETCH FIRST 10 ROWS ONLY;

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    DATA_LENGTH
FROM USER_TAB_COLUMNS
WHERE TABLE_NAME = 'ORDER_ITEMS'
AND COLUMN_NAME = 'QUANTITY';

SELECT
    ORDER_ITEM_ID,
    PRODUCT_ID,
    QUANTITY
FROM ORDER_ITEMS
WHERE QUANTITY IS NOT NULL
FETCH FIRST 10 ROWS ONLY;

SELECT
    O.ORDER_ID,
    C.CUSTOMER_NAME,
    P.PRODUCT_NAME,
    OI.QUANTITY,
    O.SALES_CHANNEL
FROM ORDERS O
INNER JOIN CUSTOMERS C
    ON O.CUSTOMER_ID = C.CUSTOMER_ID
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
INNER JOIN PRODUCTS P
    ON OI.PRODUCT_ID = P.PRODUCT_ID;

SELECT
    OI.ORDER_ID,
    OI.PRODUCT_ID,
    OI.QUANTITY
FROM ORDER_ITEMS OI
INNER JOIN ORDERS O
ON OI.ORDER_ID = O.ORDER_ID
WHERE OI.QUANTITY IS NOT NULL
FETCH FIRST 10 ROWS ONLY;

select o.sales_channel,sum(oi.quantity) as total_units_sold
 from orders o
 inner join ORDER_ITEMS oi
 on o.order_id = oi.ORDER_ID
group by o.sales_channel;


SELECT C.CUSTOMER_NAME
FROM CUSTOMERS C
LEFT JOIN ORDERS O
    ON C.CUSTOMER_ID = O.CUSTOMER_ID
WHERE O.ORDER_ID IS NULL;

SELECT
    O.SALES_CHANNEL,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS CHANNEL_REVENUE
FROM ORDERS O
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY O.SALES_CHANNEL
HAVING SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) > 100000;

select c.customer_id ,c.customer_name,sum(oi.quantity) as total_units
from customers c
inner join orders o
on c.CUSTOMER_ID = o.customer_id
inner join ORDER_ITEMS oi
on o.ORDER_ID = oi.ORDER_ID
group by c.CUSTOMER_ID,c.customer_name
having sum(quantity)>5
order by total_units desc;



SELECT
    O.ORDER_ID,
    C.CUSTOMER_NAME,
    P.PRODUCT_NAME,
    OI.QUANTITY,
    O.SALES_CHANNEL
FROM ORDERS O
INNER JOIN CUSTOMERS C
    ON O.CUSTOMER_ID = C.CUSTOMER_ID
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
INNER JOIN PRODUCTS P
    ON OI.PRODUCT_ID = P.PRODUCT_ID
WHERE O.SALES_CHANNEL = 'Website';

SELECT
    O.ORDER_ID,
    O.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    C.CITY
FROM ORDERS O
LEFT JOIN CUSTOMERS C
ON O.CUSTOMER_ID = C.CUSTOMER_ID;

select sales_channel,sum(quantity) as total_quantity_sole
from orders o
join order_items oi
on o.ORDER_ID = oi.ORDER_ID
group by sales_channel;

select order_id, sum(quantity) as total_quantity
from ORDER_ITEMS
group by order_id;

select o.order_id, o.customer_id,c.customer_name,o.order_status
from orders o
inner join customers c
on o.CUSTOMER_ID = c.customer_id;

select count(*) as total_customers,
count(o.order_id) as customers_with_orders,
count(*) - count(o.order_id) as customer_without_orders
from orders o
right join customers c
on o.CUSTOMER_ID = c.CUSTOMER_ID;

select count(*) as total_orders,
count(c.customer_Id) as matched_customers,
count(*) - count(c.customer_id) as unmatched_orders
from orders o 
left join customers c
on o.customer_id = c.customer_id;

select o.order_id,c.customer_id,c.customer_name
from orders o
Right join CUSTOMERS c 
on o.customer_id = c.customer_id;

SELECT AVG(UNIT_PRICE) AS AVG_UNIT_PRICE
FROM ORDER_ITEMS;
select avg(quantity) from order_items;

select  count(*) from orders;
select count(*) as total_customer from customers;


select count(distinct sales_channel) as total_channels from orders;
select order_status,count(*) as total_orders from orders
group by ORDER_STATUS
having count(*)>100;

SELECT PRODUCT_ID,sum(QUANTITY) FROM ORDER_ITEMS
GROUP BY PRODUCT_ID
HAVING SUm(QUANTITY)>100;

select SALES_CHANNEL ,count(*) as total_orders from orders
group by SALES_CHANNEL
having count(*)>100;

select  product_id , avg(unit_price) from ORDER_ITEMS
group by PRODUCT_ID
having avg(unit_price)>500;

select PAYMENT_METHOD,count(order_id) as total_orders from ORDERS
group by PAYMENT_METHOD
having count(order_id)>200;

SELECT
    SUM(QUANTITY * UNIT_PRICE * (1 - DISCOUNT_PCT)) AS TOTAL_REVENUE
FROM ORDER_ITEMs;

SELECT
    SUM(oi.QUANTITY * oi.UNIT_PRICE * (1 - oi.DISCOUNT_PCT))
    / COUNT(DISTINCT o.ORDER_ID) AS AVERAGE_ORDER_VALUE
FROM ORDERS o
JOIN ORDER_ITEMs oi
ON o.ORDER_ID = oi.ORDER_ID;

SELECT
    ORDER_STATUS,
    COUNT(*) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY ORDER_STATUS
ORDER BY TOTAL_ORDERS DESC;

SELECT
    PAYMENT_METHOD,
    COUNT(*) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY PAYMENT_METHOD
ORDER BY TOTAL_ORDERS DESC;

SELECT
    p.PRODUCT_ID,
    p.PRODUCT_NAME,
    SUM(
        oi.QUANTITY * oi.UNIT_PRICE *
        (1 - oi.DISCOUNT_PCT)
    ) AS TOTAL_REVENUE
FROM PRODUCTS p
JOIN ORDER_ITEMS oi
    ON p.PRODUCT_ID = oi.PRODUCT_ID
GROUP BY
    p.PRODUCT_ID,
    p.PRODUCT_NAME
ORDER BY TOTAL_REVENUE DESC
FETCH FIRST 10 ROWS ONLY;

SELECT
    c.CITY,
    SUM(
        oi.QUANTITY * oi.UNIT_PRICE *
        (1 - oi.DISCOUNT_PCT)
    ) AS TOTAL_REVENUE
FROM CUSTOMERS c
JOIN ORDERS o
    ON c.CUSTOMER_ID = o.CUSTOMER_ID
JOIN ORDER_ITEMS oi
    ON o.ORDER_ID = oi.ORDER_ID
GROUP BY
    c.CITY
ORDER BY TOTAL_REVENUE DESC;

SELECT
    TO_CHAR(TO_DATE(o.ORDER_DATE, 'DD-MM-YYYY'), 'YYYY-MM') AS SALES_MONTH,
    SUM(
        oi.QUANTITY * oi.UNIT_PRICE * (1 - oi.DISCOUNT_PCT)
    ) AS TOTAL_REVENUE
FROM ORDERS o
JOIN ORDER_ITEMS oi
    ON o.ORDER_ID = oi.ORDER_ID
GROUP BY TO_CHAR(TO_DATE(o.ORDER_DATE, 'DD-MM-YYYY'), 'YYYY-MM')
ORDER BY SALES_MONTH;


select column_name,data_type
from USER_TAB_COLUMNS
WHERE table_name = 'orders'
and column_name = 'order_date';

select order_date from ORDERS
where rownum = 1;

select dump(order_date)
from ORDERS
where rownum=1;

select to_char(
    to_date(o.order_date,'DD-MM-YYYY'),'YYYY-MM'
) AS SALES_MONTH,
SUM(
    oi.QUANTITY*oi.unit_price*(1-oi.discount_pct)) as TOTAL_REVENUE
from orders o
join order_items oi
on o.order_id = oi.ORDER_ID
group by
 To_char(
    To_Date(o.ORDER_DATE,'DD-MM-YYYY'),'YYYY-MM'
 )
 ORDER BY SALES_MONTH;

 select p.product_name,sum(oi.quantity) as total_quantity 
 from products p
 inner join order_items oi
 on p.product_id = oi.PRODUCT_id
 group by p.PRODUCT_NAME,p.PRODUCT_ID
 order by total_quantity DESC
 fetch first 5 rows only;


SELECT
    P.PRODUCT_NAME,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS TOTAL_REVENUE
FROM PRODUCTS P
INNER JOIN ORDER_ITEMS OI
    ON P.PRODUCT_ID = OI.PRODUCT_ID
GROUP BY P.PRODUCT_ID, P.PRODUCT_NAME
ORDER BY TOTAL_REVENUE DESC
FETCH FIRST 5 ROWS ONLY;



select to_char(
    to_date(o.order_date,'DD-MM-YYYY'),
    'YYYY-MM'
) AS ORDER_MONTH,
sum(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) as TOTAL_REVENUE
from orders o
inner join order_items oi
on o.order_id = oi.order_id
group by 
to_char(
    to_date(o.order_date ,'DD-MM-YYYY'),
    'YYYY-MM'
)
ORDER BY TOTAL_REVENUE DESC
FETCH FIRST 1 ROW ONLY;

SELECT ORDER_STATUS , COUNT(ORDER_ID) AS TOTAL_ORDERS
FROM ORDERS 
GROUP BY ORDER_STATUS
ORDER BY TOTAL_ORDERS DESC;


SELECT
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS TOTAL_SPENDING
FROM CUSTOMERS C
INNER JOIN ORDERS O
    ON C.CUSTOMER_ID = O.CUSTOMER_ID
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY
    C.CUSTOMER_ID,
    C.CUSTOMER_NAME
ORDER BY TOTAL_SPENDING DESC
FETCH FIRST 10 ROWS ONLY;

SELECT C.CUSTOMER_ID,
C.CUSTOMER_NAME,
COUNT(DISTINCT O.ORDER_ID) AS TOTAL_ORDERS
FROM CUSTOMERS C
INNER JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.CUSTOMER_ID,C.CUSTOMER_NAME
HAVING COUNT(DISTINCT O.ORDER_ID)>1
ORDER BY TOTAL_ORDERS DESC;

SELECT P.CATEGORY ,SUM(oi.QUANTITY * oi.UNIT_PRICE * (1 - oi.DISCOUNT_PCT)) AS total_revenue FROM PRoDUCTS P
inner join order_items oi
on p.product_id = oi.product_id
group by p.category
order by total_revenue desc;


SELECT
    TO_CHAR(
        TO_DATE(O.ORDER_DATE, 'DD-MM-YYYY'),
        'DD-MM-YYYY'
    ) AS ORDER_DAY,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS DAILY_REVENUE
FROM ORDERS O
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY
    TO_DATE(O.ORDER_DATE, 'DD-MM-YYYY')
ORDER BY
    TO_DATE(O.ORDER_DATE, 'DD-MM-YYYY');

select o.sales_channel, sum(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) as channel_revenue,
round(
    sum(oi.quantity * oi.unit_price * (1 - oi.discount_pct))*100/sum(sum(oi.quantity * oi.unit_price * (1 - oi.discount_pct))) over(),2
) as revenue_percentage
FROM ORDERS O
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY O.SALES_CHANNEL
ORDER BY REVENUE_PERCENTAGE DESC;

SELECT
    O.ORDER_STATUS,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS TOTAL_REVENUE
FROM ORDERS O
INNER JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY O.ORDER_STATUS
ORDER BY TOTAL_REVENUE DESC;

select p.product_name,
round(avg(oi.discount_pct)*100,2) as avg_discount_percent
from products p
inner join order_items oi
on p.product_id = oi.PRODUCT_ID
group by p.product_id ,p.PRODUCT_NAME
order by avg_discount_percent desc;

select to_char(to_date(order_date,'DD-MM-YYYY'),'YYYY-MM') AS ORDER_MONTH,
COUNT(ORDER_ID) AS TOTAL_ORDERS
FROM ORDERS
GROUP BY TO_CHAR(TO_DATE(ORDER_DATE,'DD-MM-YYYY'),'YYYY-MM')
ORDER BY ORDER_MONTH;


SELECT
    ORDER_ID,
    ORDER_STATUS,
CASE
    WHEN ORDER_STATUS = 'Delivered' THEN 'Successful'
    WHEN ORDER_STATUS = 'Returned' THEN 'Returned Order'
    WHEN ORDER_STATUS = 'Cancelled' THEN 'Failed'
    ELSE 'Other'
END AS ORDER_CATEGORY
FROM ORDERS;

select order_item_id,
quantity,
case 
    when quantity = 1 then 'low'
    when quantity between 2 and 3 then 'medium'
    when quantity >= 4 then 'high'
end as quantity_category
from order_items;

select * from ORDER_ITEMS
where quantity>(
    select avg(quantity) from order_items
);


SELECT AVG(QUANTITY) AS AVG_QUANTITY
FROM ORDER_ITEMS;

select column_name ,
data_type
from USER_TAB_COLUMNS
where table_name = 'order_items'
and column_name = 'quantity';
SELECT TABLE_NAME
FROM USER_TABLES
WHERE TABLE_NAME LIKE '%ORDER%';

SELECT *
FROM ORDER_ITEMS
WHERE ROWNUM <= 5;


select * from ORDER_ITEMS
where unit_price>(
    select avg(unit_price) from order_items
);

select * from ORDER_ITEMS
where unit_price<(
    select max(unit_price) from order_items
);

select * from orders
where customer_id in (
    select CUSTOMER_ID from orders
    where order_status = 'Delivered'
);


with avg_quantity as(
    select avg(quantity) as avg_quantity
    from order_items
)
select * from ORDER_ITEMS
where quantity > (
    select avg_quantity
    from avg_quantity
);


select order_item_ID,PRODUCT_ID,QUANTITY,
SUM(quantity) over(
    PARTITION by PRODUCT_id
) as total_product_quantity
from order_items;

select order_item_id ,product_id,quantity,
row_number() over(
    partition by product_id
    order by  quantity desc
) as product_rank from order_items;

select product_id, quantity,
dense_rank() over(
    order by quantity desc
) as product_rank
from order_items;

SELECT
    PRODUCT_ID,
    QUANTITY,
    DENSE_RANK() OVER(
        ORDER BY QUANTITY DESC
    ) AS PRODUCT_RANK
FROM ORDER_ITEMS;
select * from order_items;


SELECT
    SUM(QUANTITY * UNIT_PRICE * (1 - DISCOUNT_PCT)) AS TOTAL_REVENUE
FROM ORDER_ITEMS;

SELECT
    O.ORDER_STATUS,
    SUM(OI.QUANTITY * OI.UNIT_PRICE * (1 - OI.DISCOUNT_PCT)) AS TOTAL_REVENUE
FROM ORDERS O
JOIN ORDER_ITEMS OI
    ON O.ORDER_ID = OI.ORDER_ID
GROUP BY O.ORDER_STATUS
ORDER BY TOTAL_REVENUE DESC;

SELECT
    ORDER_ITEM_ID,
    COUNT(*) AS DUPLICATE_COUNT
FROM ORDER_ITEMS
GROUP BY ORDER_ITEM_ID
HAVING COUNT(*) > 1;

SELECT
    P.PRODUCT_ID,
    SUM(OI.QUANTITY) AS TOTAL_QUANTITY
FROM PRODUCTS P
INNER JOIN ORDER_ITEMS OI
    ON P.PRODUCT_ID = OI.PRODUCT_ID
GROUP BY P.PRODUCT_ID
ORDER BY TOTAL_QUANTITY DESC
FETCH FIRST 5 ROWS ONLY;

