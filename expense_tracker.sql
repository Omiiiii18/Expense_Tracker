create database expense_tracker;
use expense_tracker

create table accounts (
accid int primary key,
account_number varchar(30) unique,
account_holder varchar(50)
);

insert into  accounts
(accid, account_number, account_holder)
values
(1, '1234567890', 'Omkar Patil'),
(2, '2345678901', 'Rahul Sharma'),
(3, '3456789012', 'Amit Patil');


create table expense (
exp_id int primary key auto_increment,
accid int,
exp_date date,
category varchar(50),
amount decimal(10,2),
descript varchar(255),

foreign key (accid) references accounts(accid)
);

insert into expense
(accid, exp_date, category, amount, descript)
values
(1, '2026-12-01', 'Food', 500, 'Lunch'),
(1, '2026-12-02', 'Medicine', 300, 'Medical expenses'),
(2, '2026-12-03', 'Bills', 1200, 'Electricity bill'),
(2, '2026-12-04', 'Shopping', 2000, 'Clothes'),
(3, '2026-12-05', 'Travel', 800, 'Bus ticket'),
(1, '2026-12-06', 'Food', 250, 'Dinner');

