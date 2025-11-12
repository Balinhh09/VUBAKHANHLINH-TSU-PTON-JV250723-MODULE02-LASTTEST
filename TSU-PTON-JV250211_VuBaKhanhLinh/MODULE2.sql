create database MODULE2;
use MODULE2;

-- Tạo bảng
create table Customer(
	customer_id VARCHAR(5) primary key,
    customer_full_name VARCHAR(100) not null,
    customer_email VARCHAR(100) not null unique,
    customer_phone VARCHAR(15) not null,
    customer_address VARCHAR(255) not null
);

create table Room(
	room_id VARCHAR(5) primary key,
    room_type VARCHAR(50) not null,
    room_price decimal(10,2) not null,
    room_status varchar(20) not null,
    room_area int not null
);

create table Booking(
	booking_id int primary key auto_increment,
    customer_id VARCHAR(5) not null,
    room_id VARCHAR(5) not null,
    check_in_date date not null,
    check_out_date date not null,
    total_amount decimal(10,2),
    
    foreign key (customer_id) references Customer(customer_id),
    foreign key (room_id) references Room(room_id)
);

create table Payment(
	payment_id int primary key auto_increment,
    booking_id int not null,
    payment_method VARCHAR(50) not null,
    payment_date date not null,
    payment_amount decimal(10,2) not null,
    
    foreign key (booking_id) references Booking(booking_id) 
);

-- Chèn dữ liệu
insert into Customer(customer_id,customer_full_name,customer_email,customer_phone,customer_address) values
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam'),
('C006','Nguyen Thi Lan','lan.nguyen@example.com','0967890123','Quang Ninh, Vietnam'),
('C007','Bui Minh Tuan','tuan.bui@example.com','0978901234','Bac Giang, Vietnam'),
('C008','Pham Quang Hieu','hieu.pham@example.com','0989012345','Quang Nam, Vietnam'),
('C009','Le Thi Lan','lan.le@example.com','0990123456','Da Lat,Vietnam'),
('C010','Nguyen Thi Mai','mai.nguyen@example.com','0901234567','Can Tho, Vietnam');

insert into Room(room_id,room_type,room_price,room_status,room_area) values
('R001','Single',100.0,'Available',25),
('R002','Double',150.0,'Booked',40),
('R003','Suite',250.0,'Available',60),
('R004','Single',120.0,'Booked',30),
('R005','Double',160.0,'Available',35);

insert into Booking(customer_id,room_id,check_in_date,check_out_date,total_amount) values
('C001','R001','2025-03-01','2025-03-05',400.0),
('C002','R002','2025-03-02','2025-03-06',600.0),
('C003','R003','2025-03-03','2025-03-07',1000.0),
('C004','R004','2025-03-04','2025-03-08',480.0),
('C005','R005','2025-03-05','2025-03-09',800.0),
('C006','R001','2025-03-06','2025-03-10',400.0),
('C007','R002','2025-03-07','2025-03-11',600.0),
('C008','R003','2025-03-08','2025-03-12',1000.0),
('C009','R004','2025-03-09','2025-03-13',480.0),
('C010','R005','2025-03-10','2025-03-14',800.0);

insert into Payment(booking_id,payment_method,payment_date,payment_amount) values
(1,'Cash','2025-03-05',400.0),
(2,'Credit Card','2025-03-06',600.0),
(3,'Bank Transfer','2025-03-07',1000.0),
(4,'Cash','2025-03-08',480.0),
(5,'Credit Card','2025-03-09',800.0),
(6,'Bank Transfer','2025-03-10',400.0),
(7,'Cash','2025-03-11',600.0),
(8,'Credit Card','2025-03-12',1000.0),
(9,'Bank Transfer','2025-03-13',480.0),
(10,'Cash','2025-03-14',800.0);

-- Cập nhật dữ liệu
update Booking b
join Room r on b.room_id = r.room_id
set b.total_amount = r.room_price * DATEDIFF(b.check_out_date, b.check_in_date)
where r.room_status = 'Booked'
and b.check_in_date < CURDATE();

-- Xóa dữ liệu
delete from Payment
where payment_method = 'Cash'
and payment_amount < '500';

d
