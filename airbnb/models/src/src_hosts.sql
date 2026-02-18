with raw_hosts as (
    select * from airbnb.raw.raw_hosts
)
select 
    created_at,
    id as host_id,
    is_superhost,
    name as host_name,
    updated_at
from
    raw_hosts