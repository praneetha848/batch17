{{ config(
    materialized="incremental",
    incremental_strategy="append",
    post_hook='select d_rank from (
select *, row_number() over( partition by id order by id) as d_rank from {{this}}
) where d_rank > 1'
   ) }}

select * from {{source('datafeed_shared_schema','raw_orders')}}  limit 10
