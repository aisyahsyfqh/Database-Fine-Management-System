INSERT INTO UMT_User (user_ID, full_name, email, phone_number, user_status) VALUES
('S001', 'Siti Aisyah binti Ahmad', 'aisyah@gmail.com', '0123456789', 'Student'),
('S002', 'Ahmad Zaki bin Mohd Razak', 'ahmad@gmail.com', '0198765432', 'Student'),
('E001', 'Siti Nur Aisyah binti Hamzah', 'siti@gmail.com', '0171234567', 'Staff'),
('S003', 'Fadhil Rosli bin Ismail', 'fadhil@gmail.com', '0119876543', 'Student'),
('E002', 'Nurul Huda binti Hassan', 'nurul@gmail.com', '0162345678', 'Staff'),
('E003', 'Lim Wei Jian', 'weijian@gmail.com', '0183456789', 'Staff'),
('S004', 'Tan Mei Ling', 'meiling@gmail.com', '0134567890', 'Student'),
('S005', 'Arjun Kumar a/l Ramasamy', 'arjun@gmail.com', '0145678901', 'Student');

INSERT INTO Security_Personnel (personnel_ID, personnel_name, personnel_email, personnel_phoneNo) VALUES
('SC001', 'Encik Rahman Abdul Aziz', 'rahman@umt.edu.my', '0191112233'),
('SC002', 'Puan Lina Hassan', 'lina@umt.edu.my', '0192223344'),
('SC003', 'Encik Farid Zainal', 'farid@umt.edu.my', '0193334455');

INSERT INTO Fine (fine_ID, user_ID, personnel_ID, fine_description, fine_date, fine_time, fine_status) VALUES
('F001', 'S001', 'SC001', 'Late Parking', '2026-01-02', '09:00:00', 'Unpaid'),
('F002', 'S002', 'SC002', 'No ID Card', '2026-01-03', '10:30:00', 'Paid'),
('F003', 'E001', 'SC003', 'Unauthorized Area Access', '2026-01-04', '14:00:00', 'Unpaid'),
('F004', 'S003', 'SC001', 'Smoking in Campus', '2026-01-05', '11:15:00', 'Unpaid'),
('F005', 'E002', 'SC002', 'Failure to Display Staff Pass', '2026-01-06', '16:45:00', 'Paid'),
('F006', 'E003', 'SC003', 'Illegal Parking', '2026-01-07', '08:40:00', 'Unpaid'),
('F007', 'S004', 'SC001', 'No Vehicle Sticker', '2026-01-08', '13:20:00', 'Paid'),
('F008', 'S005', 'SC002', 'Littering', '2026-01-09', '15:10:00', 'Unpaid');

INSERT INTO Payment (payment_ID, fine_ID, payment_amount, payment_date, receipt_number) VALUES
(201, 'F002', 20.00, '2026-01-03', 7001), 
(202, 'F005', 10.00, '2026-01-06', 7002), 
(203, 'F007', 25.00, '2026-01-08', 7003),  
(204, 'F001', 50.00, NULL, 7004),          
(205, 'F003', 15.00, NULL, 7005),          
(206, 'F006', 35.00, NULL, 7006),         
(207, 'F004', 28.00, NULL, 7007),          
(208, 'F008', 40.00, NULL, 7008);    

INSERT INTO Report (report_ID, report_type, generated_date, total_fines, pending_fines) VALUES
('101', 'Daily', '2026-01-02', 20, 2),
('102', 'Daily', '2026-01-03', 12, 4),
('103', 'Weekly', '2026-01-09', 58, 20),
('104', 'Monthly', '2026-01-31', 225, 114),
('105', 'User Summary', '2026-01-31', 1550, 720);

