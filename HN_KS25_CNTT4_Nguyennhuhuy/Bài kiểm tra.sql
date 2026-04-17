
-- phan 1
create database shopManager;
use shopManager;

create table categories(
category_id int primary key auto_increment,
category_name varchar(100)

);

create table products(
pruduct_id int primary key auto_increment ,
product_name varchar(100),
price decimal(10,0),
stock int,
 foreign key (category_id) references  categories(category_id)
);
 -- phan 2
 -- 1. them du lieu
insert into `shopmanager`.`categories` (`category_id`, `category_name`) values ('1', 'điện tử');
insert into `shopmanager`.`categories` (`category_id`, `category_name`) values ('2', 'thời trang');

insert into `shopmanager`.`products` (`pruduct_id`, `product_name`, `price`, `stock`, `category_id`) values ('1', 'iphone15', '25000000', '10', '1');
insert into `shopmanager`.`products` (`pruduct_id`, `product_name`, `price`, `stock`, `category_id`) values ('2', 'samsung a23', '20000000', '5', '1');
insert into `shopmanager`.`products` (`pruduct_id`, `product_name`, `price`, `stock`, `category_id`) values ('3', 'Áo sơ mi nam', '500000', '50', '2');
insert into `shopmanager`.`products` (`pruduct_id`, `product_name`, `price`, `stock`, `category_id`) values ('4', 'giày thể thao', '1200000', '20', '2');

-- 2. cap nhat
update products 
set price =  '26,000,000'
where product_name = 'iphone15';

update products
set stock = stock + 10
where category_id = ' điện tử';

-- 3. xóa
delete from products 
where product_id = 4;

delete from products
where price < '1000000';

-- 4. Lệnh select ( truy vấn)
select * from products;

select * from products 
where stock > 15;

select * from products 
where price >= '1000000' and price <= '25000000';

select * from products 
where product_name != 'iphone15' and stock > '0';

select * from products 
where category_id != 1 and price > '500000';













