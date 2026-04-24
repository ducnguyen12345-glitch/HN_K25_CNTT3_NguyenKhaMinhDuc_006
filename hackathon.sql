-- Phần 1: Tạo CSDL và các bảng
-- Tạo CSDL
create database hackathon;
use hackathon;

-- Tạo 4 bảng Users, Categories, Book, Borrows
create table Users(
	user_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null unique
);

create table Categories(
	category_id varchar(5) primary key,
    category_name varchar(100) not null unique
);

create table Books(
	book_id varchar(5) primary key,
    title varchar(100) not null unique,
    category_id varchar(5) not null,
    price decimal(10,2) not null,
    stock int not null,
    foreign key (category_id) references Categories(category_id)
);

create table Borrows(
	borrow_id int primary key auto_increment,
    user_id varchar(5) not null,
    book_id varchar(5) not null,
    status varchar(20) not null,
    borrow_date date not null,
    foreign key(user_id) references Users(user_id),
    foreign key(book_id) references Books(book_id),
    unique (user_id, book_id)
);

-- Chèn dữ liệu
insert into Users(user_id, full_name, email, phone)
values	('U01', 'Nguyễn Văn An', 'a@m.com', 0912345678),
		('U02', 'Trần Thị Bích', 'b@m.com', 0923456789),
        ('U03', 'Lê Hoàng Minh', 'mi@m.com', 0934567890),
        ('U04', 'Phạm Thu Hà', 'h@m.com', 0945678901),
        ('U05', 'Võ Quốc Huy', 'hu@gmail.com', 0956789012);
        
insert into Categories(category_id, category_name)
values 	('C01', 'IT'),
		('C02', 'Literature'),
        ('C03', 'Science'),
        ('C04', 'History');
        
insert into Books(book_id, title, category_id, price, stock)
values 	('B01', 'Clean Code', 'C01', 250000.00, 10),
		('B02', 'Design Pattern', 'C01', 300000.00, 5),
        ('B03', 'Tat Den', 'C02', 50000.00, 20),
        ('B04', 'Universe', 'C03', 150000.00, 8),
        ('B05', 'Sapiens', 'C04', 200000.00, 15);
        
insert into Borrows(borrow_id, user_id, book_id, status, borrow_date)
values 	(1, 'U01', 'B01', 'Borrowing', '2025-10-01'),
		(2, 'U02', 'B03', 'Returned', '2025-10-02'), 
        (3, 'U01', 'B02', 'Returned', '2025-10-03'), 
        (4, 'U04', 'B05', 'Lost', '2025-10-04'), 
        (5, 'U05', 'B01', 'Borrowing', '2025-10-05');
        
 -- Cập nhật stock sách 'Spaiens'
update Books
set stock = stock + 10 and price = price * 0.5
where title = 'Sapiens'; 

-- Cập nhật số điện thoại
update Users
set phone = '0999999999'
where user_id = 'U03';

-- Xóa bản ghi trạng thái 'Returned'
delete from Borrows
where status = 'Returned' and borrow_date < '2025-10-03';  
       
-- Phần 2: Truy vấn cơ bản
select book_id, title, price
from Books
where price between 100000.00 and 250000.00;

select full_name, email
from Users
where full_name like ('Nguyen%'); -- Bắt đầu bằng 'Nguyen'

select borrow_id, user_id, borrow_date
from Borrows
order by borrow_date desc;

select *
from Books 
order by price desc
limit 3;

select title, stock
from Books
limit 2 -- Giới hạn 2 giá trị
offset 2; -- Bỏ qua 2 giá trị

-- Phần 3: Truy vấn Dữ liệu nâng cao
select bo.borrow_id, u.full_name, b.title, bo.borrow_date
from Borrows bo
join Users u on bo.user_id = u.user_id
join Books b on bo.book_id = b.book_id
where status = 'Borrowing';

select c.category_id, c.category_name, b.title
from Books b 
left join Categories c
 on b.category_id = c.category_id;
 
 select status, count(*) as Total_Borrows -- Đếm lượt mượn sách cho mỗi trạng thái
 from Borrows
 group by status; -- Nhóm bằng trạng thái
 
 select u.full_name
 from Users u
 join Borrows bo on bo.user_id = u.user_id
 group by u.user_id  -- Nhóm người dùng
 having count(u.user_id) >= 2; -- Kiểm tra người dùng có mượn trên 2 lần chưa 
 
 select book_id, title, price
 from Books
 where price < (
	select avg(price) -- Lấy giá đền bù trung bình của cả thư viện
    from Books
 );  
 
 select distinct u.full_name, u.phone
 from Borrows bo
 join Users u on bo.user_id = u.user_id
 join Books b on bo.book_id = b.book_id
 where b.title = 'Clean Code';
 
 