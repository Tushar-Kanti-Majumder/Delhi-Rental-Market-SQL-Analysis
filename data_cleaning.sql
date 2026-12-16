SELECT * FROM makaan_delhi.makaan_data_700pages;
select count(*) from makaan_delhi.makaan_data_700pages;
select * from makaan_delhi.makaan_data_700pages;

drop table if exists cleaned_listings;

create table cleaned_listings (
id int auto_increment primary key,
bhk int,
size_unit varchar(20),
property_type varchar(50),
locality varchar(100),
seller_type varchar(50),
rent int,
area_sqft int,
furnishing varchar(30),
security_deposit int,
bathrooms int,
facing_direction varchar(30),
rent_per_sqft decimal(10,2)
);

insert into cleaned_listings (
bhk,
size_unit,
property_type,
locality,
seller_type,
rent,
area_sqft,
furnishing,
security_deposit,
bathrooms,
facing_direction,
rent_per_sqft
)

select
bhk,
size_unit,
property_type,
locality,
seller_type,
rent,
area_sqft,
furnishing,
security_deposit,
bathrooms,
facing_direction,
round(rent / area_sqft, 2) as rent_per_sqft
from (
select
cast(size as unsigned) as bhk,
case
when trim(size_unit) = 'BHKBHK' then 'BHK'
else trim(size_unit)
end as size_unit,
case
when trim(property_type) = 'ApartmentApartment' then 'Apartment'
else trim(property_type)
end as property_type,
trim(location) as locality,
trim(seller_type) as seller_type,
case
when trim(rent_price) like '%Cr' then Round(cast(replace(trim(rent_price), 'cr', '') as decimal(12,2)) * 10000000)
when trim(rent_price) like '%L' then Round(cast(replace(trim(rent_price), 'l', '') as decimal(12,2)) * 100000)
else cast(replace(trim(rent_price), ',', '') as unsigned)
end as rent,
cast(area_sqft as unsigned) as area_sqft,
trim(status) as furnishing,
case
when lower(trim(security_deposit)) = 'no' or trim(security_deposit) = '' then 0
WHEN TRIM(Security_deposit) LIKE '%Cr' THEN ROUND(CAST(REPLACE(TRIM(Security_deposit), 'Cr', '') AS DECIMAL(12,2)) * 10000000)
WHEN TRIM(Security_deposit) LIKE '%L' THEN ROUND(CAST(REPLACE(TRIM(Security_deposit), 'l', '') AS DECIMAL(12,2)) * 100000)
else cast(replace(trim(security_deposit), ',', '') as unsigned)
end as security_deposit,
nullif(Trim(bathroom), '') + 0 as bathrooms,
trim(facing_direction) as facing_direction
from makaan_data_700pages
) as cleaned_subquery
where rent >= 1000
and area_sqft >=100;

select count(*) from makaan_data_700pages;
select * from makaan_data_700pages;

SELECT * 
FROM cleaned_listings 
ORDER BY id DESC 
LIMIT 5;