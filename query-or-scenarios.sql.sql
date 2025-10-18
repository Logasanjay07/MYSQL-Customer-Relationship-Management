-- sub quary :
 single row ;
 
 DELIMITER //
 CREATE PROCEDURE SINGLEROW()
 BEGIN
 select * from customer where customer_id in (select customer_id from sales where amount=2000) ;
 END//
 DELIMITER ;
 CALL SINGLEROW()
 
select * from customer where customer_id in (select customer_id from sales where amount=2000)

-- multi row;
select*from salesdetails where product_id in (select product_id from products where price>2000)


-- querys;

-- 1) Find all customers whose name starts with letter 'A'.
select * from  customer where name like "A%" 

-- 2)Find all products priced above 10,000.
select * from products where price>10000

-- 3)List employees who joined after 2010.
select*from employees where joinning_date > "2010-01-01"

-- 4)Get customers whose customer_id is between 102 and 104.
select*from customer where customer_id between 102 and 104;

-- 5)Find leads that are not 'lost'.
select*from leads where status != "lost";

-- 6)Show products with prices less than or equal to 5000.
select*from products where price<=5000;

-- aggregate function :
-- 1.Find the total number of leads.
select count(*)from leads;

-- 2.Calculate the average price of all products.
select avg(price) from products;

-- 3.Get the total sales amount.
select sum(amount) as totalamount from sales ;

-- 4.Find the highest sale amount.
select max(amount) from sales ;

-- 5.Find how many tasks are assigned per employee.
select emp_id,count(task_name) from tasks group by emp_id

-- 6.Find the number of leads per status.
select count(*),status from leads group by status;

-- 7.List employee IDs and how many tasks each has been assigned.
 Show only those with more than one task.
 select emp_id,count(*) from tasks group by emp_id having count(*)>1

 -- 8.Find the customers who have made more than one sale.
 select customer_id,count(sales_id) from sales group by customer_id having count(sales_id)>1;
 
 -- join questions ;
 
 
 -- 1)List all sales with customer names.
 
 select a.sales_id,b.name as customer_name,a.amount,a.created_at from sales as a join customer as b on
 a.customer_id=b.customer_id
 
 
 
-- 2)Show the product name, customer name, and sales amount for each sale.
 
 select  p.product_name,c.name,s.amount,sd.sales_date from products as p
 join salesdetails as sd on p.product_id=sd.product_id 
 join sales as s on s.sales_id=sd.sales_id
 join customer as c on c.customer_id=s.customer_id
 
 select  a.emp_id,b.task_name from employees as a left join tasks as b on a.emp_id=b.emp_id
-- 3)List all employees along with their assigned tasks.

select a.emp_id,a.ename,a.position,b.task_id,b.task_name from employees as a join tasks as b 
on a.emp_id=b.emp_id

-- 4)4. Show all customers, including those who have not made any sales.

select a.customer_id,a.name,b.sales_id,b.amount from customer as a left join sales as b 
on a.customer_id=b.customer_id

-- 5)Show all tasks, including those assigned to employees not found in the employee table.

select b.emp_id,b.ename,a.task_id,a.task_name from tasks as a left join  employees as b 
on a.emp_id=b.emp_id

-- 6)List all customers, including those who have not made any purchases.

select a.name,a.customer_id,b.sales_id,b.amount from customer as a left join sales as b
on a.customer_id=b.customer_id

-- 7)Show each customer’s name and the total sales amount they spent.

select a.name,b.amount from customer as a join sales as b on a.customer_id=b.customer_id

self join;

select a.name,a.customer_id,b.sales_id,b.amount from customer as a , sales as b
where a.customer_id=b.customer_id ;

select a.name ,b.sales_id from customer as a,sales as b where a.customer_id=b.customer_id

-- View-Type Questions;
1.Create a view that shows customer names, their emails, and the total sales amount.

create view sanjay as 
select a.name,a.cmail,sum(b.amount) from customer as a join sales as b 
on a.customer_id=b.customer_id group by a.name,a.cmail

select * from sanjay

 drop view sanjay
 
 2.Create a view to list all products sold with their sales dates and customer names.

create view product as 
select a.product_id,a.price,b.sales_date,d.name from products as a join 
salesdetails as b on a.product_id=b.product_id
join sales as c on b.sales_id=c.sales_id 
join customer as d on d.customer_id=c.customer_id


select *from product

3.Create a view of all employees who have tasks assigned, including the task name and date.

create view exploretask as
select a.emp_id,a.ename,b.task_id,b.task_name,b.task_date from employees as a 
join tasks as b on a.emp_id=b.emp_id 

select*from exploretask

-- sub queary:
1.List customers who have not made any sales.
select*from customer where customer_id not in (select customer_id from sales)

2.List employees who have not been assigned any tasks.
select*from employees where emp_id not in  (select emp_id from tasks );

select amount,
case 
when amount>2000 then "Highiest people"
when amount=2000 then "Lowest people"
else "Nothing"
end as status
from sales

select price,
 case when price<2500 then "its quality"
when price>=3000 then "very good"
else "nothing"
end as status 
from products



DELIMITER $$

CREATE PROCEDURE show_customers()
BEGIN
    SELECT * FROM customer;
END $$

DELIMITER ;
CALL show_customers();