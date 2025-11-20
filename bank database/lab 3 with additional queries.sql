-- Week 3
show databases;
create database bankdatabase;
show databases;
use bankdatabase;
create table branch(branch_name varchar(20) primary key,
branch_city varchar(20),
assets int);
create table bank_account(account_no int primary key,
branch_name varchar(20),
balance int,
foreign key(branch_name) references branch(branch_name));
create table bankcustomer(customer_name varchar(30) primary key,
customer_street varchar(30),
customer_city varchar(30));
create table depositor(customer_name varchar(20),
account_no int,
foreign key(customer_name) references bankcustomer(customer_name),
foreign key(account_no) references bank_account(account_no));
create table loan(loan_no int,
branch_name varchar(30),
amount real,
foreign key(branch_name) references branch(branch_name));
insert into branch values('SBI_Chamrajpet','Bangalore', 50000);
insert into branch values('SBI_Residency Road','Bangalore', 10000);
insert into branch values('SBI_Shivaji Road','Bombay', 20000);
insert into branch values('SBI_Parliment Road','Delhi', 10000);
insert into branch values('SBI_Jantarmantar','Delhi', 20000);
insert into bank_account values(1,'SBI_Chamrajpet',2000);
insert into bank_account values(2,'SBI_Residency Road',5000);
insert into bank_account values(3,'SBI_Shivaji Road',6000);
insert into bank_account values(4,'SBI_Parliment Road',9000);
insert into bank_account values(5,'SBI_Jantarmantar',8000);
insert into bank_account values(6,'SBI_Shivaji Road',4000);
insert into bank_account values(8,'SBI_Residency Road',4000);
insert into bank_account values(9,'SBI_Parliment Road',3000);
insert into bank_account values(10,'SBI_Residency Road',5000);
insert into bank_account values(11,'SBI_Jantarmantar',2000);
insert into bankcustomer values('Avinash','BullTempleRoad','Bangalore');
insert into bankcustomer values('Dinesh','BannergattaRoad','Bangalore');
insert into bankcustomer values('Mohan','NationalCollegeRoad','Bangalore');
insert into bankcustomer values('Nikil','AkbarRoad','Delhi');
insert into bankcustomer values('Ravi','PrithvirajRoad','Delhi');
insert into depositor values('Avinash',1);
insert into depositor values('Dinesh',2);
insert into depositor values('Nikil',4);
insert into depositor values('Ravi',5);
insert into depositor values('Avinash',8);
insert into depositor values('Nikil',9);
insert into depositor values('Dinesh',10);
insert into depositor values('Nikil',11);
insert into loan values(1,'SBI_Chamrajpet',1000);
insert into loan values(2,'SBI_Residency Road',2000);
insert into loan values(3,'SBI_Shivaji Road',3000);
insert into loan values(4,'SBI_Parliment Road',4000);
insert into loan values(5,'SBI_Residency Road',5000);
select customer_name
from depositor, bank_account
where branch_name='SBI_Residency Road'AND
depositor.account_no=bank_account.account_no 
group by customer_name 
having count(customer_name)>=2;
select customer_name
from depositor, bank_account
where depositor.account_no=bank_account.account_no
AND bank_account.branch_name IN(
select branch_name 
from branch
where branch_city='Delhi')
group by depositor.customer_name
HAVING count(distinct bank_account.branch_name)=(
select count(*)
from branch
where branch_city='Delhi');
delete account_no from bank_account
where (
select branch_name
from branch
where branch_city='Bombay'); 
select * from bank_account;

-- Week 4 Additional Queries


select * from loan ORDER BY amount desc;
create view Branch_total_loan(branch_name, total_loan) as select 
branch_name, sum(amount) from loan 
group by branch_name;
set sql_safe_updates=0;
update bank_account set balance=balance*1.05;

select branch_name, (assets/100000) as 'assets in lakhs' from branch;
create table borrower














