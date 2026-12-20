# 渠道与销售额的交叉分析
with monthly as(
select date_format(order_date,'%Y-%m') as month,marketing_channel,sum(subtotal) as sales 
from orders 
where date_format(order_date,'%Y-%m') in ('2025-01','2025-02') and order_status = 'Delivered' 
group by date_format(order_date,'%Y-%m'),marketing_channel ),
pivot as
(select marketing_channel,sum(case when month = '2025-01' then sales else 0 end) as jan_sales,sum(case when month = '2025-02' then sales else 0 end) as feb_sales 
from monthly group by marketing_channel) 
select marketing_channel,jan_sales,feb_sales,feb_sales-jan_sales as diff from pivot order by diff asc;
