-- Question 1: Which 10 localities have the highest average rent?
use makaan_delhi;

select locality,
count(*) as total_listings,
round(avg(rent),2) as avg_rent
from cleaned_listings
group by locality
order by avg_rent desc
limit 10;


-- Question 2: What is the average rent and rent per sqft by BHK (1, 2, 3, 4)?
select
bhk,
count(*) as total_listings,
round(avg(rent),2) as avg_rent,
round(avg(rent_per_sqft),2) as avg_rent_per_sqft
from cleaned_listings
where bhk in (1, 2, 3, 4)
and size_unit = 'BHK'
group by bhk
order by bhk asc;


-- Question 3: Which property type (Apartment vs House vs Floor) gives the best value per sqft?
select 
property_type,
count(*) as Total_listings,
round(avg(rent),2) as avg_rent,
round(avg(area_sqft),0) as avg_area_sqft,
round(avg(rent_per_sqft),2) as avg_rent_per_sqft
from cleaned_listings
where property_type in ('Apartment', 'Independent House', 'Independent Floor')
group by property_type
order by avg_rent_per_sqft asc;




-- Question 4: How much more do Furnished vs. Unfurnished properties cost across BHK sizes (1, 2, 3, 4 BHK)?
select bhk,
round(avg(case when furnishing = 'Furnished' then rent end),2) as avg_furnished_rent,
round(avg(case when furnishing = 'Unfurnished' then rent end),2) as avg_unfurnished_rent,
round(
avg(case when furnishing = 'Furnished' then rent end) - 
avg(case when furnishing = 'Unfurnished' then rent end),
2) as price_premium
from cleaned_listings
where bhk in (1, 2, 3, 4)
and size_unit = 'BHK'
and furnishing in ('Furnished', 'Unfurnished')
group by bhk
order by bhk asc;




-- Question 5: Which localities offer the best budget-friendly options (under ₹15,000/month) with the highest inventory?
select locality,
count(*) as budget_listings,
round(avg(rent),2) as avg_budget_rent,
round(avg(area_sqft),0) as avg_area_sqft
from cleaned_listings
where rent <= 15000
group by locality
order by budget_listings desc
limit 30;


-- Question 6: Which localities have at least 20 listings and the highest average rent per sqft?
select locality,
count(*) as total_listings,
round(avg(rent),2) as avg_rent,
round(avg(rent_per_sqft),2) as avg_rent_sqft
from cleaned_listings
group by locality
having count(*) >= 20
order by avg_rent_sqft desc
limit 15;




-- Question 7: How does the security deposit compare to monthly rent across major property types?
select
property_type,
count(*) as listing_with_deposit,
round(avg(rent),2) as avg_monthly_rent,
round(avg(security_deposit),2) as avg_security_deposit,
round(avg(security_deposit) / avg(rent),2) as deposit_to_rent_months
from cleaned_listings
where property_type in ('Apartment', 'Independent House', 'Independent Floor')
and security_deposit > 0
group by property_type
order by deposit_to_rent_months desc;






-- Question 8: What is the market share (%) of each property type across the entire dataset?
select 
property_type,
count(*) as total_listings,
round(count(*) * 100.0 / sum(count(*)) over() , 2) as market_share_pct
from cleaned_listings
group by property_type
order by total_listings desc;




-- Question 9: How do rent, floor area, and rate per sqft scale across property configurations (1 RK through 4 BHK)?
select bhk, size_unit,
count(*) as total_listings,
round(avg(rent),2) as avg_monthly_rent,
round(avg(area_sqft),0) as avg_area_sqft,
round(avg(rent_per_sqft),2) as avg_rent_per_sqft
from cleaned_listings
where bhk in (1, 2, 3, 4)
and size_unit in ('RK', 'BHK')
group by bhk, size_unit
order by bhk asc, size_unit desc;




-- Question 10: Which localities have the highest concentration of luxury rentals (₹1,00,000+/month), and what are their average specs?
select
locality,
count(*) as luxuary_listings,
round(avg(rent),2) as avg_luxuary_rent,
round(avg(area_sqft),0) as avg_area_sqft,
round(avg(rent_per_sqft),2) as avg_rent_per_sqft
from cleaned_listings
where rent >= 100000
group by locality
order by luxuary_listings desc,  avg_luxuary_rent desc
limit 10;









