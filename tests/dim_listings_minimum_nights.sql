select * from {{ ref('dim_listings_cleansed') }}

where 1=1

and minimum_nights < 1

limit 10