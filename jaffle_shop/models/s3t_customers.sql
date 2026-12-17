{{ 
    config(
        materialized='table', 
        catalog_name='lakekeeper_catalog', 
        schema='analytics') 
}}

select * from (
    values
        (1, 'Ada',       'active',  cast('2024-01-15' as date), cast(1200.50 as double)),
        (2, 'Grace',     'active',  cast('2024-02-20' as date), cast(980.00  as double)),
        (3, 'Linus',     'churned', cast('2023-11-05' as date), cast(450.25  as double)),
        (4, 'Katherine', 'active',  cast('2024-03-01' as date), cast(2100.75 as double)),
        (5, 'Alan',      'pending', cast('2024-04-10' as date), cast(0.00    as double))
) as t(id, name, status, signup_date, ltv)

