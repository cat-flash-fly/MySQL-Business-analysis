# 销售数量和销售额分析
with sale  as (
select order_id,date_format(order_date,'%Y-%m') as date 
from orders 
where date_format(order_date,'%Y-%m') in ('2025-01','2025-02') and marketing_channel in('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
and order_status='Delivered' )
select date,sum(quantity),sum(item_revenue) from sale s left join order_items od on s.order_id=od.order_id group by date order by date;

# 销量效应与价格效应分析
with month_one as (
select  date_format(order_date,'%Y-%m') as date_first,sum(quantity) as first_qu,sum(item_revenue) as first_ir,sum(item_revenue)/sum(quantity) as first_iq 
from orders od left join order_items oi on od.order_id=oi.order_id 
where date_format(order_date,'%Y-%m') = '2025-01' and od.marketing_channel in('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
and od.order_status='Delivered' group by date_first),
month_two as(
select date_format(order_date,'%Y-%m') as date_second,sum(quantity) as second_qu,sum(item_revenue) as second_ir,sum(item_revenue)/sum(quantity) as second_iq 
from orders od left join order_items oi on od.order_id=oi.order_id 
where date_format(order_date,'%Y-%m') = '2025-02' and od.marketing_channel in('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
and od.order_status='Delivered' group by date_second)
select (second_qu-first_qu)*first_iq as quantity_power,(second_iq-first_iq)*second_qu as salary_power from month_one join month_two;
