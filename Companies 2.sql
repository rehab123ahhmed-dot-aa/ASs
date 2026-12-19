create database companies ;
use companies;
select * from company ;
select * from departments ;
select * from employees ;
select * from items 
------------------------------------
#SUBQUERIES----
#Q1
select c.company_name , avg (i.price) as AVERAGE from company c 
join items i on i.company_id = c.company_id group by c.company_id ,c.company_name;
#Q2
select c.company_name , avg (i.price) as AVERAGE from company c 
join items i on i.company_id = c.company_id group by c.company_id ,c.company_name 
having avg (i.price) > (select avg (price) from items );
#Q3
select item_id , item_name , price , company_id from items 
where price > (select avg(price) from items);
#Q4
select e.emp_id , e.emp_fname , e.emp_lname , e.emp_dept from employees e 
where e.emp_dept in ( select dept_code from departments where dept_budget> (select avg (dept_budget)from departments));
#Q5
SELECT d.dept_code, d.dept_name FROM departments d
join employees e ON e.emp_dept = d.dept_code
group by.dept_code, d.dept_name HAVING COUNT(*) > (SELECT avg(cnt) FROM (
SELECT COUNT(*) as cnt FROM employees GROUP BY emp_dept) T);
#Q6
select i.item_id , i.item_name ,i.price ,i.company_id from items i 
where i.price < ( select avg (x.price) from items x where x.company_id = i.company_id);
#Q7
SELECT d.dept_code, d.dept_name, COUNT(e.emp_id) AS emp_count from  departments d
join employees e on e.emp_dept = d.dept_code group by d.dept_code, d.dept_name
having COUNT(e.emp_id) = 1;
#Q8
select c.company_name , avg (i.price) as AVEARGE_PRICE from company c join
items i on i.company_id = c.company_id group by c.company_id , c.company_name
having avg (i.price)= (select min(avg_price) from(select avg (price) as avg_price from items 
group by company_id) T );
#Q9
select e.emp_id ,e.emp_fname , e.emp_lname , e.emp_dept from employees e where 
e.emp_dept in (select dept_code from departments where dept_budget < (select avg (dept_budget) from departments));
----------------------------------------------------
#CTES----
#Q1
with avg_price as (select avg (price ) as avg_p from items)
select i.item_id , i.item_name, i.price from items i cross join avg_price a 
 where i.price > a.avg_p;
#Q2
WITH item_counts AS (
SELECT company_id, COUNT(*) AS item_count from items GROUP BY company_id)
select  c.company_name, ic.item_count from company c
JOIN item_counts ic ON ic.company_id = c.company_id;

#Q3
with  company_avg AS (SELECT company_id, AVG(price) AS avg_price FROM items group by company_id)
SELECT c.company_name, ca.avg_price from company c join  company_avg ca ON ca.company_id = c.company_id
where  ca.avg_price > 2000;

#Q4
with emp_dept AS (select  e.emp_id, e.emp_fname, e.emp_lname, d.dept_name FROM employees e
join departments d ON d.dept_code = e.emp_dept)
SELECT CONCAT(emp_fname, ' ', emp_lname) AS full_name, dept_name from  emp_dept;

#Q5
with avg_budget AS( select  avg (dept_budget) AS avg_b FROM departments)
select  d.dept_code, d.dept_name, d.dept_budget from  departments d cross join avg_budget a
where  d.dept_budget > a.avg_b;

#Q6
WITH emp_count AS ( SELECT emp_dept, COUNT(*) AS cnt FROM employees GROUP BY emp_dept)
SELECT d.dept_code, d.dept_name, ec.cnt
FROM departments d
JOIN emp_count ec ON ec.emp_dept = d.dept_code
WHERE ec.cnt > 1;
#Q7

with overall AS ( SELECT AVG(price) AS avg_all FROM items),
company_avg AS ( SELECT company_id, AVG(price) AS avg_price FROM items GROUP BY company_id)
SELECT c.company_name, ca.avg_price
from  company c JOIN company_avg ca ON ca.company_id = c.company_id
CROSS JOIN overall o
WHERE ca.avg_price < o.avg_all;


