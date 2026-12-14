use telecommunication;
select * from customers_cleaned;
select * from network_performance;
-- SQL QUESTIONS (BUISNESS ANALYSIS)

-- Q1. Calculate the overall customer churn rate and retention rate.
select count(customerID) as Total_Customers,sum(Churn='Yes') as customer_churn ,
sum(Churn="Yes")*100/count(customerID) as churn_Percentage 
,sum(Churn="No") as customer_retained ,
sum(Churn="No")*100/count(customerID) as Retained_Percentage
from customers_cleaned;
-- TotalCustomer = 7032 , customer_churn=1869, customer_retained= 5163

-- Q2. Analyze customer churn rate based on contract type.
select Contract,sum(Churn="Yes")/count(customerId) * 100 as churn_rate from customers_cleaned group by Contract order by churn_rate desc;

-- Q3. Calculate the estimated monthly revenue loss due to customer churn for each contract type. 
select Contract,count(customerId) as churned_customer ,sum(MonthlyCharges) as revenue_loss from customers_cleaned where Churn = "Yes" group by Contract order by revenue_loss desc;

-- Q4. Compare the average monthly charges and average tenure of churned and retained customers.
select Churn,avg(MonthlyCharges) as avg_MonthlyCharges ,avg(tenure) as avg_tenure from customers_cleaned group by Churn;

-- Q5. Find payment methods having a churn rate higher than the overall company churn rate.
select PaymentMethod,sum(Churn="Yes")/count(CustomerID) * 100 as churn_rate from customers_cleaned group by PaymentMethod
having churn_rate > (select sum(Churn="Yes")/count(CustomerID) * 100 as churn_rate from customers_cleaned);

-- Q6. Rank network areas based on their average download speed.
select network_area,avg(download_speed)as avg_Downloadspeed,RANK() over (order by avg(download_speed) desc) as Speed_Rank from network_performance group by network_area;

-- Q7. Identify network areas experiencing high downtime.
select network_area ,sum(downtime_minutes) as total_downtime from network_performance group by network_area order by total_downtime desc;

-- Q8. Compare average network performance between DSL and Fiber optic customers
select c.InternetService,avg(n.download_speed) as avg_download_speed,avg(n.upload_speed) as avg_upload_speed, avg(n.latency) as avg_latency
from customers_cleaned as c inner join network_performance as n 
on c.customerId=n.customerID
group by c.InternetService;

-- Q9. Find internet customers whose network performance records are unavailable.
select c.customerId,c.InternetService,c.churn
from customers_cleaned as c left join network_performance as n
on c.customerID=n.customerID
where  c.InternetService != 'No'
and n.customerID is null;

-- Q10. Analyze churned and retained customers experiencing poor network quality.
select count(c.customerID) as total_customer,
sum(Churn='Yes') as Churned_customer,
sum(Churn='No') as Retained_customer
from customers_cleaned as c inner join network_performance as n
on c.customerID=n.customerID
where n.latency>100 or n.packet_loss>3
