{{
    config(
        materialized = 'table',
        catalog_name = 'lakekeeper_catalog', 
        schema="geo"
    )
}}

select * from {{ ref('customers') }}

