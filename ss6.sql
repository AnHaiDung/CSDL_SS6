create database ss6;

use ss6;

create table customers (
	customer_id int primary key,
    full_name varchar(255),
    city varchar(255)
);

create table orders (
	order_id int primary key,
    customer_id int not null,
    order_date date,
    status enum('pending', 'completed', 'cancelled'),
    foreign key (customer_id) references customers(customer_id),
    total_amount decimal(10,2)
);

create table products (
    product_id int primary key,
    product_name varchar(255),
    price decimal(10,2)
);

create table order_items (
    order_id int,
    product_id int,
    quantity int,
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into customers (customer_id, full_name, city) values
(1, 'Nguyễn Văn Anh', 'Hà Nội'),
(2, 'Trần Thị Bình', 'TP. Hồ Chí Minh'),
(3, 'Lê Văn Cường', 'Đà Nẵng'),
(4, 'Phạm Minh Đức', 'Hải Phòng'),
(5, 'Hoàng Thị Lan', 'Cần Thơ'),
(6, 'Đặng Văn Nam', 'Nha Trang');

-- Chèn dữ liệu sản phẩm
insert into products (product_id, product_name, price) values
(101, 'laptop dell', 3000000.00),
(102, 'iphone 15', 2000000.00),
(103, 'tai nghe bluetooth', 1000000.00),
(104, 'chuột không dây', 1000000.00),
(105, 'bàn phím cơ', 1000000.00),
(106, 'màn hình 24 inch', 2500000.00);

insert into orders (order_id, customer_id, order_date, status, total_amount) values
(1001, 1, '2026-01-10', 'completed', 5000000.00),
(1002, 2, '2026-01-12', 'pending', 2000000.00),
(1003, 3, '2026-01-15', 'completed', 3000000.00),
(1004, 1, '2026-01-18', 'completed', 5000000.00),
(1005, 4, '2026-01-20', 'cancelled', 2500000.00),
(1006, 5, '2026-01-22', 'pending', 5000000.00),
(1007, 1, '2026-01-25', 'completed', 5000000.00); 

insert into order_items (order_id, product_id, quantity) values
(1001, 101, 1), 
(1001, 103, 2),  
(1002, 102, 1),                   
(1003, 105, 3),                  
(1004, 101, 1), 
(1004, 103, 2),   
(1005, 106, 1),                   
(1006, 102, 1), 
(1006, 101, 1),   
(1007, 101, 1), 
(1007, 103, 2);

select o.order_id ,o.order_date , o.status , c.full_name 
from orders o
join customers c on o.customer_id = c.customer_id;

select c.customer_id , c.full_name , c.city , count(o.order_id) 
from orders o
right join customers c on o.customer_id = c.customer_id
group by c.customer_id;

select c.customer_id , c.full_name , c.city , count(o.order_id) 
from orders o
right join customers c on o.customer_id = c.customer_id
group by c.customer_id
having count(o.order_id) >= 1;

-- Bai 2
select c.customer_id , c.full_name , c.city , sum(o.total_amount) 
from orders o
right join customers c on o.customer_id = c.customer_id
group by c.customer_id;

select c.customer_id , c.full_name , c.city , max(o.total_amount )
from orders o
right join customers c on o.customer_id = c.customer_id
group by c.customer_id;

select c.customer_id , c.full_name , c.city , sum(o.total_amount) as total
from orders o
right join customers c on o.customer_id = c.customer_id
group by c.customer_id
order by total desc ;

-- Bai 3
select o.order_date , SUM(o.total_amount) 
from orders o
group by o.order_date;

select o.order_date ,count(o.order_id) 
from orders o
group by o.order_date;

select o.order_date , sum(o.total_amount) 
from orders o
group by o.order_date
having sum(o.total_amount) > 10000000;

-- Bai 4
select p.product_id, p.product_name, sum(oi.quantity)
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id;


select p.product_id, p.product_name, p.price, sum(oi.quantity), sum(oi.quantity * p.price)
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id;

select p.product_id, p.product_name, p.price, sum(oi.quantity), sum(oi.quantity * p.price) 
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id
having sum(oi.quantity * p.price) > 5000000;


-- Bai 5
select c.customer_id , c.full_name , c.city , count(o.order_id), sum(o.total_amount), avg(o.total_amount)
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name, c.city
having count(o.order_id) >= 3 and sum(o.total_amount) > 10000000
order by sum(o.total_amount) desc;

-- Bai 6
select p.product_name, sum(oi.quantity), sum(oi.quantity * p.price), avg(p.price) 
from products p
left join order_items oi on p.product_id = oi.product_id
group by p.product_id, p.product_name
having sum(oi.quantity) >= 3
order by sum(oi.quantity * p.price) desc limit 5;
