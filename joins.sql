-- Level 2: JOINS --

select cs.customer_id, cs.first_name, cs.last_name,ac.account_id, ac.account_type
from Customer as cs
inner join accounts as ac
on cs.customer_id = ac.customer_id; 

select mc.merchant_name, tc.*
from merchants as mc
inner join transactions as tc
on mc.merchant_id = tc.merchant_id; 

select cs.first_name, cs.last_name, ac.account_id,tc.transaction_id,  tc.amount
from accounts as ac
inner join Customer as cs
on ac.customer_id = cs.customer_id
inner join transactions as tc
on ac.account_id = tc.account_id; 

select cs.customer_id, cs.first_name, cs.last_name
from customer as cs
left join accounts as ac
on cs.customer_id = ac.customer_id
where ac.account_id is null; 

select mc.merchant_id, mc.merchant_name, mc.category
from merchants as mc
left join transactions as tc
on mc.merchant_id = tc.merchant_id
where tc.transaction_id is null;

select cs.first_name, cs.last_name,bc.branch_id, bc.branch_name
from Customer as cs
inner join branches as bc
on cs.home_branch_id = bc.branch_id; 

select concat (cs.first_name,' ', cs.last_name) as customer_fullName, ac.account_type, mc.merchant_name, tc.amount
from customer as cs 
inner join accounts as ac
on cs.customer_id = ac.customer_id
inner join transactions as tc
on tc.account_id = ac.account_id
inner join merchants as mc
on mc.merchant_id = tc.merchant_id; 

--find the customer who atleast made one transaction. 
--tables affected: accounts, customer, transactions

select 
upper(CONCAT(cs.first_name, ' ', cs.last_name)) as customer_name, 
sum(tc.amount) as transaction_amount
from customer as cs
inner join accounts as ac
on cs.customer_id = ac.customer_id
inner join transactions as tc
on tc.account_id = ac.account_id
group by cs.first_name, cs.last_name ;

