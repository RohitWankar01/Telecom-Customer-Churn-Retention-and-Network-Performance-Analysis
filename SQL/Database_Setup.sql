create database telecommunication;
use telecommunication;

select * from customers_raw;

-- check the table column
desc customers_raw;

-- Step 1: Check the total records
select count(*) from customers_raw;          -- 7032 records

-- Step 2: Create a copy of the original table
create table customers_cleaned like customers_raw;
-- Copy all records into the new table:
insert into customers_cleaned select * from customers_raw;
-- count of customer_cleaned
select count(*) from customers_cleaned;
select * from customers_cleaned;

-- step3: checaking duplicate Records
select customerID,count(*) as duplicate_record from customers_cleaned group by customerID having duplicate_record>1;  -- no duplicate records present

--  step 4: cheaking Null values 
select
    sum(customerID IS NULL) AS customerID_null,
    sum(gender IS NULL) AS gender_null,
    sum(tenure IS NULL) AS tenure_null,
    sum(MonthlyCharges IS NULL) AS MonthlyCharges_null,
    sum(TotalCharges IS NULL) AS TotalCharges_null,
    sum(Churn IS NULL) AS Churn_null
from customers_cleaned;

-- step 5 correcting datatypes
alter table customers_cleaned
modify customerID varchar(30),
modify gender varchar(10),
modify MonthlyCharges decimal(10,2),
modify TotalCharges decimal(10,2);

-- step6: adding primary key
alter table customers_cleaned
add primary key (customerID);

desc customers_cleaned;
select * from customers_cleaned;



-- CREATING Network_performance table 
create table network_performance(
network_id int primary key auto_increment,
customerID varchar(30) not null,
network_area varchar(50) not null,
download_speed decimal(7,2),
upload_speed decimal(7.2),
latency int,
packet_loss decimal(7,2),
downtime_minutes int,
recorded_date date,

foreign key (customerID) references customers_cleaned(customerID)
);
desc network_performance;


--  Inserting sample network data

insert into network_performance
(customerID, network_area, download_speed,
 upload_speed, latency, packet_loss,
 downtime_minutes, recorded_date)
values
('0002-ORFBO', 'Pune', 40, 15, 25, 0.5, 10, '2026-12-01'),
('0003-MKNFE', 'Mumbai', 25, 10, 110, 3.5, 90, '2026-12-01'),
('0004-TLHLJ', 'Pune', 150, 75, 20, 0.2, 5, '2026-12-01'),
('0011-IGKFF', 'Nagpur', 50, 20, 130, 4.5, 100, '2026-12-01'),
('0013-EXCHZ', 'Mumbai', 100, 50, 35, 1.2, 20, '2026-12-01');

select * from network_performance;
select count(*) as total_records from network_performance;
