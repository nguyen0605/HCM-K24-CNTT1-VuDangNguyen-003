CREATE DATABASE hackathon;
USE hackathon;

-- Bảng: Department (Phòng ban)
CREATE TABLE Department(
	department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL
);

-- Bảng Employee (Nhân viên)
CREATE TABLE Employee (
	employee_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    department_id VARCHAR(10) NOT NULL,
    
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Bảng Project (Dự án)
CREATE TABLE Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    budget DECIMAL(15, 2) NOT NULL,
	status ENUM('Active', 'Completed', 'Pending') DEFAULT 'Pending' NOT NULL
);

-- Bảng Assignment (Phân công dự án)
CREATE TABLE Assignment(
	assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(10) NOT NULL,
    project_id INT NOT NULL,
    role ENUM('Manager', 'Developer', 'Tester') DEFAULT 'Manager' NOT NULL ,
    bonus_amount DECIMAL(10, 2) 
);

-- Insert Department
INSERT INTO Department (department_id, department_name, location) VALUES
('D001', 'Information Technology', 'Floor 4, Building A'),
('D002', 'Human Resources', 'Floor 2, Building B'),
('D003', 'Finance & Accounting', 'Floor 3, Building A'),
('D004', 'Marketing & Sales', 'Floor 5, Building C'),
('D005', 'Research & Development', 'Floor 6, Building D');

-- Insert Employee
INSERT INTO Employee (employee_id, full_name, email, phone_number, hire_date, department_id) VALUES
('E001', 'Nguyen Minh Anh', 'anh.nm@company.com', '0912345678', '2022-01-15', 'D001'),
('E002', 'Tran Thi Thanh', 'thanh.tt@company.com', '0923456789', '2021-05-20', 'D002'),
('E003', 'Pham Hoang Nam', 'nam.ph@company.com', '0934567890', '2023-03-10', 'D001'),
('E004', 'Le Thu Thao', 'thao.lt@company.com', '0945678901', '2020-11-25', 'D003'),
('E005', 'Vu Duc Cuong', 'cuong.vd@company.com', '0956789012', '2024-02-01', 'D005');

-- Insert Project
INSERT INTO Project (project_id, project_name, budget, status) VALUES
(1, 'ERP System Upgrade', 500000.00, 'Active'),
(2, 'Mobile App Launch', 250000.00, 'Pending'),
(3, 'Annual Financial Audit', 100000.00, 'Completed'),
(4, 'Market Expansion Asia', 800000.00, 'Active'),
(5, 'AI Research Pilot', 150000.00, 'Pending');

-- Insert Assignment
INSERT INTO Assignment (assignment_id, employee_id, project_id, role, bonus_amount) VALUES 
(1, 'E001', 1, 'Manager', 2000.00),
(2, 'E003', 1, 'Developer', 1700.00),
(3, 'E002', 4, 'Developer', 1500.00),
(4, 'E004', 3, 'Tester', 1200.00),
(5, 'E005', 5, 'Tester', 1000.00);

-- 3. Thay đổi địa chỉ (location) của phòng ban có mã department_id = 'D003' thành "Landmark Tower, HCM City".
UPDATE Department 
SET location = 'Landmark Tower, HCM City'
WHERE department_id = 'D003';

-- 4. Dự án có mã project_id = 1 được phê duyệt tăng ngân sách. Hãy cập nhật budget tăng thêm 20% và chuyển trạng thái status thành 'Active'.
UPDATE Project 
SET budget = budget /100 * 120,
	status = 'Active'
WHERE project_id = 1;

-- 5. Xóa tất cả các bản ghi trong bảng assignment của những nhân viên có mức phụ cấp (bonus_amount) nhỏ hơn 1200 và thuộc các dự án đã có trạng thái status là 'Completed'.
DELETE a
FROM Assignment a 
INNER JOIN Project p ON p.project_id = a.project_id
WHERE p.status = 'Completed' AND a.bonus_amount < 1200;

-- 6. Liệt kê project_id, project_name của các dự án có ngân sách (budget) lớn hơn 300,000 và đang ở trạng thái 'Active'.
SELECT project_id, project_name
FROM Project
WHERE budget > 300000 AND status = 'Active';

-- 7. Lấy thông tin full_name, email, phone_number của các nhân viên mà trong họ tên có chứa từ khóa 'Anh'.
SELECT full_name, email, phone_number
FROM Employee
WHERE full_name LIKE '% Anh%';

-- 8. Hiển thị employee_id, full_name, hire_date. Kết quả được sắp xếp theo ngày vào làm (hire_date) giảm dần (người mới vào làm nhất hiện lên đầu).
SELECT employee_id, full_name, hire_date 
FROM Employee
ORDER BY hire_date DESC;

-- 9. Lấy thông tin 3 nhân viên đầu tiên có ngày vào làm sớm nhất trong công ty.
SELECT * 
FROM Employee
ORDER BY hire_date ASC
LIMIT 3;

-- 10. Hiển thị mã và tên nhân viên, bỏ qua 2 bản ghi đầu tiên và lấy 2 bản ghi tiếp theo (thực hiện phân trang dữ liệu).
SELECT employee_id, full_name
FROM Employee
LIMIT 2 OFFSET 2;

-- 11. Hiển thị danh sách gồm: employee_id, full_name và department_name (tên phòng ban tương ứng của nhân viên đó).
SELECT e.employee_id, e.full_name, d.department_name
FROM Employee e
JOIN Department d ON  d.department_id = e.department_id
GROUP BY e.employee_id, e.full_name;

-- 12. Liệt kê tất cả các phòng ban trong hệ thống và mã nhân viên thuộc phòng đó. Kết quả phải bao gồm cả những phòng ban hiện chưa có nhân viên nào.
SELECT d.department_id, d.department_name, e.employee_id
FROM Department d
JOIN Employee e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name, e.employee_id;

-- 13. Tính tổng ngân sách (SUM(budget)) của các dự án theo từng trạng thái (status).
SELECT status, SUM(budget) AS total_spent_by_status
FROM Project
GROUP BY status;

-- 14. Thống kê số lượng dự án mà mỗi nhân viên đang tham gia. Chỉ hiển thị những nhân viên tham gia từ 2 dự án trở lên.
SELECT e.employee_id, e.full_name, COUNT(a.project_id) AS total_project
FROM Employee e
JOIN Assignment a ON e.employee_id = a.employee_id
GROUP BY e.employee_id, e.full_name 
HAVING COUNT(a.project_id) >= 2;

-- 15. Lấy thông tin chi tiết các dự án (project_id, project_name, budget) có mức ngân sách cao hơn mức ngân sách trung bình của tất cả dự án trong công ty.
SELECT project_id, project_name, budget
FROM Project
WHERE budget > (
	SELECT avg(budget) AS Average_budget
    FROM Project
);

-- 16. Hiển thị full_name và email của những nhân viên đang tham gia vào dự án có tên là 'ERP System Upgrade'.
SELECT e.full_name, e.email
FROM Assignment a
JOIN Project p ON p.project_id = a.project_id
JOIN Employee e ON e.employee_id = a.employee_id
WHERE p.project_name = 'ERP System Upgrade'
GROUP BY e.full_name, e.email;

-- 17. Hiển thị một bảng báo cáo gồm: full_name (nhân viên), department_name (tên phòng), project_name (tên dự án tham gia), role (vai trò trong dự án) và bonus_amount (tiền thưởng).
SELECT full_name, department_name, project_name, role, bonus_amount 
FROM Assignment a
JOIN Employee e ON e.employee_id = a.employee_id
JOIN Project p ON p.project_id = a.project_id
JOIN Department d ON d.department_id = e.department_id
GROUP BY full_name, department_name, project_name, role, bonus_amount;