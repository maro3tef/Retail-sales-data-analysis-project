create database Retail_store_sales

use Retail_store_sales

 create table Retail_store(
 TransactionID nvarchar(50),
 CustomerID nvarchar(50),
 Category nvarchar(50),
 Item nvarchar(50),
 PricePerUnit float ,
 Quantity float,
 TotalSpent float,
 PaymentMethod nvarchar(30),
 Location nvarchar(50),
 Transaction_Date Date,
 Discount_Applied nvarchar(20)
 
 )

BULK INSERT Retail_store
FROM "C:\Users\3TEF\Cleaned retail_store_sales"
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
)


create table customer(
customerID nvarchar(50) primary key,
loc nvarchar(50),

)
drop table sales
drop table customer
drop table product
drop table payment

create table product(
productID int identity(1,1) primary key,
Item nvarchar(50),
Category nvarchar(50)
)

create table Payment(
paymentID int identity(1,1) primary key,
PaymentMethod nvarchar(30)
)

create table sales(
TransactionID nvarchar(50),
Transaction_Date Date,
PricePerUnit float,
Quantity float,
TotalSpent float,
Discount_Applied nvarchar(20),
customer_ID  nvarchar(50) foreign key references customer(customerID),
product_ID int foreign key references product(productID),
payment_ID int foreign key references payment(paymentID)
)

insert into customer(customerID,loc)
select  distinct customerID, max(Location) from Retail_store 
group by CustomerID


insert into product (Category,Item)
select distinct Category,Item from Retail_store

insert into payment (PaymentMethod)
select distinct PaymentMethod from Retail_store

insert into sales (TransactionID,Transaction_Date,PricePerUnit,Quantity,TotalSpent,Discount_Applied,customer_ID,product_ID,payment_ID)
select 
Retail_store.TransactionID,
Retail_store.Transaction_Date,
Retail_store.PricePerUnit,
Retail_store.Quantity,
Retail_store.TotalSpent,
Retail_store.Discount_Applied,
Retail_store.customerID,
product.productID,
payment.paymentID
from Retail_store
inner join product
on Retail_store.Item=product.Item and Retail_store.Category=product.Category
inner join payment 
on Retail_store.PaymentMethod=Payment.PaymentMethod
