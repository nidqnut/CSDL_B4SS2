-- orderID int primary key auto_increment
-- orderDate datetime default current_timestamp
-- totalAmount decimal(19,4) check(totalAmount >=0 ) not null
-- customerID int not null (foreign key)

use cr7;
create table Customers(
	customerID int primary key auto_increment,
    fullName varchar(80) not null,
    email varchar(80) not null unique,
    created_at timestamp default current_timestamp
);

create table Orders(
	orderID int auto_increment primary key,
    orderDate datetime default current_timestamp,
    totalAmount decimal(19,4) check(totalAmount > 0 ) default 0.0000,
    customerID int not null,
    foreign key (orderID) references Customers(customerID)
);

