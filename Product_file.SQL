SET SQL_Safe_Updates = 0;

create table products(
product_id int,
product_name varchar(50),
category varchar(50),
price decimal (10,2),
stock_quantity int,
created_at datetime);

insert into products values
(1, 'laptop', 'computers', '60000.00', '10', '2026-07-23 10:00:00'),
(2, 'watch', 'accessories', '20000.00', '5', '2026-07-21 05:00:00'),
(3, 'phone', 'electronics', '80000.00', '10', '2026-07-20 07:00:00'),
(4, 'TV', 'electronics', '18000.00', '4', '2025-07-21 05:00:00'),
(5, 'washing machine', 'electronics', '20000.00', '5', '2026-06-21 05:00:00');

create table product_id(
Product_id int primary key,
product_name varchar(30)unique
);

create table products(
Id int primary key,
Name varchar(20) unique,
category varchar(20),
price Decimal(10,2),
city varchar(30),
foreign key (id) references product_id (product_id)
);
desc product_id;

insert into product_id values
(1, "TV"),
(2, "Phone"),
(3, "Fan"),
(4, "AC"),
(5, "Watch");
select * from product_id;

insert into products values
(1, "Shiva", "Electronic", 20000, "Hyd"),
(2, "Neha", "Device", 20000, "Patna"),
(3, "Riddhi", "Accessories", 20000, "Bihar"),
(4, "Krishn", "Electronic", 20000, "Brindavan"),
(5, "Radha", "Device", 20000, "Barsana");

desc products;

select * from products
Where id = 5;

Update products
Set price = case id
When 1 then 15000
When 2 then 30000
When 3 then 50000
When 4 then 90000
When 5 then 95000
End
Where Id IN(1,2,3,4,5);

select * from products;

select Category, sum(price) as
total_price
from products
group by category
order by category desc;

select category,
Max(price) as higest_price,
Min(price) as lowest_price
from products
group by category
order by higest_price, lowest_price;

select P.Category,
p.price,
price*12 as anual_price
from products p
where price*12 >50000
order by annual_price;