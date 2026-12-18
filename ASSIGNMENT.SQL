use d30;
create table cable(num int,cust_name varchar(25),duration int);
insert into cable values(1234567,"sanjay",2),(345678,"pratheep",1),(67895,"sathvik",4);
select * from cable;
select num,cust_name from cable;
select * from cable where duration>1;


create table network(num int unique,namee varchar(20),duration int);
insert into network values(1234567,"firoz",2),(56788,"rafi",1);
insert into network values(12345,"sathvik",6);
-- insert into network values(1234567,"karim",2);
select * from network;

create table fiber(num int,namee varchar(20) not null,dur int);
insert into fiber values(6547,"sai",3),(6878,"nandha",12);
-- insert into fiber values(762368,null,2);
select * from fiber;

