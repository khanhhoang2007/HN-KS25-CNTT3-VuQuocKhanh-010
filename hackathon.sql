create database de010;
use de010;
-- câu 1: tạo 4 bảng
create table movies(
	movie_id varchar(5) primary key not null,
    title varchar(100) unique,
	duration int not null,
    category varchar(50)
);
create table showtimes(
	show_id varchar(5) primary key not null,
	movie_id varchar(5) not null,
	room_name varchar(50) not null,
    start_time datetime not null,
    ticket_price decimal(10,2) not null,
    foreign key (movie_id) references movies(movie_id)
);
create table customers(
	customer_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
	phone  varchar(15) not null unique
);
create table tickets(
	ticket_id int primary key auto_increment not null,
    show_id varchar(5) not null unique,
    customer_id varchar(5) not null,
    seat_number varchar(10) not null unique,
    ticket_status varchar(20) not null,
    foreign key (show_id) references showtimes(show_id),
    foreign key (customer_id) references customers(customer_id)
);

-- câu 2: chèn dữ liệu
insert into movies(movie_id, title, duration, category) 
values	('M01','Avatar 2',190,'Hành động'),
		('M02','Joker',120,'Tâm lý'),
        ('M03','Toy Story 4',100,'Hoạt hình'),
        ('M04','Interstellar',169,'Khoa học');
        
insert into showtimes(show_id,movie_id,room_name,start_time,ticket_price) 
values	('S01','M01','Cinema 01','2025-10-01 19:00:00',120000),
		('S02','M02','Cinema 02','2025-10-01 20:00:00',90000),    
		('S03','M03','Cinema 03','2025-10-02 09:00:00',80000),    
		('S04','M04','Cinema 04','2025-10-02 14:00:00',150000);
        
insert into customers(customer_id,full_name,email,phone) 
values	('C01','Nguyễn Văn An','an.nv@gmail.com',091111111),
		('C02','Nguyễn Thị Mai','mai.nt@gmail.com',092222222),
		('C03','Trần Quang Hải','hai.tq@gmail.com',093333333);
        
insert into tickets(show_id,customer_id,seat_number,ticket_status)
values ('S01','C01','A01','Booked'),
		('S02','C02','B05','Booked'),
		('S03','C03','A02','Cancelled'),
		('S04','C04','C10','Booked'),
        ('S05','C05','D01','Booked');
 
-- câu 3: tăng giá vé của suất chiếu S01
update showtimes
set ticket_price = ticket_price + 12000
where show_id = 'S01';

-- câu 4: cập nhật sđt của khách hàng Nguyễn Văn An
update customers
set phone = 098888888
where customer_id = 'C01';

-- câu 5: xóa tất cả các vé trong bảng tickets có trạng thái 'cancelled'
delete from tickets
where ticket_status = 'cancelled';

-- câu 6: liệt kê danh sách các phim có thời lượng trên 120 phút
select *
from movies
where duration > 120;

-- câu 7: lấy thông tin ( tên và email) của khách hàng có chứa từ 'Mai'
select 
	full_name,
    email
from customers
where full_name like '%Mai%';
 
-- câu 8: Hiển thị danh sách các suất chiếu gồm show_id,
--  room_name, start_time, sắp xếp start_time giảm dần
select
	show_id,
	room_name,
    start_time
from showtimes
order by start_time desc;

-- câu 9: lấy ra 3 suất chiếu có vé cao nhất
select *
from showtimes
order by ticket_price desc
limit 3;

-- câu 10: hiển thị title, duration từ bảng movies,bỏ qua 1 phim
--  đầu và lấy tiếp 2 phim tiếp theo
select
	title,
    duration
from movies
limit 2
offset 1;

-- câu 15: lấy thông tin các suất chiếu (show_id, room_name, ticket_price)
-- có giá vé thấp hơn giá vé trung bình của tất cả các suất chiếu 
select 
	show_id,
    room_name,
    ticket_price
from showtimes
where ticket_price < avg(ticket_price);
 


