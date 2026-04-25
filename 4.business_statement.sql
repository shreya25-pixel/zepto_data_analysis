---Business Statements
--1.find the top 10 best value products based on the discont percentage
--2.what are the products with high mrp but out of stock
--3.calcluate estimated revenue for each category 
--4.find all products where mrp is greater than 500 and discount is less than 10%
--5.Identify the top 5 category offering the highest average discount percentage
--6.Find the price per gram for products above 100g and sort best values
--7.Group the products into category like low medium, bulk
--8.what is the total inventory weight per category 

--1.find the top 10 best value products based on the discont percentage
select * 
from zepto
order by discountpercent desc
limit 10

--what are the products with high mrp but out of stock
select distinct name, mrp
from zepto
where outofstock = true
order by mrp desc

--3.calcluate estimated revenue for each category
select category,
sum(discountedsellingprice * availablequantity) as Revenue
from zepto
group by category
order by Revenue desc

--4.find all products where mrp is greater than 500 and discount is less than 10%
select distinct name, mrp, discountpercent
from zepto
where mrp > 500 and discountpercent < 10
order by mrp desc, discountpercent desc

--5.Identify the top 5 category offering the highest average discount percentage
select category, 
round(avg(discountpercent),2) as average_discountpercent
from zepto
group by category
order by average_discountpercent desc
limit 5

--6.Find the price per gram for products above 100g and sort best values
select distinct name, 
weightingms,  
discountedsellingprice,
round(discountedsellingprice/weightingms,2) as price_per_Gm
from zepto
where weightingms >= 100
order by price_per_Gm desc

--7.Group the products into category like low medium, bulk
select distinct name,
weightingms,
case when weightingms < 1000 then 'low'
     when weightingms < 5000 then 'Medium'
	 else 'Bulk'
end as weight_category	 
from zepto

--8.what is the total inventory weight per category 
select category,
sum(weightingms * availablequantity) as total_weight
from zepto
group by category
order by total_weight desc


