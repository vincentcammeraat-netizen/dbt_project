with src_hosts as

(select * from {{ source('airbnb', 'hosts') }})

select 

Id as Host_ID
,Name as Host_name
,IS_SUPERHOST
,created_at
,updated_at

from src_hosts