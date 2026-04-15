create database JB_IOC_PTHB260316_TRAN_BACH_THANH_TAI;

create table  customer(
    customer_id varchar(5) primary key not null ,
    customer_full_name varchar(100) not null ,
    customer_email varchar(100) not null unique ,
    customer_phone varchar(15) not null ,
    customer_address varchar(255) not null
);

create table room(
    room_id varchar(5) primary key not null ,
    room_type varchar(50)not null ,
    room_price decimal(10,2) not null ,
    room_status varchar(20) not null ,
    room_area int not null
);

create table booking(
    booking_id serial primary key not null ,
    customer_id varchar(5) references customer(customer_id) not null ,
    room_id varchar(5) references  room(room_id) not null ,
    check_in_date date not null ,
    check_out_date date not null ,
    total_amount decimal(10,2)
);

drop table booking;
drop table payment;
drop table room;
drop table customer;


create table payment(
    payment_id serial primary key not null ,
    booking_id int references booking(booking_id) not null ,
    payment_method varchar(50) not null ,
    payment_date date not null ,
    payment_amount decimal(10,2) not null
);

insert into customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
values
    ('C001','Nguyen Anh Tu', 'tu.nguyen@example.com', '0912345678','Hanoi, Vietnam'),
    ('C002','Tran Thi Mai', 'mai.tran@example.com', '0923456789','Ho Chi Minh, Vietnam'),
    ('C003','Le Minh Hoang', 'hoang.le@example.com', '0934567890','Danang, Vietnam'),
    ('C004','Pham Hoang Nam', 'nam.pham@example.com', '0945678901','Hue, Vietnam'),
    ('C005','Vu Minh Thu', 'thu.vu@example.com', '0956789012','Hai Phong, Vietnam'),
    ('C006','Nguyen Thi Lan', 'lan.nguyen@example.com', '0967890123','Quang Ninh, Vietnam'),
    ('C007','Bui Minh Tuan', 'tuan.bui@example.com', '0978901234','Bac Giang, Vietnam'),
    ('C008','Pham Quang Hieu', 'hieu.pham@example.com', '0989012345','Quang Nam, Vietnam'),
    ('C009','Le Thi Lan', 'lan.le@example.com', '0990123456','Da Lat, Vietnam'),
    ('C010','Nguyen Thi Mai', 'mai.nguyen@example.com', '0901234567','Can Tho, Vietnam');

insert into room
values
('R001', 'Single', 100, 'Available',25),
('R002', 'Double', 150, 'Booked',40),
('R003', 'Suite', 200, 'Available',60),
('R004', 'Single', 120, 'Booked',30),
('R005', 'Double', 160, 'Available',35);

insert into booking(customer_id, room_id, check_in_date, check_out_date, total_amount)
values
('C001', 'R001','2025-03-01','2025-03-05',400),
('C002', 'R002','2025-03-02','2025-03-06',600),
('C003', 'R003','2025-03-03','2025-03-07',1000),
('C004', 'R004','2025-03-04','2025-03-08',480),
('C005', 'R005','2025-03-05','2025-03-09',800),
('C006', 'R001','2025-03-06','2025-03-10',400),
('C007', 'R002','2025-03-07','2025-03-11',600),
('C008', 'R003','2025-03-08','2025-03-12',1000),
('C009', 'R004','2025-03-09','2025-03-13',480),
('C010', 'R005','2025-03-10','2025-03-14',800);

insert into payment(booking_id, payment_method, payment_date, payment_amount)
values
(1,'Cash','2025-03-05', 400),
(2,'Credit Card','2025-03-06', 600),
(3,'Bank Transfer','2025-03-07', 1000),
(4,'Cash','2025-03-08', 480),
(5,'Credit Card','2025-03-09', 800),
(6,'Bank Transfer','2025-03-10', 400),
(7,'Cash','2025-03-11', 600),
(8,'Credit Card','2025-03-12', 1000),
(9,'Bank Transfer','2025-03-13', 480),
(10,'Cash','2025-03-14', 800);


-- 3. Viết câu lệnh UPDATE để cập nhật lại total_amount trong
--     bảng Booking theo công thức: total_amount =
--     room_price * (số ngày lưu trú).
--  - Điều kiện:
--  - Chỉ cập nhật cho các phòng có trạng thái (room_status)
--     là "Booked".
--  - Chỉ cập nhật khi ngày nhận phòng (check_in_date) đã qua
--     (ví dụ: check_in_date < CURDATE()).
--  (Lưu ý: Thí sinh cần dùng JOIN để lấy room_price từ bảng Room
--     và dùng DATEDIFF để tính số ngày).

-- select * from booking;

    update booking b
    set total_amount = r.room_price *
                       (b.check_out_date - b.check_in_date)
    from room r
    where b.room_id = r.room_id
        and r.room_status = 'Booked'
        and b.check_in_date < current_date;

-- 4. Xóa dữ liệu (6 điểm) Viết câu lệnh DELETE để xóa các thanh
--     toán trong bảng Payment nếu:
--  - Phương thức thanh toán (payment_method) là "Cash".
--  - Và tổng tiền thanh toán (payment_amount) nhỏ hơn 500.

delete from payment
where payment_method = 'Cash'
  and payment_amount < 500;

-- 5.Lấy thông tin khách hàng gồm mã khách hàng, họ tên, email,
-- số điện thoại và địa chỉ được sắp xếp theo họ tên khách hàng tăng dần.

    select * from customer;

-- 6. Lấy thông tin các phòng khách sạn gồm mã phòng, loại phòng,
-- giá phòng và diện tích phòng, sắp xếp theo giá phòng giảm dần.

select room_id,room_type,room_price,room_area
from room order by room_price desc ;


-- 7.Lấy thông tin khách hàng và phòng khách sạn đã đặt, gồm mã khách hàng,
-- họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.

select c.customer_id, c.customer_full_name, b.room_id, b.check_in_date, b.check_out_date
from booking b join customer c on b.customer_id = c.customer_id;

-- 8.Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng,
-- gồm mã khách hàng, họ tên khách hàng, phương thức thanh toán và số tiền
-- thanh toán, sắp xếp theo số tiền thanh toán giảm dần.

select c.customer_id, c.customer_full_name, p.payment_method,
       sum(p.payment_amount) as total_pay
    from customer c
        join booking b on c.customer_id = b.customer_id
        join payment p on b.booking_id = p.booking_id
group by c.customer_id,c.customer_full_name, p.payment_method
order by total_pay desc;

-- 9. Lấy thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong
-- bảng Customer được sắp xếp theo tên khách hàng.

select c.customer_full_name from customer c
group by c.customer_full_name limit 3 offset 1;

-- 10.Lấy danh sách khách hàng đã đặt ít nhất 2 phòng và có
-- tổng số tiền thanh toán trên 1000, gồm mã khách hàng,
-- họ tên khách hàng và số lượng phòng đã đặt.

select c.customer_id, c.customer_full_name, count(distinct b.room_id) as total
    from customer c
    join booking b on c.customer_id = b.customer_id
    join payment p on b.booking_id = p.booking_id
group by c.customer_id, c.customer_full_name
having count(distinct b.room_id) >=2 and sum(p.payment_amount) > 1000;

-- select c.customer_id, c.customer_full_name, b.room_id
-- from customer c
--          join booking b on c.customer_id = b.customer_id
--          join payment p on b.booking_id = p.booking_id
-- group by c.customer_id, c.customer_full_name,b.room_id


-- 11. Lấy danh sách các phòng có tổng số tiền thanh toán dưới 1000 và có
-- ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và tổng
-- số tiền thanh toán.

select r.room_id, r.room_type, r.room_price, sum(p.payment_amount) as total
    from room r
    join  booking b on r.room_id = b.room_id
    join payment p on b.booking_id = p.booking_id
group by r.room_id, r.room_type, r.room_price
having sum(p.payment_amount) <1000
and count(distinct b.customer_id) <= 3;

-- 12. Lấy danh sách các khách hàng có tổng số tiền thanh toán lớn hơn 1000,
-- gồm mã khách hàng, họ tên khách hàng, mã phòng, tổng số tiền thanh toán.

select r.room_id, r.room_type, r.room_price, sum(p.payment_amount) as total
from room r
         join  booking b on r.room_id = b.room_id
         join payment p on b.booking_id = p.booking_id
group by r.room_id, r.room_type, r.room_price
having sum(p.payment_amount) > 1000;

-- 13.Lấy danh sách các khách hàng Mmã KH, Họ tên, Email, SĐT) có họ
-- tên chứa chữ "Minh" hoặc địa chỉ (address) ở "Hanoi". Sắp xếp kết quả
-- theo họ tên tăng dần.

select customer_id, customer_full_name, customer_email, customer_phone
    from customer c
where customer_full_name ILIKE '%Minh%' or customer_address ILIKE '%Hanoi%'
order by customer_full_name ASC ;

-- 14. Lấy danh sách tất cả các phòng (Mã phòng, Loại phòng, Giá),
-- sắp xếp theo giá phòng giảm dần. Hiển thị 5 phòng tiếp theo sau 5
-- phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang
-- có 5 phòng).


select room_id, room_type, room_price
    from room
order by  room_price desc
limit 5 offset 5;


-- 15. Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt,
-- với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-10.
-- Cần hiển thị các thông tin sau: Mã phòng, Loại phòng, Mã khách hàng,
-- họ tên khách hàng

create or replace view vw_booking
as
    select r.room_id, r.room_type,c.customer_id, c.customer_full_name
        from room r
        join booking b on r.room_id = b.room_id
        join customer c on b.customer_id = c.customer_id
where b.check_in_date < '2025-03-10';

-- 16.Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều
--     kiện diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau:
--     Mã khách hàng, Họ tên khách hàng, Mã phòng, Diện tích phòng

create or replace view vw_area as
select c.customer_id, c.customer_full_name, r.room_id, r.room_area
from customer c
join booking b on c.customer_id = b.customer_id
join room r on b.room_id = r.room_id
where r.room_area >30;


-- 17.Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu
-- mối khi chèn vào bảng Booking. Kiểm tra nếu ngày đặt phòng mà
-- sau ngày trả phòng thì thông báo lỗi với nội dung
-- “Ngày đặt phòng không thể sau ngày trả phòng được !” và
-- hủy thao tác chèn dữ liệu vào bảng.


create or replace function insert_booking()
returns trigger as
    $$
    begin
        if new.check_in_date > new.check_out_date then
            raise exception 'Ngày đặt phòng không thể sau ngày trả phòng được !';
        end if;
        return new;
    end;
    $$ language plpgsql;

-- drop trigger check_insert_booking on booking;

create trigger check_insert_booking
    before insert on booking
    for each row
    execute function insert_booking();
--
-- insert into booking (customer_id, room_id, check_in_date, check_out_date, total_amount)
-- values ('C001','R001','2026-04-15','2026-04-10',2000);



-- 18.Hãy tạo một trigger có tên là update_room_status_on_booking để
-- tự động cập nhật trạng thái phòng thành "Booked" khi một phòng
-- được đặt (khi có bản ghi được INSERT vào bảng Booking).

create or replace function update_room()
returns trigger as
    $$
    begin
        update room set room_status = 'Booked' where room_id = new.room_id;
        return new;
    end;
    $$ language plpgsql;

create trigger update_room_status_on_booking
    after insert on booking
    for each row
    execute function update_room();

insert into booking (customer_id, room_id, check_in_date, check_out_date, total_amount)
values
('C001', 'R001','2025-03-01', '2025-03-02',10000);

select * from room;

-- 19. Viết store procedure có tên add_customer để thêm mới
-- một khách hàng với đầy đủ các thông tin cần thiết.

create or replace procedure add_customer(
    id_in varchar(5),
    name_in varchar(100),
    email_in varchar(100),
    phone_in varchar(15),
    address_in varchar(255)
)
language plpgsql
as $$
    begin
        insert into customer(customer_id, customer_full_name,
                             customer_email, customer_phone,
                             customer_address)
        values
        (id_in,name_in,
         email_in,phone_in,
         address_in);
        EXCEPTION
        when others then
        raise;
    end;
    $$;


-- pass
-- call add_customer('C020','a','mail','012','hanoi');
-- Fail
-- call add_customer('C001','a','mail','012','hanoi');


-- 20. Hãy tạo một Stored Procedure  có tên là add_payment
-- để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.
-- Procedure này nhận các tham số đầu vào:
-- - p_booking_id: Mã đặt phòng (booking_id).
-- - p_payment_method: Phương thức thanh toán (payment_method).
-- - p_payment_amount: Số tiền thanh toán (payment_amount).
-- - p_payment_date: Ngày thanh toán (payment_date).

