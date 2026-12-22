eate table sales(id int primary key auto_increment,product_name varchar(20),category varchar(20),quantity int,unit_price decimal,sale_date date,salesperson varchar(20));
insert into sales (product_name, category, quantity, unit_price, sale_date, salesperson) values('Laptop','Electronics',2,55000,'2026-01-05','Sathya'),
																							                                                 ('Mouse','Accessories',10,500,'2026-01-06','Sanjay'),
                                                                                               ('Keyboard','Accessories',5,1200,'2026-01-07','Sathvik'),
                                                                                               ('Mobile','Electronics',3,25000,'2026-01-08','Pratheep'),
                                                                                               ('Headphones','Electronics',4,1800,'2026-01-09','Firoz'),
                                                                                               ('Office Chair','Furniture',2,7500,'2026-01-10','Rafi'),
                                                                                               ('Desk','Furniture',1,12000,'2026-01-11','Sathya'),
                                                                                               ('Monitor','Electronics',3,14000,'2026-01-12','Sanjay'),
                                                                                               ('USB Cable','Accessories',15,250,'2026-01-13','Sathvik'),
                                                                                               ('Printer','Electronics',2,9500,'2026-01-14','Pratheep'),
                                                                                               ('Laptop','Electronics',1,62000,'2026-01-15','Firoz'),
                                                                                               ('Mouse','Accessories',8,550,'2026-01-16','Rafi'),
                                                                                               ('Keyboard','Accessories',6,1500,'2026-01-17','Sathya'),
                                                                                               ('Mobile','Electronics',4,22000,'2026-01-18','Sanjay'),
                                                                                               ('Headphones','Electronics',7,2000,'2026-01-19','Sathvik'),
                                                                                               ('Office Chair','Furniture',3,8000,'2026-01-20','Pratheep'),
                                                                                               ('Desk','Furniture',2,11500,'2026-01-21','Firoz'),
                                                                                               ('Monitor','Electronics',2,15500,'2026-01-22','Rafi'),
                                                                                               ('USB Cable','Accessories',20,200,'2026-01-23','Sathya'),
                                                                                               ('Printer','Electronics',1,10500,'2026-01-24','Sanjay'),
                                                                                               ('Laptop','Electronics',3,58000,'2026-02-01','Sathvik'),
                                                                                               ('Mouse','Accessories',12,450,'2026-02-02','Pratheep'),
                                                                                               ('Keyboard','Accessories',4,1300,'2026-02-03','Firoz'),
                                                                                               ('Mobile','Electronics',2,28000,'2026-02-04','Rafi'),
                                                                                               ('Headphones','Electronics',5,2200,'2026-02-05','Sathya'),
                                                                                               ('Office Chair','Furniture',1,8500,'2026-02-06','Sanjay'),
                                                                                               ('Desk','Furniture',3,12500,'2026-02-07','Sathvik'),
                                                                                               ('Monitor','Electronics',4,13500,'2026-02-08','Pratheep'),
                                                                                               ('USB Cable','Accessories',25,180,'2026-02-09','Firoz'),
                                                                                               ('Printer','Electronics',2,9800,'2026-02-10','Rafi'),
                                                                                               ('Laptop','Electronics',2,60000,'2026-02-11','Sathya'),
                                                                                               ('Mouse','Accessories',6,600,'2026-02-12','Sanjay'),
                                                                                               ('Keyboard','Accessories',8,1100,'2026-02-13','Sathvik'),
                                                                                               ('Mobile','Electronics',5,24000,'2026-02-14','Pratheep'),
                                                                                               ('Headphones','Electronics',3,1900,'2026-02-15','Firoz'),
                                                                                               ('Office Chair','Furniture',2,7800,'2026-02-16','Rafi'),
                                                                                               ('Desk','Furniture',1,13000,'2026-02-17','Sathya'),
                                                                                               ('Monitor','Electronics',5,14500,'2026-02-18','Sanjay'),
                                                                                               ('USB Cable','Accessories',18,220,'2026-02-19','Sathvik'),
                                                                                               ('Printer','Electronics',3,9200,'2026-02-20','Pratheep'),
                                                                                               ('Laptop','Electronics',1,65000,'2026-03-01','Firoz'),
                                                                                               ('Mouse','Accessories',9,520,'2026-03-02','Rafi'),
                                                                                               ('Keyboard','Accessories',7,1400,'2026-03-03','Sathya'),
                                                                                               ('Mobile','Electronics',3,26000,'2026-03-04','Sanjay'),
                                                                                               ('Headphones','Electronics',6,2100,'2026-03-05','Sathvik'),
                                                                                               ('Office Chair','Furniture',4,8200,'2026-03-06','Pratheep'),
                                                                                               ('Desk','Furniture',2,11800,'2026-03-07','Firoz'),
                                                                                               ('Monitor','Electronics',1,16000,'2026-03-08','Rafi'),
                                                                                               ('USB Cable','Accessories',30,190,'2026-03-09','Sathya'),
                                                                                               ('Printer','Electronics',2,10000,'2026-03-10','Sanjay');
select sum(quantity*unit_price) as TOTAL_PRICE from sales;
select avg(unit_price) as AVERAGE from sales;
select min(quantity) as MIN from sales;
select max(quantity) as MAX from sales;

select category,sum(quantity * unit_price) as TOTAL_REVENUE from sales group by category;
select salesperson,avg(quantity) as AVG_QUANTITY_SALESPERSON from sales group by salesperson;
select product_name,sum(quantity) as TOTAL_UNITS,sum(quantity * unit_price) as TOTAL_REVENUE from sales group by product_name order by total_revenue desc;

select category,sum(quantity * unit_price) as TOTAL_REVENUE from sales group by category having sum(quantity * unit_price) > (select avg(quantity * unit_price) from sales);

select count(*) as TOTAL_TRANSACTIONS from sales where month(sale_date) = (select month(max(sale_date)) from sales);

select salesperson,sum(quantity * unit_price) as TOTAL_REVENUE from sales group by salesperson order by total_revenue DESC limit 3;
