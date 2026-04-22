use homework_ss7;

create table students(
	id 				int 			primary key,
    student_name	varchar(255)	not null,
    class_id		varchar(2) not null,
    score			float
    
    constraint chk_tx_score
    check (score >= 0 and score <= 10)
);

insert into students (id, student_name, class_id, score) 
values
	(1, 'Nguyen Van A', 'A1', 8),
	(2, 'Tran Thi B', 'A1', 9),
	(3, 'Le Van C', 'A2', 5),
	(4, 'Pham Thi D', 'A2', 6),
	(5, 'Hoang Van E', 'A3', 10);
    
-- Bước 1 - Lọc bằng WHERE:
-- Viết câu lệnh truy vấn tìm các học viên có điểm số (Score) lớn hơn điểm trung bình của toàn bộ học viên.
-- Sử dụng mệnh đề WHERE để thực hiện lọc trực tiếp trên từng bản ghi độc lập.
-- Lồng một hàm tính trung bình (AVG) vào bên trong truy vấn con đặt sau toán tử > để làm mức chuẩn đối chiếu trực tiếp khi lọc từng bản ghi.
select 
	id					as 'Mã Sinh Viên',
    student_name		as 'Tên Sinh Viên',
    score				as 'Điểm',
	(select				
		avg(score)
	from students)		as 'Điểm Trung Bình'
from students
where score > (select avg(score) from students);

-- Bước 2 - Lọc bằng HAVING:
-- Hãy tìm các lớp học (ClassId) có mức điểm trung bình của lớp đó cao hơn 120% so với điểm trung bình của toàn trường.
-- Thực hiện gom nhóm dữ liệu theo từng lớp bằng mệnh đề GROUP BY.
-- Sau đó, dùng mệnh đề HAVING thiết lập một bộ lọc dành riêng cho nhóm. 
-- Kết hợp với truy vấn con chứa phép nhân * 1.2 để đối chiếu và đưa ra kết quả cuối cùng
select
	class_id					as 'Tên Lớp',
    score						as 'Điểm Trung Bình của Lớp',
    (select
		avg(score)
	from students) * 1.2		as '120% Điểm Trung Bình Toàn Trường'
from students
group by class_id, score
having score > (select avg(score) from students) * 1.2;