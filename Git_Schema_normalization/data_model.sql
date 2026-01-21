create database legacy_db;
use legacy_db;

create table legacy_orders (
    order_id int,
    order_date date,
    customer_id int,
    customer_name varchar(100),
    customer_email varchar(100),
    customer_phone varchar(15),
    customer_address varchar(255),
    product_id int,
    product_name varchar(100),
    product_category varchar(50),
    product_price decimal(10,2),
    quantity int,
    total_amount decimal(10,2)
);
desc legacy_orders;
select * from legacy_orders;

-- customers table
create table customers (
  customer_id int primary key,
  customer_name varchar(100),
  customer_email varchar(100),
  customer_phone varchar(15),
  customer_address varchar(150)
);

insert into customers
select distinct
  customer_id,
  customer_name,
  customer_email,
  customer_phone,
  customer_address
from legacy_orders;

select * from customers;

-- products table
create table products (
  product_id int primary key,
  product_name varchar(100),
  product_category varchar(50),
  product_price decimal(10,2)
);

insert into products
select distinct
  product_id,
  product_name,
  product_category,
  product_price
from legacy_orders;

select * from products;

-- orders table
create table orders (
  order_id int primary key,
  order_date date,
  customer_id int,
  foreign key (customer_id) references customers(customer_id)
);

insert into orders
select distinct
  order_id,
  order_date,
  customer_id
from legacy_orders;

select * from orders;

-- order_items table
create table order_items (
  order_item_id int auto_increment primary key,
  order_id int,
  product_id int,
  quantity int,
  foreign key (order_id) references orders(order_id),
  foreign key (product_id) references products(product_id)
);
insert into order_items (order_id, product_id, quantity)
select
  order_id,
  product_id,
  quantity
from legacy_orders;
select * from order_items;

-- show total amount
-- select 
--   o.order_id,
--   c.customer_name,
--   p.product_name,
--   oi.quantity,
--   p.product_price,
--   (oi.quantity * p.product_price) as total_amount
-- from order_items oi
-- join orders o on oi.order_id = o.order_id
-- join customers c on o.customer_id = c.customer_id
-- join products p on oi.product_id = p.product_id;
