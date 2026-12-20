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
