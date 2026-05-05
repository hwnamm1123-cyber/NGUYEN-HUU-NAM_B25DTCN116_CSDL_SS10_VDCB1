create table patients (
	patients_id int primary key,
    full_name varchar(100),
    age int,
    room_number int,
    hiv_status varchar(50),
    Mental_Health_History varchar(255)
);

insert into patients values 
(1, 'Nguyen Van A', 30, 101, 'Negative', 'None'),
(2, 'Tran Thi B', 45, 102, 'Positive', 'Anxiety'),
(3, 'Le Van C', 25, 103, 'Negative', 'Depression');

-- tao view bao mat
create view Reception_Patient_View as
select patients_id, full_name, age, room_number -- chỉ chọn 4 cột cần thiết hiển thị
from patients
where age > 0
with check option;

-- chạy thử
select * from Reception_Patient_View;

-- cập nhật tuổi hợp lệ
update Reception_Patient_View
set age = 21 
where patients_id = 1;

-- kiểm tra lại 
select * from Reception_Patient_View where patients_id = 1;

-- cập nhật tuôỉ không hợp lệ 
update Reception_Patient_View
set age = -20
where  patients_id = 2;
