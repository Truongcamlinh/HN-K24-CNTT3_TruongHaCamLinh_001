DROP DATABASE hospital_management;
-- PHẦN 1: TẠO CSDL VÀ CÁC BẢNG
CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

-- Bảng Patients
CREATE TABLE Patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL
);

-- Bảng Doctors 
CREATE TABLE Doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(50) NOT NULL,
    years_of_experience INT CHECK (years_of_experience >= 0),
    consultation_fee DECIMAL(10, 2) NOT NULL CHECK (consultation_fee >= 0)
);

-- Bảng Appointments
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(10),
    doctor_id VARCHAR(10),
    appointment_date TIMESTAMP NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled'),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Bảng Payment
CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT UNIQUE,
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- Dữ liệu bảng Patients
INSERT INTO Patients (patient_id, full_name, dob, gender, phone, address) VALUES
('P001', 'Nguyen Van An', '1995-03-15', 'Male', '0912345678', 'Hanoi, Vietnam'),
('P002', 'Tran Thi Binh', '1998-07-22', 'Female', '0923456789', 'Ho Chi Minh, Vietnam'),
('P003', 'Le Minh Chau', '2000-12-05', 'Other', '0934567890', 'Da Nang, Vietnam'),
('P004', 'Pham Hoang Duc', '1987-09-10', 'Male', '0945678901', 'Can Tho, Vietnam'),
('P005', 'Vu Thi Hoa', '1992-01-28', 'Female', '0956789012', 'Hai Phong, Vietnam');

-- Dữ liệu bảng Doctors
INSERT INTO Doctors (doctor_id, full_name, specialization, years_of_experience, consultation_fee) VALUES
('D001', 'Nguyen Van Minh', 'Nội', 10, 500.00),
('D002', 'Tran Thi Lan', 'Ngoại', 15, 700.00),
('D003', 'Le Hoang Nam', 'Nhi', 8, 400.00),
('D004', 'Pham Quang Huy', 'Tim mạch', 20, 900.00),
('D005', 'Vu Thi Mai', 'Da liễu', 5, 350.00),
('D006', 'Nguyen Thanh Tung', 'Thần kinh', 12, 800.00),
('D007', 'Do Minh Khoa', 'Chấn thương', 7, 450.00),
('D008', 'Bui Ngoc Anh', 'Sản khoa', 18, 850.00);

-- Dữ liệu  bảng Appointments
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 'P001', 'D001', '2025-03-01 08:00:00', 'Completed'),
(2, 'P002', 'D002', '2025-03-01 09:30:00', 'Completed'),
(3, 'P003', 'D003', '2025-03-02 10:00:00', 'Scheduled'),
(4, 'P004', 'D004', '2025-03-02 14:00:00', 'Completed'),
(5, 'P005', 'D005', '2025-03-03 15:30:00', 'Cancelled');

-- Dữ liệu bảng Payment
INSERT INTO Payment (payment_id, appointment_id, payment_method, payment_date, amount) VALUES
(1, 1, 'Cash', '2025-03-01 08:45:00', 500.00),
(2, 2, 'Credit Card', '2025-03-01 10:00:00', 700.00),
(3, 4, 'Bank Transfer', '2025-03-02 15:00:00', 900.00),
(4, 3, 'Credit Card', '2025-03-04 11:00:00', 700.00),
(5, 5, 'Cash', '2025-03-05 14:00:00', 850.00); 


-- Thay đổi số điện thoại của bệnh nhân có patient_id = 'P003' thành "0999888777"
UPDATE Patients 
	SET phone = '0999888777' 
	WHERE patient_id = 'P003';

-- Cập nhật years_of_experience tăng thêm 1 và tăng consultation_fee lên 20% cho bác sĩ D001
UPDATE Doctors 
	SET years_of_experience = years_of_experience + 1,
		consultation_fee = consultation_fee * 1.20
	WHERE doctor_id = 'D001';

-- Xóa tất cả các bản ghi trong bảng Appointments có trạng thái là "Cancelled" và lịch khám trước ngày "2025-03-01"
DELETE FROM Appointments 
	WHERE status = 'Cancelled' 
	AND appointment_date < '2025-03-01';



-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN
-- Liệt kê danh sách các bác sĩ có số năm kinh nghiệm trên 5 năm
SELECT doctor_id, full_name, specialization 
	FROM Doctors 
	WHERE years_of_experience > 5;

-- Lấy thông tin bệnh nhân có tên chứa từ khóa "Nguyen"
SELECT patient_id, full_name, phone 
	FROM Patients 
	WHERE full_name LIKE '%Nguyen%';

-- Hiển thị danh sách tất cả các lịch hẹn, sắp xếp theo ngày khám tăng dần
SELECT appointment_id, appointment_date, status 
	FROM Appointments 
	ORDER BY appointment_date ASC;

-- Lấy thông tin 3 bản ghi đầu tiên có phương thức thanh toán là 'Cash'
SELECT payment_id, appointment_id
	FROM Payment 
	WHERE payment_method = 'Cash' 
	LIMIT 3;

-- Hiển thị thông tin bác sĩ, bỏ qua 1 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo
SELECT doctor_id, full_name 
	FROM Doctors 
	LIMIT 3 OFFSET 1;



-- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO
-- Hiển thị danh sách lịch hẹn với tên bệnh nhân và tên bác sĩ Chỉ lấy những lịch hẹn có trạng thái là 'Completed'
SELECT 
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    a.status
	FROM Appointments a
	INNER JOIN Patients p ON a.patient_id = p.patient_id
	INNER JOIN Doctors d ON a.doctor_id = d.doctor_id
	WHERE a.status = 'Completed';

-- Liệt kê tất cả các bác sĩ và appointment_id tương ứng bao gồm cả những bác sĩ chưa từng được đặt lịch khám
SELECT 
    d.doctor_id,
    d.full_name,
    a.appointment_id
	FROM Doctors d
	LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id;

-- Tính tổng doanh thu theo từng phương thức thanh toán
SELECT 
    payment_method,
    SUM(amount) AS Total_Revenue
	FROM Payment
	GROUP BY payment_method;

-- Thống kê số lượng lịch hẹn của mỗi bác sĩ Chỉ hiện những bác sĩ có từ 2 lịch hẹn trở lên
SELECT 
    d.doctor_id,
    d.full_name,
    COUNT(a.appointment_id) AS Total_Appointments
	FROM Doctors d
	INNER JOIN Appointments a ON d.doctor_id = a.doctor_id
	GROUP BY d.doctor_id, d.full_name
	HAVING COUNT(a.appointment_id) >= 2;

-- Lấy thông tin bác sĩ có phí khám cao hơn phí khám trung bình
SELECT 
    doctor_id,
    full_name,
    consultation_fee
	FROM Doctors
	WHERE consultation_fee > (SELECT AVG(consultation_fee) FROM Doctors);

-- Hiển thị thông tin bệnh nhân đã từng khám tại chuyên khoa 'Tim mạch'
SELECT DISTINCT
    p.patient_id,
    p.full_name
	FROM Patients p
	INNER JOIN Appointments a ON p.patient_id = a.patient_id
	INNER JOIN Doctors d ON a.doctor_id = d.doctor_id
	WHERE d.specialization = 'Tim mạch';

-- Hiển thị thông tin tổng hợp lịch hẹn với thanh toán
SELECT 
    a.appointment_id,
    p.full_name AS patient_name,
    d.full_name AS doctor_name,
    pm.payment_method,
    pm.amount
	FROM Appointments a
	INNER JOIN Patients p ON a.patient_id = p.patient_id
	INNER JOIN Doctors d ON a.doctor_id = d.doctor_id
	LEFT JOIN Payment pm ON a.appointment_id = pm.appointment_id;
