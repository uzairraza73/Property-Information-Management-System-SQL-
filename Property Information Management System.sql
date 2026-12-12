create database PIMS

create table Owner (
    OwnerID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Address varchar(255),
    PhoneNumber varchar(15),
    Email varchar(100) );

create table Property (
    PropertyID int primary key,
    VillaNumber varchar(50),
    Street varchar(100),
    Area varchar(100),
    City varchar(50),
    Type varchar(50),
    Rooms int,
    Rent int,
    OwnerID int,
    FOREIGN KEY (OwnerID) references Owner(OwnerID) );

create table Tenant (
    TenantID int primary key,
    FirstName varchar(50),
    LastName varchar(50),
    Address varchar(255),
    PhoneNumber varchar(15),
    Email varchar(100),
    PreferredPropertyType varchar(50),
    MaximumRent int );

create table LeaseAgreement (
    LeaseNumber int primary key,
    PropertyID int,
    TenantID int,
    PaymentMethod varchar(50),
    Deposit int,
    Paid int,
    RentStartDate varchar,
    RentFinishDate varchar,
    foreign key (PropertyID) references Property(PropertyID),
    foreign key (TenantID) references Tenant(TenantID) );


insert into Owner (OwnerID, FirstName, LastName, Address, PhoneNumber, Email) VALUES
(1, 'John', 'Doe', '123 Elm St, Springfield', '123-456-7890', 'john.doe@example.com'),
(2, 'Jane', 'Smith', '456 Oak St, Springfield', '987-654-3210', 'jane.smith@example.com');


insert into Property (PropertyID, VillaNumber, Street, Area, City, Type, Rooms, Rent, OwnerID) VALUES
(1, 'Villa 1', '123 Main St', 'Downtown', 'Springfield', 'Villa', 3, 1200.00, 1),
(2, 'Apartment 5', '456 Main St', 'Uptown', 'Springfield', 'Apartment', 2, 800.00, 2);


insert into Tenant (TenantID, FirstName, LastName, Address, PhoneNumber, Email, PreferredPropertyType, MaximumRent) VALUES
(1, 'Alice', 'Johnson', '789 Maple St, Springfield', '555-123-4567', 'alice.johnson@example.com', 'Apartment', 900.00),
(2, 'Bob', 'Williams', '321 Pine St, Springfield', '555-765-4321', 'bob.williams@example.com', 'Villa', 1500.00);


insert into LeaseAgreement (LeaseNumber, PropertyID, TenantID, PaymentMethod, Deposit, Paid, RentStartDate, RentFinishDate) VALUES
(1, 1, 2, 'Bank Transfer', 300.00, 1200.00, '2024-01-01', '2024-12-31'),
(2, 2, 1, 'Credit Card', 150.00, 800.00, '2024-02-01', '2025-01-31');


select * from Owner
select * from Property
select * from LeaseAgreement
select * from Tenant

select Property.PropertyID, Owner.OwnerID 
from Property 
join Owner on Property.OwnerID = Owner.OwnerID

update Tenant
set PhoneNumber = '555-000-0000'
where TenantID = 1;






