# Write your MySQL query statement below
with cte as(
    select c.contest_id,c.user_id,u.user_name from register c left join users u on c.user_id=u.user_id
) , cte2 as(
select contest_id,count(user_id) as number from cte group by contest_id)
select contest_id,round((number/(
    select count(user_id) from users))*100,2) as percentage from cte2 order by percentage desc,
contest_id asc