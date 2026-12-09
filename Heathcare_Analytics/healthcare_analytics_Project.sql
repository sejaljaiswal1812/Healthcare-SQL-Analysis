-- ============================================================
-- Healthcare Analytics : Healthcare_Analytics database (MySQL 8.x)
-- File: healthcare_analytics_dataset.sql
-- Creates the database, 5 tables and sample data.
-- Currency: INR. Period covered: Jan 2025 - Oct 2026.
-- Note: appointments after 07-Oct-2026 are 'Scheduled'.
-- ============================================================

DROP DATABASE IF EXISTS Healthcare_Analytics;
CREATE DATABASE Healthcare_Analytics CHARACTER SET utf8mb4;
USE Healthcare_Analytics;

CREATE TABLE patients (
    patient_id        INT PRIMARY KEY AUTO_INCREMENT,
    patient_name      VARCHAR(100) NOT NULL,
    gender            VARCHAR(10),
    date_of_birth     DATE,
    city              VARCHAR(50),
    registration_date DATE
);

CREATE TABLE doctors (
    doctor_id        INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name      VARCHAR(100) NOT NULL,
    specialization   VARCHAR(50),
    experience_years INT
);

CREATE TABLE appointments (
    appointment_id   INT PRIMARY KEY AUTO_INCREMENT,
    patient_id       INT NOT NULL,
    doctor_id        INT NOT NULL,
    appointment_date DATE,
    status           VARCHAR(20) COMMENT 'Completed / Cancelled / No-Show / Scheduled',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id)
);

CREATE TABLE diagnoses (
    diagnosis_id   INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT NOT NULL,
    diagnosis_name VARCHAR(100),
    severity       VARCHAR(20) COMMENT 'Mild / Moderate / Severe',
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

CREATE TABLE billing (
    bill_id        INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT NOT NULL,
    amount         DECIMAL(10,2),
    payment_status VARCHAR(20) COMMENT 'Paid / Pending / Overdue',
    payment_date   DATE COMMENT 'NULL until the bill is paid',
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- ---------------- DATA ----------------
INSERT INTO patients (patient_id, patient_name, gender, date_of_birth, city, registration_date) VALUES
(1, 'Tanvi Das', 'Female', '1976-10-20', 'Chennai', '2026-01-22'),
(2, 'Anjali Bose', 'Female', '1977-09-09', 'Hyderabad', '2025-05-23'),
(3, 'Siddharth Iyer', 'Male', '1998-12-30', 'Ahmedabad', '2025-05-26'),
(4, 'Kavya Singh', 'Female', '2001-08-17', 'Hyderabad', '2026-01-05'),
(5, 'Diya Joshi', 'Female', '1958-01-06', 'Chennai', '2025-08-16'),
(6, 'Aadhya Das', 'Female', '1970-01-16', 'Lucknow', '2025-02-27'),
(7, 'Sara Sharma', 'Female', '1971-11-01', 'Chennai', '2025-03-25'),
(8, 'Omkar Joshi', 'Male', '1976-11-02', 'Delhi', '2026-04-23'),
(9, 'Divya Iyer', 'Female', '1985-07-23', 'Hyderabad', '2025-04-05'),
(10, 'Rishi Singh', 'Male', '1958-11-10', 'Hyderabad', '2025-10-04'),
(11, 'Pooja Rao', 'Female', '1955-03-14', 'Jaipur', '2025-12-08'),
(12, 'Neha Nair', 'Female', '1953-09-30', 'Lucknow', '2025-07-05'),
(13, 'Varun Khan', 'Male', '1981-12-02', 'Bengaluru', '2025-03-04'),
(14, 'Reyansh Das', 'Male', '1983-04-29', 'Mumbai', '2025-10-26'),
(15, 'Mansi Khan', 'Female', '1983-11-08', 'Chennai', '2025-03-21'),
(16, 'Aditya Mehta', 'Male', '1970-06-06', 'Mumbai', '2025-09-23'),
(17, 'Aarav Reddy', 'Male', '1972-02-18', 'Chennai', '2026-06-01'),
(18, 'Sameer Verma', 'Male', '1974-06-04', 'Ahmedabad', '2025-09-15'),
(19, 'Meera Menon', 'Female', '1970-04-23', 'Bengaluru', '2025-06-02'),
(20, 'Manish Iyer', 'Male', '1962-04-05', 'Ahmedabad', '2025-12-25'),
(21, 'Vihaan Bose', 'Male', '1956-03-25', 'Mumbai', '2025-11-27'),
(22, 'Mohit Sharma', 'Male', '1983-12-29', 'Bengaluru', '2026-04-15'),
(23, 'Harsh Gupta', 'Male', '1990-01-08', 'Mumbai', '2025-09-08'),
(24, 'Ayaan Shah', 'Male', '1973-10-18', 'Chennai', '2025-01-23'),
(25, 'Arjun Bhatt', 'Male', '2001-08-28', 'Ahmedabad', '2025-08-16'),
(26, 'Rhea Nair', 'Female', '1987-10-21', 'Hyderabad', '2025-06-27'),
(27, 'Dev Mehta', 'Male', '1978-07-20', 'Delhi', '2025-08-17'),
(28, 'Kabir Nair', 'Male', '1964-11-25', 'Lucknow', '2025-06-20'),
(29, 'Kunal Iyer', 'Male', '2003-08-17', 'Delhi', '2025-04-07'),
(30, 'Jyoti Nair', 'Female', '2001-12-26', 'Mumbai', '2026-04-28'),
(31, 'Aman Reddy', 'Male', '2001-06-26', 'Pune', '2026-03-18'),
(32, 'Kiara Reddy', 'Female', '1962-07-24', 'Kolkata', '2025-11-22'),
(33, 'Sneha Bose', 'Female', '1987-05-16', 'Delhi', '2025-12-02'),
(34, 'Aditi Shah', 'Female', '1950-07-11', 'Hyderabad', '2026-03-30'),
(35, 'Ritika Reddy', 'Female', '1956-08-26', 'Ahmedabad', '2026-01-06'),
(36, 'Priya Kapoor', 'Female', '1951-05-16', 'Ahmedabad', '2026-03-27'),
(37, 'Nisha Patel', 'Female', '1958-08-31', 'Kolkata', '2026-02-17'),
(38, 'Sakshi Singh', 'Female', '1971-11-18', 'Mumbai', '2026-03-15'),
(39, 'Saanvi Verma', 'Female', '2002-12-10', 'Mumbai', '2025-08-03'),
(40, 'Vikram Verma', 'Male', '1960-05-27', 'Delhi', '2025-01-07'),
(41, 'Bhavna Menon', 'Female', '1979-11-12', 'Pune', '2025-01-17'),
(42, 'Rohan Desai', 'Male', '1955-12-24', 'Chennai', '2025-10-21'),
(43, 'Riya Rao', 'Female', '1957-01-01', 'Hyderabad', '2025-02-16'),
(44, 'Ishaan Das', 'Male', '1988-11-04', 'Delhi', '2025-07-31'),
(45, 'Deepak Khan', 'Male', '1970-01-20', 'Jaipur', '2025-10-01'),
(46, 'Lavanya Iyer', 'Female', '1987-06-07', 'Mumbai', '2025-07-01'),
(47, 'Vivaan Menon', 'Male', '2001-03-19', 'Mumbai', '2025-04-03'),
(48, 'Karan Nair', 'Male', '1960-12-29', 'Kolkata', '2025-06-27'),
(49, 'Anil Gupta', 'Male', '2013-02-21', 'Hyderabad', '2025-01-01'),
(50, 'Pallavi Rao', 'Female', '2015-08-08', 'Delhi', '2025-08-26');

INSERT INTO patients (patient_id, patient_name, gender, date_of_birth, city, registration_date) VALUES
(51, 'Suresh Shah', 'Male', '2023-04-23', 'Chennai', '2025-09-30'),
(52, 'Rahul Joshi', 'Male', '2020-09-04', 'Delhi', '2026-04-20'),
(53, 'Gaurav Joshi', 'Male', '2015-12-29', 'Delhi', '2026-03-21'),
(54, 'Isha Kulkarni', 'Female', '2018-11-06', 'Delhi', '2025-06-11'),
(55, 'Ananya Bose', 'Female', '2014-02-10', 'Chennai', '2025-12-28'),
(56, 'Zoya Verma', 'Female', '2011-05-22', 'Chennai', '2025-05-08'),
(57, 'Simran Sharma', 'Female', '2012-05-19', 'Hyderabad', '2026-04-11'),
(58, 'Shruti Desai', 'Female', '2019-02-09', 'Bengaluru', '2026-01-17'),
(59, 'Nikhil Desai', 'Male', '2023-04-12', 'Ahmedabad', '2025-01-05'),
(60, 'Mitali Reddy', 'Female', '2011-02-26', 'Bengaluru', '2025-08-09');

INSERT INTO doctors (doctor_id, doctor_name, specialization, experience_years) VALUES
(1, 'Dr. Anil Mehra', 'Cardiology', 5),
(2, 'Dr. Sunita Rao', 'Cardiology', 5),
(3, 'Dr. Vikas Khanna', 'Cardiology', 22),
(4, 'Dr. Pooja Nambiar', 'Cardiology', 15),
(5, 'Dr. Rajiv Sethi', 'Orthopedics', 9),
(6, 'Dr. Meena Pillai', 'Orthopedics', 22),
(7, 'Dr. Arvind Joshi', 'Orthopedics', 12),
(8, 'Dr. Kavita Deshmukh', 'Orthopedics', 9),
(9, 'Dr. Sanjay Kulkarni', 'Dermatology', 18),
(10, 'Dr. Nandini Bose', 'Dermatology', 5),
(11, 'Dr. Imran Qureshi', 'Dermatology', 18),
(12, 'Dr. Shalini Verma', 'Dermatology', 18),
(13, 'Dr. Rohit Agarwal', 'Pediatrics', 15),
(14, 'Dr. Deepa Menon', 'Pediatrics', 9),
(15, 'Dr. Harish Reddy', 'Pediatrics', 9),
(16, 'Dr. Anita Choudhury', 'Pediatrics', 15),
(17, 'Dr. Mukesh Tiwari', 'General Medicine', 12),
(18, 'Dr. Swati Kapoor', 'General Medicine', 9),
(19, 'Dr. Prakash Iyer', 'General Medicine', 9),
(20, 'Dr. Lata Shetty', 'General Medicine', 3);

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 24, 6, '2025-02-24', 'Completed'),
(2, 59, 20, '2025-03-06', 'Completed'),
(3, 49, 18, '2025-03-24', 'Completed'),
(4, 40, 1, '2025-04-01', 'Completed'),
(5, 15, 12, '2025-04-07', 'Completed'),
(6, 59, 14, '2025-04-16', 'Completed'),
(7, 7, 8, '2025-04-21', 'Completed'),
(8, 24, 9, '2025-04-21', 'Completed'),
(9, 41, 5, '2025-06-04', 'Completed'),
(10, 6, 2, '2025-07-02', 'Completed'),
(11, 15, 12, '2025-07-05', 'Completed'),
(12, 3, 5, '2025-07-07', 'Completed'),
(13, 15, 12, '2025-07-15', 'No-Show'),
(14, 24, 6, '2025-07-15', 'Completed'),
(15, 54, 14, '2025-07-21', 'Completed'),
(16, 3, 5, '2025-07-28', 'Completed'),
(17, 19, 19, '2025-07-28', 'Completed'),
(18, 28, 10, '2025-07-28', 'Completed'),
(19, 59, 14, '2025-07-28', 'Completed'),
(20, 12, 2, '2025-08-05', 'Cancelled'),
(21, 15, 12, '2025-08-05', 'Completed'),
(22, 29, 11, '2025-08-05', 'Completed'),
(23, 56, 13, '2025-08-07', 'Completed'),
(24, 19, 19, '2025-08-11', 'Completed'),
(25, 28, 11, '2025-08-13', 'Completed'),
(26, 15, 12, '2025-08-15', 'Completed'),
(27, 46, 11, '2025-08-20', 'No-Show'),
(28, 19, 19, '2025-08-21', 'Completed'),
(29, 3, 5, '2025-08-26', 'Completed'),
(30, 15, 12, '2025-08-29', 'Completed'),
(31, 28, 10, '2025-09-01', 'Completed'),
(32, 12, 2, '2025-09-04', 'Completed'),
(33, 15, 12, '2025-09-08', 'Completed'),
(34, 54, 14, '2025-09-08', 'Completed'),
(35, 47, 10, '2025-09-17', 'Completed'),
(36, 12, 2, '2025-09-18', 'Completed'),
(37, 25, 6, '2025-09-20', 'Completed'),
(38, 41, 5, '2025-09-23', 'Completed'),
(39, 3, 5, '2025-09-25', 'Completed'),
(40, 15, 12, '2025-09-29', 'Completed'),
(41, 12, 2, '2025-10-02', 'Completed'),
(42, 47, 10, '2025-10-04', 'Completed'),
(43, 50, 16, '2025-10-06', 'Completed'),
(44, 41, 5, '2025-10-09', 'Completed'),
(45, 25, 6, '2025-10-11', 'No-Show'),
(46, 2, 4, '2025-10-13', 'Completed'),
(47, 39, 1, '2025-10-13', 'Completed'),
(48, 19, 19, '2025-10-20', 'No-Show'),
(49, 54, 14, '2025-10-27', 'Completed'),
(50, 2, 4, '2025-10-31', 'Completed');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(51, 42, 12, '2025-10-31', 'Completed'),
(52, 2, 4, '2025-11-01', 'Completed'),
(53, 5, 5, '2025-11-03', 'Cancelled'),
(54, 19, 19, '2025-11-03', 'Completed'),
(55, 43, 12, '2025-11-04', 'Completed'),
(56, 13, 18, '2025-11-05', 'Completed'),
(57, 25, 6, '2025-11-10', 'Completed'),
(58, 48, 5, '2025-11-15', 'Completed'),
(59, 42, 20, '2025-11-18', 'Completed'),
(60, 25, 6, '2025-11-20', 'Completed'),
(61, 60, 17, '2025-11-22', 'No-Show'),
(62, 14, 18, '2025-11-24', 'No-Show'),
(63, 25, 6, '2025-12-01', 'Completed'),
(64, 40, 3, '2025-12-01', 'No-Show'),
(65, 32, 19, '2025-12-05', 'Completed'),
(66, 10, 11, '2025-12-15', 'Cancelled'),
(67, 19, 19, '2025-12-18', 'Completed'),
(68, 25, 6, '2025-12-22', 'Cancelled'),
(69, 28, 10, '2025-12-23', 'Completed'),
(70, 3, 5, '2025-12-24', 'Completed'),
(71, 16, 4, '2025-12-24', 'Completed'),
(72, 23, 9, '2025-12-27', 'Completed'),
(73, 12, 2, '2025-12-31', 'Completed'),
(74, 19, 19, '2026-01-01', 'No-Show'),
(75, 49, 20, '2026-01-05', 'Completed'),
(76, 32, 19, '2026-01-08', 'No-Show'),
(77, 33, 6, '2026-01-10', 'Completed'),
(78, 33, 6, '2026-01-13', 'Completed'),
(79, 25, 6, '2026-01-20', 'Completed'),
(80, 13, 18, '2026-01-22', 'No-Show'),
(81, 43, 3, '2026-01-22', 'Completed'),
(82, 47, 10, '2026-02-06', 'Completed'),
(83, 32, 19, '2026-02-09', 'Completed'),
(84, 23, 4, '2026-02-16', 'Completed'),
(85, 33, 6, '2026-02-16', 'Completed'),
(86, 59, 14, '2026-02-16', 'Completed'),
(87, 11, 8, '2026-02-19', 'Completed'),
(88, 25, 6, '2026-02-19', 'Completed'),
(89, 35, 3, '2026-02-19', 'No-Show'),
(90, 26, 2, '2026-02-21', 'Completed'),
(91, 3, 5, '2026-02-23', 'Completed'),
(92, 56, 13, '2026-02-23', 'Cancelled'),
(93, 45, 8, '2026-02-27', 'Completed'),
(94, 20, 17, '2026-03-18', 'Completed'),
(95, 3, 5, '2026-03-24', 'Completed'),
(96, 12, 2, '2026-03-31', 'Completed'),
(97, 35, 12, '2026-03-31', 'Completed'),
(98, 19, 19, '2026-04-01', 'Completed'),
(99, 3, 5, '2026-04-03', 'Cancelled'),
(100, 38, 9, '2026-04-06', 'Completed');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(101, 1, 20, '2026-04-07', 'Cancelled'),
(102, 19, 19, '2026-04-11', 'Completed'),
(103, 13, 18, '2026-04-13', 'Completed'),
(104, 32, 19, '2026-04-13', 'Completed'),
(105, 12, 2, '2026-04-14', 'Completed'),
(106, 3, 5, '2026-04-24', 'Completed'),
(107, 51, 13, '2026-05-09', 'Completed'),
(108, 31, 5, '2026-05-12', 'Cancelled'),
(109, 24, 10, '2026-05-16', 'Completed'),
(110, 8, 4, '2026-05-20', 'Completed'),
(111, 29, 8, '2026-05-20', 'Completed'),
(112, 12, 2, '2026-05-29', 'Completed'),
(113, 57, 20, '2026-06-01', 'Completed'),
(114, 55, 15, '2026-06-02', 'Completed'),
(115, 14, 4, '2026-06-03', 'Completed'),
(116, 38, 9, '2026-06-04', 'Completed'),
(117, 57, 20, '2026-06-06', 'Cancelled'),
(118, 31, 5, '2026-06-11', 'Completed'),
(119, 55, 20, '2026-06-11', 'Completed'),
(120, 23, 9, '2026-06-17', 'Completed'),
(121, 38, 9, '2026-06-18', 'Completed'),
(122, 13, 18, '2026-06-22', 'No-Show'),
(123, 45, 8, '2026-06-22', 'Completed'),
(124, 1, 20, '2026-06-25', 'Completed'),
(125, 50, 16, '2026-06-27', 'Completed'),
(126, 51, 13, '2026-06-27', 'Completed'),
(127, 57, 20, '2026-06-27', 'Completed'),
(128, 36, 8, '2026-06-30', 'Cancelled'),
(129, 10, 8, '2026-07-01', 'Completed'),
(130, 46, 11, '2026-07-04', 'Completed'),
(131, 13, 18, '2026-07-06', 'Completed'),
(132, 54, 14, '2026-07-06', 'No-Show'),
(133, 34, 3, '2026-07-07', 'Completed'),
(134, 34, 8, '2026-07-09', 'Completed'),
(135, 7, 8, '2026-07-11', 'Completed'),
(136, 12, 2, '2026-07-13', 'Completed'),
(137, 39, 8, '2026-07-13', 'Completed'),
(138, 34, 19, '2026-07-17', 'Completed'),
(139, 50, 16, '2026-07-17', 'Completed'),
(140, 8, 4, '2026-07-20', 'Cancelled'),
(141, 17, 18, '2026-07-22', 'Completed'),
(142, 3, 5, '2026-07-23', 'Completed'),
(143, 11, 8, '2026-07-23', 'Cancelled'),
(144, 28, 10, '2026-07-23', 'Completed'),
(145, 26, 6, '2026-07-24', 'Completed'),
(146, 33, 7, '2026-07-25', 'Completed'),
(147, 31, 5, '2026-07-27', 'Completed'),
(148, 56, 13, '2026-07-27', 'Completed'),
(149, 32, 19, '2026-07-28', 'Completed'),
(150, 23, 1, '2026-07-29', 'Completed');

INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(151, 18, 6, '2026-07-31', 'Cancelled'),
(152, 3, 5, '2026-08-03', 'No-Show'),
(153, 34, 9, '2026-08-03', 'Completed'),
(154, 35, 3, '2026-08-07', 'No-Show'),
(155, 51, 13, '2026-08-13', 'Completed'),
(156, 20, 17, '2026-08-17', 'Completed'),
(157, 40, 8, '2026-08-17', 'Completed'),
(158, 23, 9, '2026-08-19', 'Completed'),
(159, 52, 18, '2026-08-21', 'Completed'),
(160, 7, 8, '2026-08-24', 'Cancelled'),
(161, 50, 16, '2026-08-24', 'Completed'),
(162, 22, 11, '2026-08-31', 'Completed'),
(163, 56, 13, '2026-08-31', 'Completed'),
(164, 47, 10, '2026-09-01', 'Completed'),
(165, 54, 17, '2026-09-02', 'Completed'),
(166, 10, 12, '2026-09-03', 'Completed'),
(167, 36, 8, '2026-09-03', 'Completed'),
(168, 20, 17, '2026-09-04', 'Completed'),
(169, 40, 10, '2026-09-08', 'Cancelled'),
(170, 31, 5, '2026-09-09', 'No-Show'),
(171, 4, 18, '2026-09-12', 'No-Show'),
(172, 22, 11, '2026-09-12', 'Completed'),
(173, 27, 19, '2026-09-15', 'Cancelled'),
(174, 38, 9, '2026-09-16', 'Cancelled'),
(175, 42, 20, '2026-09-16', 'Completed'),
(176, 8, 4, '2026-09-17', 'Completed'),
(177, 52, 18, '2026-09-18', 'Completed'),
(178, 22, 11, '2026-09-22', 'No-Show'),
(179, 27, 19, '2026-09-25', 'Cancelled'),
(180, 40, 1, '2026-09-28', 'Completed'),
(181, 48, 10, '2026-09-28', 'No-Show'),
(182, 4, 18, '2026-09-30', 'Completed'),
(183, 4, 18, '2026-10-05', 'Completed'),
(184, 29, 11, '2026-10-05', 'Completed'),
(185, 38, 9, '2026-10-07', 'Completed'),
(186, 1, 7, '2026-10-09', 'Scheduled'),
(187, 51, 17, '2026-10-10', 'Scheduled'),
(188, 57, 20, '2026-10-12', 'Scheduled'),
(189, 22, 11, '2026-10-13', 'Scheduled'),
(190, 34, 9, '2026-10-15', 'Scheduled'),
(191, 57, 20, '2026-10-15', 'Scheduled');

INSERT INTO diagnoses (diagnosis_id, appointment_id, diagnosis_name, severity) VALUES
(1, 1, 'Ligament Injury', 'Moderate'),
(2, 2, 'Gastroenteritis', 'Moderate'),
(3, 3, 'Seasonal Flu', 'Mild'),
(4, 4, 'Coronary Artery Disease', 'Mild'),
(5, 4, 'Hypertension', 'Mild'),
(6, 5, 'Eczema', 'Moderate'),
(7, 5, 'Acne', 'Moderate'),
(8, 6, 'Ear Infection', 'Mild'),
(9, 6, 'Asthma', 'Moderate'),
(10, 7, 'Fracture', 'Mild'),
(11, 8, 'Psoriasis', 'Severe'),
(12, 9, 'Ligament Injury', 'Moderate'),
(13, 10, 'Arrhythmia', 'Moderate'),
(14, 10, 'Coronary Artery Disease', 'Mild'),
(15, 11, 'Eczema', 'Severe'),
(16, 12, 'Fracture', 'Moderate'),
(17, 12, 'Ligament Injury', 'Mild'),
(18, 14, 'Ligament Injury', 'Moderate'),
(19, 14, 'Osteoarthritis', 'Severe'),
(20, 15, 'Viral Fever', 'Moderate'),
(21, 15, 'Asthma', 'Severe'),
(22, 16, 'Osteoarthritis', 'Moderate'),
(23, 17, 'Anemia', 'Moderate'),
(24, 18, 'Eczema', 'Mild'),
(25, 19, 'Asthma', 'Moderate'),
(26, 21, 'Acne', 'Mild'),
(27, 22, 'Psoriasis', 'Moderate'),
(28, 22, 'Fungal Infection', 'Mild'),
(29, 23, 'Asthma', 'Moderate'),
(30, 24, 'Seasonal Flu', 'Mild'),
(31, 25, 'Fungal Infection', 'Moderate'),
(32, 25, 'Eczema', 'Severe'),
(33, 26, 'Eczema', 'Mild'),
(34, 26, 'Acne', 'Moderate'),
(35, 28, 'Type 2 Diabetes', 'Mild'),
(36, 29, 'Fracture', 'Moderate'),
(37, 29, 'Lower Back Pain', 'Moderate'),
(38, 30, 'Psoriasis', 'Severe'),
(39, 30, 'Eczema', 'Moderate'),
(40, 31, 'Eczema', 'Mild'),
(41, 32, 'Arrhythmia', 'Mild'),
(42, 33, 'Psoriasis', 'Mild'),
(43, 33, 'Fungal Infection', 'Moderate'),
(44, 34, 'Ear Infection', 'Moderate'),
(45, 34, 'Viral Fever', 'Mild'),
(46, 35, 'Psoriasis', 'Mild'),
(47, 35, 'Acne', 'Mild'),
(48, 36, 'Arrhythmia', 'Severe'),
(49, 37, 'Osteoarthritis', 'Mild'),
(50, 37, 'Ligament Injury', 'Moderate');

INSERT INTO diagnoses (diagnosis_id, appointment_id, diagnosis_name, severity) VALUES
(51, 38, 'Fracture', 'Moderate'),
(52, 39, 'Osteoarthritis', 'Mild'),
(53, 40, 'Fungal Infection', 'Moderate'),
(54, 41, 'Arrhythmia', 'Mild'),
(55, 42, 'Psoriasis', 'Mild'),
(56, 43, 'Pediatric Allergy', 'Moderate'),
(57, 43, 'Ear Infection', 'Mild'),
(58, 44, 'Osteoarthritis', 'Moderate'),
(59, 46, 'Arrhythmia', 'Mild'),
(60, 47, 'Heart Failure', 'Moderate'),
(61, 49, 'Pediatric Allergy', 'Mild'),
(62, 50, 'Heart Failure', 'Mild'),
(63, 50, 'Arrhythmia', 'Mild'),
(64, 51, 'Eczema', 'Severe'),
(65, 52, 'Arrhythmia', 'Mild'),
(66, 54, 'Gastroenteritis', 'Mild'),
(67, 55, 'Psoriasis', 'Severe'),
(68, 56, 'Seasonal Flu', 'Moderate'),
(69, 57, 'Lower Back Pain', 'Mild'),
(70, 57, 'Ligament Injury', 'Mild'),
(71, 58, 'Fracture', 'Moderate'),
(72, 59, 'Anemia', 'Severe'),
(73, 60, 'Osteoarthritis', 'Moderate'),
(74, 63, 'Osteoarthritis', 'Moderate'),
(75, 63, 'Fracture', 'Mild'),
(76, 65, 'Type 2 Diabetes', 'Mild'),
(77, 65, 'Hypertension', 'Mild'),
(78, 67, 'Hypertension', 'Mild'),
(79, 67, 'Type 2 Diabetes', 'Moderate'),
(80, 69, 'Acne', 'Mild'),
(81, 69, 'Eczema', 'Severe'),
(82, 70, 'Ligament Injury', 'Moderate'),
(83, 71, 'Arrhythmia', 'Moderate'),
(84, 72, 'Eczema', 'Mild'),
(85, 73, 'Hypertension', 'Mild'),
(86, 75, 'Seasonal Flu', 'Moderate'),
(87, 77, 'Ligament Injury', 'Mild'),
(88, 78, 'Osteoarthritis', 'Mild'),
(89, 79, 'Ligament Injury', 'Mild'),
(90, 81, 'Arrhythmia', 'Moderate'),
(91, 82, 'Psoriasis', 'Moderate'),
(92, 83, 'Gastroenteritis', 'Mild'),
(93, 84, 'Coronary Artery Disease', 'Mild'),
(94, 84, 'Heart Failure', 'Moderate'),
(95, 85, 'Lower Back Pain', 'Mild'),
(96, 86, 'Viral Fever', 'Mild'),
(97, 87, 'Lower Back Pain', 'Severe'),
(98, 88, 'Osteoarthritis', 'Moderate'),
(99, 88, 'Lower Back Pain', 'Moderate'),
(100, 90, 'Arrhythmia', 'Mild');

INSERT INTO diagnoses (diagnosis_id, appointment_id, diagnosis_name, severity) VALUES
(101, 91, 'Lower Back Pain', 'Mild'),
(102, 93, 'Lower Back Pain', 'Severe'),
(103, 94, 'Gastroenteritis', 'Mild'),
(104, 94, 'Anemia', 'Moderate'),
(105, 95, 'Ligament Injury', 'Moderate'),
(106, 96, 'Coronary Artery Disease', 'Severe'),
(107, 97, 'Acne', 'Moderate'),
(108, 98, 'Seasonal Flu', 'Severe'),
(109, 100, 'Fungal Infection', 'Moderate'),
(110, 102, 'Type 2 Diabetes', 'Severe'),
(111, 102, 'Hypertension', 'Mild'),
(112, 103, 'Anemia', 'Moderate'),
(113, 104, 'Type 2 Diabetes', 'Moderate'),
(114, 105, 'Hypertension', 'Moderate'),
(115, 106, 'Osteoarthritis', 'Mild'),
(116, 107, 'Ear Infection', 'Mild'),
(117, 107, 'Viral Fever', 'Mild'),
(118, 109, 'Eczema', 'Moderate'),
(119, 110, 'Coronary Artery Disease', 'Moderate'),
(120, 111, 'Lower Back Pain', 'Mild'),
(121, 112, 'Hypertension', 'Mild'),
(122, 112, 'Coronary Artery Disease', 'Moderate'),
(123, 113, 'Hypertension', 'Moderate'),
(124, 114, 'Pediatric Allergy', 'Mild'),
(125, 115, 'Coronary Artery Disease', 'Severe'),
(126, 116, 'Fungal Infection', 'Mild'),
(127, 116, 'Acne', 'Moderate'),
(128, 118, 'Ligament Injury', 'Mild'),
(129, 119, 'Hypertension', 'Mild'),
(130, 119, 'Type 2 Diabetes', 'Mild'),
(131, 120, 'Eczema', 'Mild'),
(132, 121, 'Psoriasis', 'Mild'),
(133, 121, 'Acne', 'Mild'),
(134, 123, 'Ligament Injury', 'Moderate'),
(135, 123, 'Lower Back Pain', 'Moderate'),
(136, 124, 'Seasonal Flu', 'Moderate'),
(137, 125, 'Pediatric Allergy', 'Moderate'),
(138, 126, 'Pediatric Allergy', 'Mild'),
(139, 127, 'Seasonal Flu', 'Severe'),
(140, 127, 'Type 2 Diabetes', 'Mild'),
(141, 129, 'Ligament Injury', 'Moderate'),
(142, 129, 'Fracture', 'Severe'),
(143, 130, 'Eczema', 'Moderate'),
(144, 131, 'Type 2 Diabetes', 'Moderate'),
(145, 131, 'Gastroenteritis', 'Mild'),
(146, 133, 'Coronary Artery Disease', 'Severe'),
(147, 134, 'Fracture', 'Moderate'),
(148, 135, 'Lower Back Pain', 'Severe'),
(149, 135, 'Fracture', 'Mild'),
(150, 136, 'Heart Failure', 'Mild');

INSERT INTO diagnoses (diagnosis_id, appointment_id, diagnosis_name, severity) VALUES
(151, 136, 'Coronary Artery Disease', 'Moderate'),
(152, 137, 'Fracture', 'Mild'),
(153, 138, 'Hypertension', 'Mild'),
(154, 139, 'Pediatric Allergy', 'Severe'),
(155, 141, 'Seasonal Flu', 'Moderate'),
(156, 142, 'Osteoarthritis', 'Severe'),
(157, 144, 'Eczema', 'Mild'),
(158, 145, 'Lower Back Pain', 'Mild'),
(159, 146, 'Fracture', 'Mild'),
(160, 146, 'Lower Back Pain', 'Mild'),
(161, 147, 'Lower Back Pain', 'Moderate'),
(162, 148, 'Ear Infection', 'Mild'),
(163, 149, 'Type 2 Diabetes', 'Mild'),
(164, 150, 'Hypertension', 'Moderate'),
(165, 153, 'Fungal Infection', 'Mild'),
(166, 155, 'Ear Infection', 'Mild'),
(167, 156, 'Type 2 Diabetes', 'Moderate'),
(168, 157, 'Osteoarthritis', 'Moderate'),
(169, 158, 'Eczema', 'Mild'),
(170, 159, 'Type 2 Diabetes', 'Moderate'),
(171, 161, 'Viral Fever', 'Severe'),
(172, 162, 'Psoriasis', 'Mild'),
(173, 162, 'Eczema', 'Moderate'),
(174, 163, 'Pediatric Allergy', 'Mild'),
(175, 164, 'Psoriasis', 'Moderate'),
(176, 165, 'Type 2 Diabetes', 'Mild'),
(177, 166, 'Psoriasis', 'Mild'),
(178, 167, 'Fracture', 'Mild'),
(179, 168, 'Anemia', 'Mild'),
(180, 172, 'Acne', 'Moderate'),
(181, 172, 'Psoriasis', 'Moderate'),
(182, 175, 'Type 2 Diabetes', 'Moderate'),
(183, 176, 'Hypertension', 'Severe'),
(184, 177, 'Type 2 Diabetes', 'Severe'),
(185, 180, 'Coronary Artery Disease', 'Moderate'),
(186, 182, 'Gastroenteritis', 'Moderate'),
(187, 183, 'Gastroenteritis', 'Severe'),
(188, 184, 'Fungal Infection', 'Moderate'),
(189, 185, 'Fungal Infection', 'Mild');

INSERT INTO billing (bill_id, appointment_id, amount, payment_status, payment_date) VALUES
(1, 1, 7000, 'Pending', NULL),
(2, 2, 800, 'Overdue', NULL),
(3, 3, 650, 'Paid', '2025-03-24'),
(4, 4, 3550, 'Paid', '2025-04-07'),
(5, 5, 2400, 'Pending', NULL),
(6, 6, 1600, 'Pending', NULL),
(7, 7, 1950, 'Paid', '2025-04-25'),
(8, 8, 3350, 'Paid', '2025-05-01'),
(9, 9, 6550, 'Paid', '2025-06-12'),
(10, 10, 5350, 'Paid', '2025-07-12'),
(11, 11, 3150, 'Paid', '2025-07-12'),
(12, 12, 5200, 'Overdue', NULL),
(13, 14, 3450, 'Paid', '2025-07-17'),
(14, 15, 1850, 'Paid', '2025-07-22'),
(15, 16, 4600, 'Paid', '2025-08-05'),
(16, 17, 1000, 'Paid', '2025-08-01'),
(17, 18, 1950, 'Paid', '2025-08-05'),
(18, 19, 1050, 'Paid', '2025-08-07'),
(19, 21, 850, 'Paid', '2025-08-06'),
(20, 22, 3400, 'Paid', '2025-08-15'),
(21, 23, 1700, 'Pending', NULL),
(22, 24, 1700, 'Paid', '2025-08-12'),
(23, 25, 2000, 'Paid', '2025-08-17'),
(24, 26, 1800, 'Paid', '2025-08-16'),
(25, 28, 1450, 'Paid', '2025-08-31'),
(26, 29, 7450, 'Overdue', NULL),
(27, 30, 1800, 'Paid', '2025-09-04'),
(28, 31, 1650, 'Pending', NULL),
(29, 32, 4400, 'Paid', '2025-09-10'),
(30, 33, 1650, 'Pending', NULL),
(31, 34, 1450, 'Paid', '2025-09-13'),
(32, 35, 1750, 'Overdue', NULL),
(33, 36, 5250, 'Paid', '2025-09-19'),
(34, 37, 5650, 'Paid', '2025-09-26'),
(35, 38, 3200, 'Paid', '2025-10-02'),
(36, 39, 1950, 'Overdue', NULL),
(37, 40, 2100, 'Pending', NULL),
(38, 41, 1550, 'Paid', '2025-10-11'),
(39, 42, 1600, 'Pending', NULL),
(40, 43, 1350, 'Paid', '2025-10-13'),
(41, 44, 5900, 'Pending', NULL),
(42, 46, 2250, 'Paid', '2025-10-20'),
(43, 47, 4000, 'Paid', '2025-10-13'),
(44, 49, 1100, 'Paid', '2025-10-30'),
(45, 50, 1700, 'Paid', '2025-11-09'),
(46, 51, 1550, 'Pending', NULL),
(47, 52, 2100, 'Paid', '2025-11-02'),
(48, 54, 1750, 'Paid', '2025-11-07'),
(49, 55, 1500, 'Paid', '2025-11-06'),
(50, 56, 1350, 'Paid', '2025-11-14');

INSERT INTO billing (bill_id, appointment_id, amount, payment_status, payment_date) VALUES
(51, 57, 3300, 'Paid', '2025-11-15'),
(52, 58, 6700, 'Paid', '2025-11-20'),
(53, 59, 2800, 'Paid', '2025-11-24'),
(54, 60, 3750, 'Paid', '2025-11-20'),
(55, 63, 2900, 'Paid', '2025-12-02'),
(56, 65, 1750, 'Overdue', NULL),
(57, 67, 1750, 'Pending', NULL),
(58, 69, 1350, 'Paid', '2025-12-31'),
(59, 70, 4500, 'Paid', '2025-12-28'),
(60, 71, 2700, 'Paid', '2025-12-30'),
(61, 72, 800, 'Paid', '2026-01-02'),
(62, 73, 2400, 'Paid', '2026-01-08'),
(63, 75, 1550, 'Paid', '2026-01-13'),
(64, 77, 3650, 'Overdue', NULL),
(65, 78, 4500, 'Pending', NULL),
(66, 79, 5650, 'Paid', '2026-01-30'),
(67, 81, 5150, 'Paid', '2026-01-24'),
(68, 82, 2450, 'Paid', '2026-02-09'),
(69, 83, 1200, 'Paid', '2026-02-16'),
(70, 84, 3600, 'Pending', NULL),
(71, 85, 4100, 'Paid', '2026-02-23'),
(72, 86, 1450, 'Pending', NULL),
(73, 87, 6700, 'Paid', '2026-02-26'),
(74, 88, 5800, 'Paid', '2026-02-23'),
(75, 90, 1800, 'Paid', '2026-02-21'),
(76, 91, 2200, 'Paid', '2026-02-28'),
(77, 93, 8200, 'Paid', '2026-03-07'),
(78, 94, 2050, 'Paid', '2026-03-22'),
(79, 95, 5500, 'Paid', '2026-03-28'),
(80, 96, 3550, 'Paid', '2026-04-06'),
(81, 97, 2900, 'Paid', '2026-03-31'),
(82, 98, 2950, 'Paid', '2026-04-09'),
(83, 100, 1950, 'Paid', '2026-04-16'),
(84, 102, 1800, 'Pending', NULL),
(85, 103, 2000, 'Paid', '2026-04-23'),
(86, 104, 900, 'Paid', '2026-04-17'),
(87, 105, 3700, 'Pending', NULL),
(88, 106, 3850, 'Paid', '2026-05-04'),
(89, 107, 1550, 'Paid', '2026-05-17'),
(90, 109, 2400, 'Overdue', NULL),
(91, 110, 2150, 'Paid', '2026-05-20'),
(92, 111, 2850, 'Pending', NULL),
(93, 112, 3300, 'Paid', '2026-06-02'),
(94, 113, 1500, 'Paid', '2026-06-03'),
(95, 114, 1100, 'Overdue', NULL),
(96, 115, 5200, 'Pending', NULL),
(97, 116, 1650, 'Paid', '2026-06-05'),
(98, 118, 1750, 'Overdue', NULL),
(99, 119, 900, 'Paid', '2026-06-18'),
(100, 120, 650, 'Overdue', NULL);

INSERT INTO billing (bill_id, appointment_id, amount, payment_status, payment_date) VALUES
(101, 121, 1250, 'Paid', '2026-06-19'),
(102, 123, 7900, 'Paid', '2026-06-28'),
(103, 124, 1650, 'Overdue', NULL),
(104, 125, 1650, 'Paid', '2026-06-30'),
(105, 126, 1250, 'Paid', '2026-07-01'),
(106, 127, 2700, 'Paid', '2026-06-29'),
(107, 129, 7600, 'Paid', '2026-07-09'),
(108, 130, 1150, 'Paid', '2026-07-10'),
(109, 131, 1900, 'Pending', NULL),
(110, 133, 3300, 'Paid', '2026-07-15'),
(111, 134, 3800, 'Overdue', NULL),
(112, 135, 6250, 'Paid', '2026-07-14'),
(113, 136, 3050, 'Pending', NULL),
(114, 137, 2050, 'Overdue', NULL),
(115, 138, 1350, 'Paid', '2026-07-23'),
(116, 139, 2250, 'Paid', '2026-07-26'),
(117, 141, 2050, 'Paid', '2026-07-25'),
(118, 142, 9950, 'Paid', '2026-07-29'),
(119, 144, 900, 'Paid', '2026-07-26'),
(120, 145, 3300, 'Paid', '2026-08-03'),
(121, 146, 3450, 'Paid', '2026-07-30'),
(122, 147, 4100, 'Paid', '2026-08-06'),
(123, 148, 750, 'Paid', '2026-07-27'),
(124, 149, 500, 'Paid', '2026-08-03'),
(125, 150, 2400, 'Paid', '2026-08-06'),
(126, 153, 2000, 'Paid', '2026-08-06'),
(127, 155, 800, 'Paid', '2026-08-13'),
(128, 156, 1100, 'Overdue', NULL),
(129, 157, 4050, 'Paid', '2026-08-20'),
(130, 158, 1900, 'Paid', '2026-08-25'),
(131, 159, 1500, 'Paid', '2026-08-23'),
(132, 161, 1150, 'Overdue', NULL),
(133, 162, 1800, 'Paid', '2026-09-03'),
(134, 163, 1350, 'Pending', NULL),
(135, 164, 1000, 'Paid', '2026-09-07'),
(136, 165, 1400, 'Paid', '2026-09-09'),
(137, 166, 1550, 'Paid', '2026-09-11'),
(138, 167, 1550, 'Paid', '2026-09-08'),
(139, 168, 1700, 'Paid', '2026-09-05'),
(140, 172, 1500, 'Paid', '2026-09-17'),
(141, 175, 1900, 'Paid', '2026-09-17'),
(142, 176, 6850, 'Paid', '2026-09-27'),
(143, 177, 2600, 'Paid', '2026-09-23'),
(144, 180, 4400, 'Pending', NULL),
(145, 182, 700, 'Paid', '2026-10-04'),
(146, 183, 1200, 'Pending', NULL),
(147, 184, 2450, 'Paid', '2026-10-07'),
(148, 185, 1500, 'Pending', NULL);

-- ---------------- VERIFICATION ----------------
USE Healthcare_Analytics;
SHOW TABLES;
SELECT COUNT(*) AS patients_cnt     FROM patients;
SELECT COUNT(*) AS doctors_cnt      FROM doctors;
SELECT COUNT(*) AS appointments_cnt FROM appointments;
SELECT COUNT(*) AS diagnoses_cnt    FROM diagnoses;
SELECT COUNT(*) AS billing_cnt      FROM billing;
select *from patients;
select *from doctors;
select *from appointments;
select *from diagnoses;
select *from billing;
-- ===============================================================================

-- 1.Top 10 doctors based on completed appointments
SELECT 
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    COUNT(a.appointment_id) AS completed_appointments
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_id, d.doctor_name, d.specialization
ORDER BY completed_appointments DESC
LIMIT 10;

-- 2. calculate the number of paid bills, total revenue, and average bill amount for each specialization.      
SELECT 
    d.specialization,
    COUNT(CASE WHEN b.payment_status = 'Paid' THEN 1 END) AS paid_bills,
    SUM(CASE WHEN b.payment_status = 'Paid' THEN b.amount ELSE 0 END) AS total_revenue,
    AVG(b.amount) AS average_bill_amount
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
JOIN billing b
    ON a.appointment_id = b.appointment_id
GROUP BY d.specialization;

-- 3.calculate the no-show percentage for every patient and identify patients above 25%.
SELECT 
    p.patient_id,
    p.patient_name,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'No-show' THEN 1 ELSE 0 END) AS no_show_count,
    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'No-show' THEN 1 ELSE 0 END)
        / COUNT(a.appointment_id),
        2
    ) AS no_show_percentage
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING no_show_percentage > 25;      

-- 4.Find patients whose total billed amount is higher than the average total billed amount per patient. Use a
-- subquery and explain the logic.                   
SELECT 
    p.patient_id,
    p.patient_name,
    SUM(b.amount) AS total_billed
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN billing b
    ON a.appointment_id = b.appointment_id
GROUP BY p.patient_id, p.patient_name
HAVING SUM(b.amount) > (
    SELECT AVG(total_billed)
    FROM (
        SELECT 
            a.patient_id,
            SUM(b.amount) AS total_billed
        FROM appointments a
        JOIN billing b
            ON a.appointment_id = b.appointment_id
        GROUP BY a.patient_id
    ) AS patient_totals
);         

/* Logic:
1. Inner query calculates total bill for each patient.
2. AVG(total_billed) calculates the average total bill across patients.
3. Outer query returns patients whose total is greater than that average. 
*/

-- 5. find the highest bill amount in every specialization. Also display the patient name and doctor name.
SELECT 
    d.specialization,
    p.patient_name,
    d.doctor_name,
    b.amount AS highest_bill
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
JOIN patients p
    ON a.patient_id = p.patient_id
JOIN billing b
    ON a.appointment_id = b.appointment_id
WHERE b.amount = (
    SELECT MAX(b2.amount)
    FROM doctors d2
    JOIN appointments a2
        ON d2.doctor_id = a2.doctor_id
    JOIN billing b2
        ON a2.appointment_id = b2.appointment_id
    WHERE d2.specialization = d.specialization
);    


-- 6.Find patients who have no appointment records. Explain why LEFT JOIN is useful for this problem.
SELECT 
    p.patient_id,
    p.patient_name
FROM patients p
LEFT JOIN appointments a
    ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- 7.Calculate the completion, cancellation, and no-show percentage for every specialization. Exclude
-- scheduled appointments.
SELECT 
    d.specialization,

    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS completion_percentage,

    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'Cancelled' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS cancellation_percentage,

    ROUND(
        100.0 * SUM(CASE WHEN a.status = 'No-show' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS no_show_percentage

FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
WHERE a.status <> 'Scheduled'
GROUP BY d.specialization;      

-- 8.Calculate monthly paid revenue and growth % compared with the previous month. Use the LAG() window
-- function. Explain the query step by step.
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS month,
        SUM(amount) AS paid_revenue
    FROM billing
    WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
),
revenue_with_previous AS (
    SELECT
        month,
        paid_revenue,
        LAG(paid_revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    paid_revenue,
    previous_month_revenue,
    ROUND(
        100.0 * (paid_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage
FROM revenue_with_previous
ORDER BY month;


/* First, I calculate total paid revenue for each month. 
Then I use LAG() to get the previous month's revenue. 
Finally, I calculate the month-over-month growth percentage by comparing the current month's 
revenue with the previous month's revenue.
*/

-- 9.Rank doctors within each specialization based on paid revenue. Use RANK() and PARTITION BY. Return
-- only the top 3 doctors from each specialization.   
WITH doctor_revenue AS (
    SELECT 
        d.doctor_id,
        d.doctor_name,
        d.specialization,
        SUM(
            CASE 
                WHEN b.payment_status = 'Paid' THEN b.amount 
                ELSE 0 
            END
        ) AS paid_revenue
    FROM doctors d
    JOIN appointments a
        ON d.doctor_id = a.doctor_id
    LEFT JOIN billing b
        ON a.appointment_id = b.appointment_id
    GROUP BY d.doctor_id, d.doctor_name, d.specialization
),
ranked_doctors AS (
    SELECT 
        *,
        RANK() OVER (
            PARTITION BY specialization
            ORDER BY paid_revenue DESC
        ) AS revenue_rank
    FROM doctor_revenue
)
SELECT 
    doctor_id,
    doctor_name,
    specialization,
    paid_revenue,
    revenue_rank
FROM ranked_doctors
WHERE revenue_rank <= 3; 

-- 10.identify the most common diagnoses and show number of cases, distinct patients, and
-- percentage of severe cases.    
SELECT 
    dg.diagnosis_name,
    COUNT(*) AS number_of_cases,
    COUNT(DISTINCT a.patient_id) AS distinct_patients,
    ROUND(
        100.0 * SUM(
            CASE WHEN dg.severity = 'Severe' THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS severe_case_percentage
FROM diagnoses dg
JOIN appointments a
    ON dg.appointment_id = a.appointment_id
GROUP BY dg.diagnosis_name
ORDER BY number_of_cases DESC;

-- BONUS ==========================

-- 11 Group patients into age bands (Child, Adult, Senior) using date functions and CASE, and compare appointment
-- counts and average bill per band.
SELECT 
    CASE
        WHEN TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) < 18
            THEN 'Child'
        WHEN TIMESTAMPDIFF(YEAR, p.date_of_birth, CURDATE()) < 60
            THEN 'Adult'
        ELSE 'Senior'
    END AS age_band,

    COUNT(DISTINCT a.appointment_id) AS appointment_count,
    AVG(b.amount) AS average_bill

FROM patients p
LEFT JOIN appointments a
    ON p.patient_id = a.patient_id
LEFT JOIN billing b
    ON a.appointment_id = b.appointment_id

GROUP BY age_band;

-- 12 Find patients with repeat visits within 30 days of their previous completed appointment (use LAG()).
WITH completed_visits AS (
    SELECT 
        patient_id,
        appointment_id,
        appointment_date,
        LAG(appointment_date) OVER (
            PARTITION BY patient_id
            ORDER BY appointment_date
        ) AS previous_appointment_date
    FROM appointments
    WHERE status = 'Completed'
)
SELECT 
    p.patient_id,
    p.patient_name,
    cv.appointment_date,
    cv.previous_appointment_date,
    DATEDIFF(
        cv.appointment_date,
        cv.previous_appointment_date
    ) AS days_between_visits
FROM completed_visits cv
JOIN patients p
    ON cv.patient_id = p.patient_id
WHERE DATEDIFF(
    cv.appointment_date,
    cv.previous_appointment_date
) BETWEEN 1 AND 30;

-- 13 Identify patients with a Severe diagnosis who also have Pending or Overdue bills.
SELECT DISTINCT
    p.patient_id,
    p.patient_name,
    dg.diagnosis_name,
    dg.severity,
    b.amount,
    b.payment_status
FROM patients p
JOIN appointments a
    ON p.patient_id = a.patient_id
JOIN diagnoses dg
    ON a.appointment_id = dg.appointment_id
JOIN billing b
    ON a.appointment_id = b.appointment_id
WHERE dg.severity = 'Severe'
  AND b.payment_status IN ('Pending', 'Overdue');

-- 14 Calculate the bill collection rate (Paid amount ÷ Total billed amount) for every specialization.
SELECT 
    d.specialization,
    SUM(
        CASE 
            WHEN b.payment_status = 'Paid' THEN b.amount
            ELSE 0
        END
    ) AS paid_amount,
    SUM(b.amount) AS total_billed_amount,
    ROUND(
        100.0 * SUM(
            CASE 
                WHEN b.payment_status = 'Paid' THEN b.amount
                ELSE 0
            END
        ) / NULLIF(SUM(b.amount), 0),
        2
    ) AS collection_rate
FROM doctors d
JOIN appointments a
    ON d.doctor_id = a.doctor_id
JOIN billing b
    ON a.appointment_id = b.appointment_id
GROUP BY d.specialization;

-- 15 Create a doctor leaderboard containing rank, doctor, specialization, completed appointments, paid revenue, and
-- no-show %. 
WITH doctor_stats AS (
    SELECT 
        d.doctor_id,
        d.doctor_name,
        d.specialization,

        SUM(
            CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END
        ) AS completed_appointments,

        SUM(
            CASE 
                WHEN b.payment_status = 'Paid' THEN b.amount
                ELSE 0
            END
        ) AS paid_revenue,

        ROUND(
            100.0 * SUM(
                CASE WHEN a.status = 'No-show' THEN 1 ELSE 0 END
            ) / NULLIF(COUNT(a.appointment_id), 0),
            2
        ) AS no_show_percentage

    FROM doctors d
    LEFT JOIN appointments a
        ON d.doctor_id = a.doctor_id
    LEFT JOIN billing b
        ON a.appointment_id = b.appointment_id

    GROUP BY 
        d.doctor_id,
        d.doctor_name,
        d.specialization
)
SELECT 
    RANK() OVER (
        ORDER BY paid_revenue DESC
    ) AS doctor_rank,
    doctor_name,
    specialization,
    completed_appointments,
    paid_revenue,
    no_show_percentage
FROM doctor_stats
ORDER BY doctor_rank; 

-- =======================================================================================================
use healthcare_analytics;
select count(*) as total_patients 
from patients; -- 60

SELECT COUNT(*) AS total_doctors
FROM doctors; -- 20

SELECT COUNT(*) AS total_appointments
FROM appointments; -- 191

SELECT SUM(amount) AS paid_revenue
FROM billing
WHERE payment_status = 'Paid'; -- 302050

SELECT
    ROUND(
        SUM(CASE 
                WHEN payment_status = 'Paid' THEN amount 
                ELSE 0 
            END) / SUM(amount) * 100,
        2
    ) AS collection_rate
FROM billing; -- 74.46

SELECT
    ROUND(
        SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS completion_rate
FROM appointments; -- 77.49

SELECT
    ROUND(
        SUM(CASE WHEN status = 'No-Show' THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS no_show_rate
FROM appointments; -- 9.95






