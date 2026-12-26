# 订单数VS每笔订单下单量
with monthly as
(select date_format(order_date,'%Y-%m') as month ,count(distinct o.order_id) as order_cnt,sum(oi.quantity) as total_qty,sum(oi.quantity) / count(distinct o.order_id) as qty_per_order 
from orders o left join order_items oi on o.order_id=oi.order_id 
where date_format(order_date,'%Y-%m') in ('2025-01','2025-02') 
and marketing_channel in('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
and order_status='Delivered' group by month) select * from monthly;

# 订单数与渠道分析
with channel_monthly as (
select o.marketing_channel,date_format(o.order_date,'%y-%m') as month,count(distinct o.order_id) as order_cnt,sum(oi.item_revenue) as sales,sum(oi.item_revenue) / count(distinct o.order_id) as aov
from orders o join order_items oi on o.order_id = oi.order_id
where o.order_status = 'delivered'
and date_format(o.order_date,'%y-%m') in ('2025-01','2025-02')
and o.marketing_channel in ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
group by o.marketing_channel, month)select * from channel_monthly order by marketing_channel, month;

# 老用户流失数
select date_format(last_order_date,'%Y-%m') as month ,customer_segment,count(distinct customer_id) as last_count 
from customers where date_format(last_order_date,'%Y-%m')='2025-01' 
and acquisition_channel in ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
group by month,customer_segment;

# 1月新用户订单数与新用户数
WITH first_login AS (
    SELECT DISTINCT customer_id
    FROM customers
    WHERE 
        customer_signup_date >= '2025-01-01' 
        AND customer_signup_date < '2025-02-01'
        AND acquisition_channel IN (
            'Organic Search',
            'Social Media - Facebook',
            'Affiliate',
            'Email Marketing',
            'Paid Search')
),
month_orders AS (
    SELECT 
        order_id, 
        customer_id
    FROM orders
    WHERE 
        order_date >= '2025-01-01' 
        AND order_date < '2025-02-01'
        AND order_status = 'Delivered'
        AND marketing_channel IN ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search')
)
SELECT 
    COUNT(DISTINCT mo.order_id) AS 新用户当月订单数,
    COUNT(DISTINCT mo.customer_id) AS 当月下单新用户数,
    (SELECT COUNT(*) FROM first_login) AS 当月新用户总数
FROM month_orders mo
INNER JOIN first_login fl 
    ON mo.customer_id = fl.customer_id;

# 2月新用户订单数与新用户数
WITH first_login AS (
    SELECT DISTINCT customer_id
    FROM customers
    WHERE 
        customer_signup_date >= '2025-02-01' 
        AND customer_signup_date < '2025-03-01'
        AND acquisition_channel IN (
            'Organic Search',
            'Social Media - Facebook',
            'Affiliate',
            'Email Marketing',
            'Paid Search')
),
month_orders AS (
    SELECT 
        order_id, 
        customer_id
    FROM orders
    WHERE 
        order_date >= '2025-02-01' 
        AND order_date < '2025-03-01'
        AND order_status = 'Delivered'
        AND marketing_channel IN ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search')
)
SELECT 
    COUNT(DISTINCT mo.order_id) AS 新用户当月订单数,
    COUNT(DISTINCT mo.customer_id) AS 当月下单新用户数,
    (SELECT COUNT(*) FROM first_login) AS 当月新用户总数
FROM month_orders mo
INNER JOIN first_login fl 
    ON mo.customer_id = fl.customer_id;
