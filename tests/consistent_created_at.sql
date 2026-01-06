select * from {{ ref('fct_reviews') }} r

left join {{ ref('dim_listings_cleansed') }} l on r.listing_id = l.listing_id

where TO_DATE(r.review_date) < TO_DATE(l.created_at)