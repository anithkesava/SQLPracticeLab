-- LEVEL 3: INTERMEDIATE SQL --
--customer whose are having more than one account
select cs.customer_id,
concat(cs.first_name, ' ', cs.last_name) as customer_name,
count(ac.account_id) as account_count
from customer as cs
inner join accounts as ac
on cs.customer_id = ac.customer_id
group by cs.customer_id, cs.first_name, cs.last_name
having count(ac.account_id) > 1;

--merchants whose total transaction amount exceeds 10000.

select tc.merchant_id, mc.merchant_name
from merchants as mc
inner join transactions as tc
on mc.merchant_id = tc.merchant_id
group by tc.merchant_id, mc.merchant_name
having sum(tc.amount) > 10000; 

--find the total transaction amount for each customer. 

select concat(cs.first_name,' ', cs.last_name) as customer_name,  sum(tc.amount) as total_transaction_amount
from customer as cs
inner join accounts as ac
on cs.customer_id = ac.customer_id
inner join transactions as tc
on tc.account_id = ac.account_id
group by cs.customer_id, cs.first_name, cs.last_name; 
