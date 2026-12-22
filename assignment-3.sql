
create table sales (id int primary key auto_increment, product_name varchar(50), category varchar(30), quantity int, unit_price decimal(10,2), sale_date date, salesperson varchar(30));

insert into sales (product_name, category, quantity, unit_price, sale_date, salesperson) values('laptop','electronics',2,55000,'2026-01-05','sathya'),
                                                                                                ('mouse','accessories',10,500,'2026-01-06','sanjay'),
                                                                                                ('keyboard','accessories',5,1200,'2026-01-07','sathvik'),
                                                                                                ('mobile','electronics',3,25000,'2026-01-08','pratheep'),
                                                                                                ('headphones','electronics',4,1800,'2026-01-09','firoz'),
                                                                                                ('office chair','furniture',2,7500,'2026-01-10','rafi'),
                                                                                                ('desk','furniture',1,12000,'2026-01-11','sathya'),
                                                                                                ('monitor','electronics',3,14000,'2026-01-12','sanjay'),
                                                                                                ('usb cable','accessories',15,250,'2026-01-13','sathvik'),
                                                                                                ('printer','electronics',2,9500,'2026-01-14','pratheep'),
                                                                                                ('laptop','electronics',1,62000,'2026-01-15','firoz'),
                                                                                                ('mouse','accessories',8,550,'2026-01-16','rafi'),
                                                                                                ('keyboard','accessories',6,1500,'2026-01-17','sathya'),
                                                                                                ('mobile','electronics',4,22000,'2026-01-18','sanjay'),
                                                                                                ('headphones','electronics',7,2000,'2026-01-19','sathvik'),
                                                                                                ('office chair','furniture',3,8000,'2026-01-20','pratheep'),
                                                                                                ('desk','furniture',2,11500,'2026-01-21','firoz'),
                                                                                                ('monitor','electronics',2,15500,'2026-01-22','rafi'),
                                                                                                ('usb cable','accessories',20,200,'2026-01-23','sathya'),
                                                                                                ('printer','electronics',1,10500,'2026-01-24','sanjay'),
                                                                                                ('laptop','electronics',3,58000,'2026-02-01','sathvik'),
                                                                                                ('mouse','accessories',12,450,'2026-02-02','pratheep'),
                                                                                                ('keyboard','accessories',4,1300,'2026-02-03','firoz'),
                                                                                                ('mobile','electronics',2,28000,'2026-02-04','rafi'),
                                                                                                ('headphones','electronics',5,2200,'2026-02-05','sathya'),
                                                                                                ('office chair','furniture',1,8500,'2026-02-06','sanjay'),
                                                                                                ('desk','furniture',3,12500,'2026-02-07','sathvik'),
                                                                                                ('monitor','electronics',4,13500,'2026-02-08','pratheep'),
                                                                                                ('usb cable','accessories',25,180,'2026-02-09','firoz'),
                                                                                                ('printer','electronics',2,9800,'2026-02-10','rafi'),
                                                                                                ('laptop','electronics',2,60000,'2026-02-11','sathya'),
                                                                                                ('mouse','accessories',6,600,'2026-02-12','sanjay'),
                                                                                                ('keyboard','accessories',8,1100,'2026-02-13','sathvik'),
                                                                                                ('mobile','electronics',5,24000,'2026-02-14','pratheep'),
                                                                                                ('headphones','electronics',3,1900,'2026-02-15','firoz'),
                                                                                                ('office chair','furniture',2,7800,'2026-02-16','rafi'),
                                                                                                ('desk','furniture',1,13000,'2026-02-17','sathya'),
                                                                                                ('monitor','electronics',5,14500,'2026-02-18','sanjay'),
                                                                                                ('usb cable','accessories',18,220,'2026-02-19','sathvik'),
                                                                                                ('printer','electronics',3,9200,'2026-02-20','pratheep'),
                                                                                                ('laptop','electronics',1,65000,'2026-03-01','firoz'),
                                                                                                ('mouse','accessories',9,520,'2026-03-02','rafi'),
                                                                                                ('keyboard','accessories',7,1400,'2026-03-03','sathya'),
                                                                                                ('mobile','electronics',3,26000,'2026-03-04','sanjay'),
                                                                                                ('headphones','electronics',6,2100,'2026-03-05','sathvik'),
                                                                                                ('office chair','furniture',4,8200,'2026-03-06','pratheep'),
                                                                                                ('desk','furniture',2,11800,'2026-03-07','firoz'),
                                                                                                ('monitor','electronics',1,16000,'2026-03-08','rafi'),
                                                                                                ('usb cable','accessories',30,190,'2026-03-09','sathya'),
                                                                                                ('printer','electronics',2,10000,'2026-03-10','sanjay');

select sum(quantity * unit_price) as total_revenue from sales;
select avg(unit_price) as average_unit_price from sales;
select min(quantity) as min_quantity, max(quantity) as max_quantity from sales;

select category, sum(quantity * unit_price) as total_revenue from sales group by category;
select salesperson, avg(quantity) as average_quantity from sales group by salesperson;
select product_name, sum(quantity) as total_units_sold, sum(quantity * unit_price) as total_revenue from sales group by product_name order by total_revenue desc;
select category, sum(quantity * unit_price) as total_revenue from sales group by category having sum(quantity * unit_price) > (select avg(quantity * unit_price) from sales);
select count(*) as total_transactions from sales where year(sale_date) = (select year(max(sale_date)) from sales) and month(sale_date) = (select month(max(sale_date)) from sales);
select salesperson, sum(quantity * unit_price) as total_revenue from sales group by salesperson order by total_revenue desc limit 3;
