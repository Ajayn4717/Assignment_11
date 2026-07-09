use one;
show tables;
create table order_details(
order_id int,
product varchar(20),
product_qty int,
unit_price int,
total_price int
);
insert into order_details values(1,'Pickle',2,30,60),(2,'Tomato',3,15,45),(3,'Bread',2,20,40);
insert into order_details values(4,'Sweet',2,30,60);
select * from order_details;

create table order_backup(
order_id int,
product varchar(30),
total_price int,
trigger_type varchar(30)
);
delimiter //
create  trigger order_insert
after insert on 
order_details
for each row
begin
insert into order_backup values(new.order_id,new.product,new.total_price,'AFTER INSERT');
end //
delimiter ;
insert into order_details values(5,'Rice',1,50,50);
select * from order_backup;
delimiter //
create  trigger order_update
after update on 
order_details
for each row
begin
insert into order_backup values(old.order_id,old.product,old.total_price,'AFTER UPDATE');
end //
delimiter ;
set sql_safe_updates = 0;
update order_details set product = 'Biscuit' where order_id =4;
select * from order_backup;
