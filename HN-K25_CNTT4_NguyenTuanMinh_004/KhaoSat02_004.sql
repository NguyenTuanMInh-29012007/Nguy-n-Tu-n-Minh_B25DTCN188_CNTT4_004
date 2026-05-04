CREATE DATABASE KhaoSat02;
USE KhaoSat02;

CREATE TABLE Majors(
	major_id varchar(5) primary key,
    major_name varchar(150) not null,
    department varchar(100) not null,
    duration_years int not null check(duration_years>= 0),
    tuition_fee DECIMAL(15,2) check(tuition_fee>0),
    status varchar(20) not null default 'Active'
);

CREATE TABLE Candidates(
	candidate_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    hometown varchar(100) not null,
    birth_year int 
);


CREATE TABLE Applications(
	app_id int primary key not null auto_increment,
    candidate_id varchar(5) not null,
    foreign key(candidate_id) references Candidates(candidate_id),
    major_id varchar(5) not null,
    foreign key(major_id) references Majors(major_id),
    apply_date DATE not null,
    priority_score DECIMAL(4,2) 
);

CREATE TABLE Admissions(
	admission_id int primary key auto_increment,
    app_id int not null,
    foreign key(app_id) references Applications(app_id),
    total_score DECIMAL(4,2) not null CHECK(total_score >= 0),
    result varchar(50) not null
);

INSERT INTO Majors(major_id, major_name, department, duration_years, tuition_fee, status)
VALUES
('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000, 'Active'),
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000, 'Active'),
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000, 'Full'),
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000, 'Active'),
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000, 'Active');

INSERT INTO Candidates(candidate_id, full_name, email, phone, hometown, birth_year)
VALUES
('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006),
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006),
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005),
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006),
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

INSERT INTO Applications(app_id, candidate_id, major_id, apply_date, priority_score)
VALUES
(1, 'C01', 'M01', '2025-11-10', 0.50),
(2, 'C03', 'M05', '2025-11-12', 0.00),
(3, 'C05', 'M01', '2025-11-15', 1.00),
(4, 'C02', 'M02', '2025-12-01', 0.00),
(5, 'C01', 'M05', '2025-12-05', 0.50),
(6, 'C04', 'M03', '2025-12-10', 0.00);


INSERT INTO Admissions(admission_id, app_id, total_score, result)
VALUES
(1, 1, 27.50, 'Admitted'),
(2, 2, 24.00, 'Pending'),
(3, 3, 29.00, 'Admitted');


-- Phần 2
-- 1. cập nhật hometown 'C02' thành 'Quảng Nam'
UPDATE Candidates
SET hometown = 'Quảng Nam'
WHERE candidate_id = 'C02';

-- 2.Giảm học phó 10% cho ngành 'Ngoại ngữ'
UPDATE Majors
SET tuition_fee = tuition_fee * 0.9
WHERE department = 'Ngoại ngữ';

-- 3.Xóa các kết quả xét tuyển (Admissions) có trạng thái là 'Rejected'
DELETE FROM Admissions
WHERE result = 'Rejected';

-- 4.Cập nhật status của các ngành có học phí trên 40,000,000 thành 'Full'
UPDATE Majors
SET status = 'Full'
WHERE tuition_fee > 40000000;

-- 5.Cập nhật priority_score thành 0 cho tất cả hồ sơ nộp trong tháng 11/2025 mà điểm ưu tiên đang để trống (NULL)
UPDATE Applications
SET priority_score = 0
WHERE (apply_date LIKE '2025-11-%') and (priority_score is NULL);


-- Phần 3
-- Cơ bản
-- 1.Liệt kê các ngành học có học phí từ 20,000,000 đến 30,000,000 VNĐ
SELECT * FROM Majors
WHERE tuition_fee BETWEEN 20000000 and 30000000;

-- 2.Lấy full_name, email của thí sinh có họ 'Nguyễn'
SELECT full_name, email
FROM Candidates
WHERE full_name LIKE 'Nguyễn %';

-- 3.Hiển thị major_name, department, sắp xếp theo tuition_fee giảm dần
SELECT major_name, department, tuition_fee
FROM Majors
ORDER BY tuition_fee DESC;

-- 4.Lấy ra 3 thí sinh có năm sinh (birth_year) nhỏ nhất (lớn tuổi nhất)
SELECT * FROM Candidates
ORDER BY birth_year
LIMIT 3;

-- 5.Hiển thị danh sách hồ sơ đăng ký (Applications) nộp trong tháng 11/2025
SELECT * FROM Applications
WHERE apply_date LIKE '2025-11-%';

-- 6.Tìm ngành học có tên bắt đầu bằng 'Công nghệ' hoặc kết thúc bằng 'Anh'
SELECT * FROM Majors
WHERE (major_name LIKE 'Công nghệ %') or (major_name LIKE '% Anh');

-- 7.Lấy thông tin hồ sơ có điểm ưu tiên nằm trong khoảng từ 0.25 đến 0.75
SELECT * FROM Applications
WHERE priority_score BETWEEN 0.25 and 0.75;

-- 8.Sắp xếp danh sách thí sinh theo quê quán (hometown) từ A-Z
SELECT * FROM Candidates
ORDER BY hometown;


-- Phần 3: Nâng Cao
-- 1.Hiển thị app_id, full_name (thí sinh), major_name (ngành), apply_date của các thí sinh quê ở 'Hà Nội'
SELECT a.app_id, c.full_name , m.major_name , a.apply_date
FROM Applications a
JOIN Candidates c ON c.candidate_id = a.candidate_id
JOIN Majors m ON m.major_id = a.major_id
WHERE hometown = 'Hà Nội';

-- 2.Thống kê mỗi khoa (department) hiện có bao nhiêu ngành đào tạo
SELECT department , COUNT(department) as 'Số lượng'
FROM Majors
GROUP BY department;

-- 3.Liệt kê tên ngành học và tổng số hồ sơ đã đăng ký vào ngành đó (hiển thị cả ngành chưa có hồ sơ).
SELECT m.department, COUNT(a.major_id) as 'Số lượng hồ sơ'
FROM Applications a 
RIGHT JOIN Majors m ON m.major_id = a.major_id
GROUP BY m.department;

-- 4.Tìm các ngành học chưa từng có thí sinh nào đăng ký.
SELECT major_id ,major_name, department 
FROM Majors
WHERE major_id NOT IN (
	SELECT major_id 
    FROM Applications
);

-- 5.Tính tổng học phí dự kiến thu được từ những thí sinh đã trúng tuyển (Admitted) theo từng ngành.
SELECT m.major_name, m.department, SUM(m.tuition_fee) as 'Tổng học phí'
FROM Majors m
JOIN Applications a ON a.major_id = m.major_id
JOIN Admissions ad ON ad.app_id = a.app_id
WHERE ad.result = 'Admitted'
GROUP BY m.department, m.major_name;

-- 6.Hiển thị tên các thí sinh đã nộp hồ sơ vào từ 2 ngành học khác nhau trở lên
SELECT c.full_name, COUNT(a.candidate_id) as 'Số hồ sơ'
FROM Candidates c
JOIN Applications a ON c.candidate_id = a.candidate_id
GROUP BY a.candidate_id, c.full_name
HAVING COUNT(a.candidate_id) >= 2;

-- 7.Tìm ngành học có mức học phí cao nhất trong hệ thống
SELECT * FROM Majors
ORDER BY tuition_fee DESC
LIMIT 1;

-- 8.Liệt kê thông tin các thí sinh sinh năm 2006 đã trúng tuyển vào khoa 'CNTT'
SELECT distinct c.Full_name, c.birth_year , m.department
FROM Candidates c
JOIN Applications a ON a.candidate_id = c.candidate_id
JOIN Majors m ON m.major_id = a.major_id
JOIN Admissions ad ON ad.app_id = a.app_id
WHERE c.birth_year = 2006 and  m.department = 'CNTT' and result = 'Admitted';
