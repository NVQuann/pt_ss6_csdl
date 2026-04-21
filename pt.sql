-- logic
-- Đề xuất Đa giải pháp (Luồng tư duy)
-- Hướng 1: 
-- select hotelId
-- from bookings
-- where status = 'COMPLETED'
-- group by hotelId
-- having count(*) >= 50 
-- and avg(total_price) > 3000000;

-- Hướng 2:
-- selEct hotelId
-- from bookings
-- group BY hotel_id
-- having sum(case when status = 'COMPLETED' then 1 else 0 end) >= 50
-- and avg(total_price) > 3000000;

-- so sánh
-- Tiêu chí     	       Hướng 1 (Lọc trễ)    Hướng 2 (Lọc sớm)
-- Dữ liệu GROUP BY	      Toàn bộ đơn           chỉ COMPLETED
-- CPU 	                  Cao             	    Thấp hơn
-- RAM 	                  Cao                   Nhỏ hơn
-- I/O        	          Nặng           	    Tối ưu hơn
-- Performance tổng thể	  Kém	                Tốt     

-- code
create database pt;

use pt;

create table bookings(
	bookingId int primary key auto_increment,
    hotelId int not null,
    `status` varchar(25) not null, 
    total_price decimal(10, 2) not null
);

INSERT INTO bookings (hotelId, status, total_price) VALUES
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(1,'COMPLETED',4500000),
(1,'COMPLETED',4600000),
(1,'COMPLETED',4700000),
(1,'COMPLETED',4800000),
(1,'COMPLETED',4900000),
(1,'COMPLETED',4000000),
(1,'COMPLETED',4100000),
(1,'COMPLETED',4200000),
(1,'COMPLETED',4300000),
(1,'COMPLETED',4400000),
(2,'COMPLETED',5000000),
(2,'CANCELLED',1000000),
(2,'FAILED',2000000),
(2,'COMPLETED',3000000),
(3,'COMPLETED',1000000),
(3,'COMPLETED',1200000),
(3,'COMPLETED',900000),
(3,'COMPLETED',800000),
(3,'COMPLETED',700000),
(3,'COMPLETED',1100000),
(3,'COMPLETED',1300000);

selEct hotelId
from bookings
group BY hotelId
having sum(case when status = 'COMPLETED' then 1 else 0 end) >= 50
and avg(total_price) > 3000000;
