-- One row per customer, customers without orders included with 0.
select c.customer_id, c.name, c.country,
       count(t.order_id) as order_count,
       cast(coalesce(sum(t.order_total), 0) as decimal(12,2)) as lifetime_value
from {{ ref('customers') }} c
left join {{ ref('order_totals') }} t using (customer_id)
group by all
