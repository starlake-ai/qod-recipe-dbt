-- Revenue per day.
select order_date, cast(sum(order_total) as decimal(12,2)) as revenue
from {{ ref('order_totals') }}
group by all
