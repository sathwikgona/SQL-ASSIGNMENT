use d30;
create table Products(product_id int not null,name varchar(25) not null,price int not null,category_id int);
insert into Products values(1,"soap",40,152),(2,"chocolate",100,424),(3,"milk",35,121);
select name,price from Products;
select * from Products where price>35;

create table Categories(category_id int,category_name varchar(25) unique);
insert into Categories values(152,"grocery"),(424,"snacks"),(121,"dairy");
select name,category_name from Products,Categories;
select * from Products,Categories;
