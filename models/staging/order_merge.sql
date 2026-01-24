{{ config(
materialized="incremental",
unique_key ='id',
incremental_strategy= "merge",
merge_exclude_column=['status']
) }}
select * from {{source('datafeed_shared_schema','raw_orders')}}  limit 15