create database crm;
use crm;
create table customer(customer_id int primary key,name varchar (50),cmail varchar(50)
,phoneno varchar(50)) ;
 insert into customer values(101,"Anbu","anbu@gamil.com","1234567890"),
 (102,"Arivu","arivu@gamil.com","2345678901"),(103,"Abishek","abishek@gamil.com","3456789012"),
 (104,"Amuthan","amuthan@gamil.com","4567890123");
 select*from customer;

create table leads (lead_id int primary key,status varchar (30),customer_name varchar (50),
created_at date );
insert into leads values
(201,"lost","Barath","2020-04-02"),(202,"New","kumar","2021-05-16"),
(203,"Intrested","Balamurugan","2023-10-02"),(204,"No update","Karuppasamy","2023-11-02"),
(205,"No update","Karuppasamy","2023-01-02"),(207,"lost","Sajan","2023-01-05"),
(206,"won","Anbu","2023-02-05"),(208,"Intersted","Samir","2023-02-06"),
(209,"New","Ganesh","2023-02-07"),(211,"lost","Ganesh","2023-02-07"),
(210,"Intersted","Gopi","2023-03-07"),(212,"No update","Lakshmi","2023-03-09"),
(213,"Won","Arivu","2023-03-09"),(215,"No update","Lakshmi","2023-03-10"),
(214,"Won","Abishek","2023-04-07"),(217,"Going on","Raji","2024-01-03"),
(216,"Going on","Madhu","2024-02-02"),(218,"New","Dhanalakshmi","2024-02-04"),
(219,"lost","Aajai","2024-03-08"),(220,"lost","Prakash","2024-04-06"),
(221,"Going on","Perumal","2024-04-06"),(222,"No update","Prasanna","2024-04-06"),
(223,"Intrested","Muthukumar","2024-06-30"),(224,"Won","Amuthan","2025-01-02"),
(225,"lost","Ajith","2025-02-08"),(226,"No responce","Vijay","2025-03-31"),
(227,"lost","Jeyaram","2025-04-27"),(228,"No responce","Madhavan","2025-05-20"),
(229,"lost","Gokul","2025-06-19"),(230,"Intrested","Saravanan","2025-10-02") ;

select * from leads;

create table sales (sales_id int primary key ,customer_id int,amount decimal, created_at date,
foreign key(customer_id) references customer(customer_id));
insert into sales values
(301,101,2000.00,"2023-02-06"),(303,102,3500.00,"2023-04-01"),
(302,103,20000.00,"2023-05-20"),(304,104,30500.00,"2025-01-20");
select*from sales;

select *from  customer_id 
create table employees (emp_id int primary key, ename varchar(50), position varchar(40)
, joinning_date date) ;
insert into employees values 
(401,"Sanjay","Manager","2020-10-12"),
(402,"Dhanalakshmi","Assistant manager","2021-02-04"),
(403,"Saravanadevi","Team lead","1970-10-14"),
(404,"Mani","Product Manager","1965-05-04"),
(405,"Dharshini","Sales women","2007-08-05"),
(406,"Saravanathai","Telecaller","1963-02-04"),
(407,"Sumathi","Room cleaner","1992-09-29");

select*from employees ;


create table tasks(task_id int primary key ,emp_id int,task_name varchar(50), task_date date,
foreign key (emp_id) references employees(emp_id) );
insert into tasks values 
(501,401,"Review Team Performance","2025-01-05"),
(502,402,"Prepare Weekly Reports","2025-01-05"),
(503,403,"Lead Team Meeting","2025-02-07"),
(504,404,"Plan Product Roadmap","2025-03-20"),
(505,405,"Contact Potential Clients","2025-05-10"),
(506,406,"Make Follow-up Calls","2025-05-15"),
(507,407,"Clean Office Areas","2025-08-15");
select*from tasks ;


create table products (product_id int primary key, product_name varchar(50), price decimal (10,2),
manufacturing_date date);
insert into products values 
(601, 'Smartphone X', 7990.00, '2024-06-15'),
(602, 'Laptop Pro', 120000.00, '2024-05-10'),
(603, 'Wireless Earbuds', 15000.00, '2024-07-01'),
(604, 'Smartwatch', 2500.00, '2024-04-20'),
(605, 'Gaming Console', 4999.80, '2024-03-30');
select*from products;


create table salesdetails(sd_id int primary key, sales_id int,product_id int,sales_date date ,
foreign key(sales_id)references sales (sales_id),
foreign key (product_id)references products(product_id));
insert into salesdetails values 
(701, 301, 601, '2025-01-15'),
(702, 302, 603, '2025-01-15'),
(703, 303, 602, '2025-01-20'),
(704, 304, 604, '2025-01-25');

 select*from salesdetails;