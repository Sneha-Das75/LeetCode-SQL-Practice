# Write your MySQL query statement below
with cte as (
    select e.id as manager,m.name,m.id from employee e join employee m on e.managerid=m.id
)
select name from cte group by id having count(manager)>=5