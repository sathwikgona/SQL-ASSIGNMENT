create table users(user_id int primary key,email varchar(30) unique);
insert into users values(1,"gosathwik@gmail.com");
insert into users values(2,"sanjau@gmail.com");
-- insert into users values(1,"pratheep@gmail.com");
-- insert into users values(3,"gosathwik@gmail.com");
select * from users;

create table Products(product_id int primary key,price int check(price>10),created_at varchar(30) default "andhra");
insert into products values(11,25,default),(12,30,"telangana");
insert into products(product_id,price) values(13,20);
-- insert into products values(11,40,"kerala");
-- insert into products values(13,5,default);
select * from Products;

create table orders(order_id int primary key,user_id int,foreign key(user_id) references users(user_id),order_total int not null);
insert into orders values(123,1,2),(152,2,3);
-- insert into orders values(111,4,7);
-- insert into orders values(1111,2,null)
select * from orders;

create table Orderitems(order_item_id int primary key,product_id int,foreign key(product_id) references products(product_id),quantity int check(quantity>=1));
insert into Orderitems values(10,11,20);
insert into Orderitems values(20,12,25);
-- insert into Orderitems values(10,13,0);
select * from Orderitems;