{{ 
    config(
        materialized='table', 
        catalog_name='lakekeeper_catalog', 
        schema='analytics') 
}}

select id, name, status, signup_date, ltv
from {{ ref('s3t_customers') }}
where status = 'active'

