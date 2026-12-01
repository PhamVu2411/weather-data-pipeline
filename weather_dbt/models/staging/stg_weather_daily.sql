with nguon as (
    select * from {{ source('raw', 'raw_weather_daily') }}
)
select
ngay,nhiet_max,nhiet_min,luong_mua,
round(((nhiet_max+nhiet_min)/2) :: numeric,1) as nhiet_tb,
luong_mua >0 as co_mua,
ingested_at
from nguon