---data exploration


--Row Check
select count(*) from zepto;

--Sample Data
select * from zepto
limit 10

--Null value check
select * from zepto
where name is null
or
category is null
or
mrp is null
or
discountpercent is null
or
availablequantity is null
or 
discountedsellingprice is null
or 
weightingms is null
or
outofstock is null
or
quantity is null

---different product category
select distinct category
from zepto
order by category;

---products outofstock
select outofstock, count(sku_id)
from zepto
group by outofstock;

---Extra space in string 
select name
from zepto
where name != trim(name)
--Result=Need to fix the extra space in name column

--duplicate values for product name column
select name, count(sku_id) as "number of sku"
from zepto
group by name
having count(sku_id) > 1
order  by count(sku_id) desc

---Product cost is zero or null
select *
from zepto
where (mrp = 0 or mrp is null)
      and 
      (discountedsellingprice = 0 or  discountedsellingprice is null)
--result = need to delet the row from zepto having cost 0


	  

