drop table if exists zepto;

create table zepto(
sku_id serial primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent Numeric(5,2),
availableQuantity integer,
discountedsellingprice numeric(8,2),
weightIngms integer,
OutofStock boolean,
quantity integer
);