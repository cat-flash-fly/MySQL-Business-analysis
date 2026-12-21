#高净值客户1月订单数和销售额
with premium as(
select customer_id 
from customers 
where date_format(last_order_date,'%Y-%m')='2025-01' 
and acquisition_channel in ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') and customer_segment='premium' )
select od.marketing_channel,count(order_id),sum(subtotal) 
from premium bd join orders od on bd.customer_id =od.customer_id 
where date_format( od.order_date,'%Y-%m')='2025-01' 
and marketing_channel in ('Organic Search','Social Media - Facebook','Affiliate','Email Marketing','Paid Search') 
group by marketing_channel;
