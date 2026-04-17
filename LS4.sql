create database orders_management;
use orders_management;

create table ORDERS (
	orderId int auto_increment primary key,
    customerName varchar (100),
    orderDate datetime,
    totalAmount decimal (18,2),
    status varchar (20),
    isDeleted bit default 0
);

INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) 
VALUES
('Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
('Khách hàng vang lai', '2023-02-15', 1200000, 'Canceled' ), 
('Trân Thị B', '2023-05-20', 300000, 'Canceled' ),
('Lê Văn C', '2024-01-05', 850000, 'Completed' );

update ORDERS 
set isDeleted = 1
where status = 'Canceled';

select * from ORDERS where isDeleted = 0;
select * from ORDERS where status = 'Canceled';
