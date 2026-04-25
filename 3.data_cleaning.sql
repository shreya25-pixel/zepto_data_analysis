---data cleaning

--Removing extra space from string 
select,
trim(name) as name,
from zepto

--Deleting the Row
delete from zepto
where mrp = 0

--Converting the paise into rupees
update zepto
set mrp = mrp/100.0,
      discountedsellingprice = discountedsellingprice/100.0

	  select* from zepto
