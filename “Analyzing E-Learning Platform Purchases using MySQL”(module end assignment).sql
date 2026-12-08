create database digitalcourse_dp;
use digitalcourse_dp;
create table learners (
learner_id int primary key,
full_name varchar(50),
country varchar(80));

create table courses (
course_id int primary key,
course_name varchar(100),
category varchar(100),
unit_price decimal(10,2));

create table purchases(
purchase_id int primary key,
learner_id int,
course_id int,
quantity int,
purchase_date date,
foreign key (learner_id) references learners(learner_id),
foreign key (course_id ) references courses(course_id));

INSERT INTO learners VALUES
(1, 'Arun', 'India'),
(2, 'Priya', 'India'),
(3, 'John', 'USA'),
(4, 'Sara', 'UK'),
(5, 'David', 'Canada');

INSERT INTO courses VALUES
(101, 'Python Basics', 'Programming', 2500.00),
(102, 'SQL Masterclass', 'Database', 2000.00),
(103, 'Power BI', 'Analytics', 3000.00),
(104, 'Excel Advanced', 'Analytics', 1500.00),
(105, 'Web Development', 'Programming', 3500.00);

INSERT INTO purchases VALUES
(1, 1, 101, 2, '2026-01-10'),
(2, 1, 102, 1, '2026-01-12'),
(3, 2, 103, 2, '2026-01-15'),
(4, 2, 104, 1, '2026-01-18'),
(5, 3, 101, 1, '2026-02-01'),
(6, 4, 103, 3, '2026-02-05'),
(7, 5, 102, 2, '2026-02-10');
select*from learners;
select *from courses;
select *from purchases;

##inner join
select 
l.full_name as learner_name,
c.course_name,
c.category,
p.quantity,
c.unit_price*p.quantity as total_amount,
p.purchase_date
from purchases p
inner join learners l
on p.learner_id = l.learner_id
inner join courses c
on p.course_id = c.course_id
order by total_amount desc;

##left join
select 
l.full_name as learner_name,
c.course_name,
c.category,
p.quantity,
c.unit_price*p.quantity as total_amount,
p.purchase_date
from purchases p
left join learners l
on p.learner_id = l.learner_id
left join courses c
on p.course_id = c.course_id
order by total_amount desc;

##right join
select 
l.full_name as learner_name,
c.course_name,
c.category,
p.quantity,
c.unit_price*p.quantity as total_amount,
p.purchase_date
from purchases p
right join learners l
on p.learner_id = l.learner_id
right join courses c
on p.course_id = c.course_id
order by total_amount desc;

##total spending
select 
l.full_name as learner_name,
l.country,
c.unit_price,
p.quantity,
c.unit_price * p.quantity as total_spending
from purchases p
join learners l
on p.learner_id = l.learner_id
join courses c
on p.course_id = c.course_id;

## top 3 most purchases
select 
p.course_id,
c.course_name,
sum(quantity) as top_3_most_purchased
from  purchases p
join courses c
on p.course_id = c.course_id
group by course_id
order by top_3_most_purchased desc
limit 3;

##total revenue and unique learners
select 
c.category,
sum(p.quantity * c.unit_price) as total_revenue,
count(distinct p.learner_id) as unique_learners
from purchases p
join courses c
on p.course_id = c.course_id
group by c.category;

##puchased more than 1 category
select 
p.learner_id,
c.category,
p.quantity
from purchases p
join courses c 
on p.course_id = c.course_id
having p.quantity >1 ;


##course that has not been purchased
select 
c.course_name,
p.quantity
from purchases p
join courses c
on p.course_id = c.course_id
where quantity is null;

##sub queries and corealated queries
## learners who spending are above average 
select 
l.learner_id,
l.full_name as learner_name,
p.quantity * c.unit_price as total_spending
from purchases p
join learners l
on p.learner_id = l.learner_id
join courses c
on p.course_id = c.course_id
where p.quantity * c.unit_price >
(select 
avg(p.quantity * c.unit_price) 
from purchases p
join courses c
on p.course_id = c.course_id);

##courses wahose price is higher
select
 course_name,
 unit_price
 from courses
 where unit_price > all
 (select unit_price
 from courses
 where category ="analytics");

##learners spending more than average
select
l.learner_id,
l.full_name as learner_name,
l.country,
p.quantity * c.unit_price as learners_who_spent_more_than_average
from purchases p
join learners l
on p.learner_id = l.learner_id
join courses c
on p.course_id = c.course_id
where p.quantity*c.unit_price >
(select
avg(p.quantity*c.unit_price)
from purchases p
join courses c
on p.course_id=c.course_id);

##CTE
with total_spending_per_learner as 
(
select l.learner_id,
l.full_name as learner_name,
p.quantity * c.unit_price as total_spending
from purchases p
join courses c
on p.course_id=c.course_id
join learners l
on p.learner_id = l.learner_id
where p.quantity * c.unit_price > 5000
)
select * from total_spending_per_learner;

##case expression
select 
l.learner_id,
l.full_name as learner_name,
sum(p.quantity * c.unit_price) as total_spending,
case 
when sum(p.quantity * c.unit_price) > 7000 then "high value"
when sum(p.quantity * c.unit_price) > 3000 then "medium value"
else "low value"
end as spending_category
from purchases p
join courses c
on p.course_id=c.course_id
join learners l
on p.learner_id = l.learner_id
group by l.learner_id, l.full_name;

##null handling
select * from purchases p
left join courses c
on p.course_id=c.course_id
where quantity is null;

select *,
ifnull(quantity,0) as quantity 
from purchases;









##view
create view category_performance as
select
c.category,
sum(p.quantity * c.unit_price) as total_revenue,
avg(p.quantity * c.unit_price) as avg_revenue_per_purchase,
count(p.purchase_id) as number_of_purchases
from purchases p
join courses c
on p.course_id=c.course_id
group by c.category;
select * from category_performance;

