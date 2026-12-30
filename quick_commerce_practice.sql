select
o.order_id,
SUM(o.order_value) FILTER(where o.status='Delivered'),
Coalesce(SUM(d.delivery_cost),0) as deliver_cost,
(
ROUND(
      coalesce(SUM(d.delivery_cost),0)/ NULLIF(coalesce(SUM(o.order_value),0)*100.0)
::numeric,2),0
)
 as cost_efficiency
 CASE
 (
ROUND(
      coalesce(SUM(d.delivery_cost),0)/ NULLIF(coalesce(SUM(o.order_value),0)*100.0)
::numeric,2),0
) >=5 then 'High Cost'
 (
ROUND(
      coalesce(SUM(d.delivery_cost),0)/ NULLIF(coalesce(SUM(o.order_value),0)*100.0)
::numeric,2),0
) >= then 'Moderate'
else
'Efficient'
END 
AS 
Cost_status
from qc_orders o
left join qc_delivery
