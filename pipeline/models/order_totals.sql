{{ config(materialized='ephemeral') }}

-- One row per order with its total.
select o.order_id, o.customer_id, o.order_date,
       cast(sum(i.quantity * i.unit_price) as decimal(12,2)) as order_total
from {{ ref('orders') }} o
join {{ ref('order_items') }} i using (order_id)
group by all
