{{
    config(
        materialized = 'incremental',
        on_schema_change='fail'
    )
}}

with src_reviews as (
    select * from {{ref('src_reviews')}}
)
select {{ dbt_utils.generate_surrogate_key(['listing_id','review_date','reviewer_name','review_text']) }} as review_id,
* from src_reviews 
where review_text is not null
{% if is_incremental() %}
    {% if var("start_date", False) and var("end_date", False) %}
        {{ log("incrementally loading " ~ this ~ "from" ~ var("start_date") ~ "to" ~ var("end_date"),info=True)}}
        AND review_date >= '{{ var("start_date") }}' 
        AND review_date < '{{ var("end_date") }}'
    {% else %}
        {{ log("incrementally loading " ~ this,info=True)}}
        AND review_date > (select max(review_date) from {{this}})
    {% endif %}
{% endif %}
