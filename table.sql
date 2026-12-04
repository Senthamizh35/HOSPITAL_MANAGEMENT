
CREATE DATABASE PROJECT_3;

													-- HOSPITAL_MANAGEMENT --
USE PROJECT_3;

				-- TABLE CREATION --

-- 1. PATIENTS

CREATE TABLE patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100),
    address VARCHAR(200),
    registration_date DATE NOT NULL
);

-- 2. DEPARTMENTS

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

-- 3. DOCTORS

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    department_id INT,
    consultation_fee DECIMAL(10,2),
	FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- 4. APPOINTMENTS

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled',
    reason VARCHAR(200),
	FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    
	FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    
	UNIQUE (doctor_id, appointment_date, appointment_time)
);

-- 5. ROOMS

CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(20) UNIQUE NOT NULL,
    room_type VARCHAR(50),
    daily_charge DECIMAL(10,2),
    room_status VARCHAR(20) DEFAULT 'Available'
);

-- 6. ADMISSIONS

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    admission_reason VARCHAR(200),
    admission_status VARCHAR(20) DEFAULT 'Admitted',

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),

    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- 7. TREATMENTS

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT NOT NULL,
    treatment_name VARCHAR(100) NOT NULL,
    treatment_date DATE,
    description VARCHAR(255),
    treatment_cost DECIMAL(10,2),

    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- 8. PRESCRIPTIONS

CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    treatment_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    frequency VARCHAR(50),
    duration VARCHAR(50),
    instructions VARCHAR(200),

    FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
);

-- 9. BILLS

CREATE TABLE bills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    admission_id INT,
    bill_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) DEFAULT 0,
    final_amount DECIMAL(10,2) NOT NULL,
    bill_status VARCHAR(20) DEFAULT 'Unpaid',

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),

    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

-- 10. PAYMENTS

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    bill_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount_paid DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'Completed',

    FOREIGN KEY (bill_id) REFERENCES bills(bill_id)
);

					-- INSERT VALUES ON TABLES --

-- PATIENTS

INSERT INTO patients
(first_name, last_name, gender, date_of_birth, phone, email, address, registration_date)
VALUES
('Arun', 'Kumar', 'Male', '2002-05-14', '9876500001', 'arun@gmail.com', 'Chennai', '2026-01-05'),
('Priya', 'Devi', 'Female', '1998-08-21', '9876500002', 'priya@gmail.com', 'Kanchipuram', '2026-01-08'),
('Rahul', 'Raj', 'Male', '1995-03-12', '9876500003', 'rahul@gmail.com', 'Vellore', '2026-01-10'),
('Divya', 'Sri', 'Female', '2000-11-25', '9876500004', 'divya@gmail.com', 'Chengalpattu', '2026-01-12'),
('Karthik', 'Raja', 'Male', '1989-07-19', '9876500005', 'karthik@gmail.com', 'Tambaram', '2026-01-15'),
('Sneha', 'Lakshmi', 'Female', '1997-02-09', '9876500006', 'sneha@gmail.com', 'Chennai', '2026-02-01'),
('Vijay', 'Kumar', 'Male', '1985-09-30', '9876500007', 'vijay@gmail.com', 'Tiruvallur', '2026-02-05'),
('Meena', 'Kumari', 'Female', '1992-12-17', '9876500008', 'meena@gmail.com', 'Kanchipuram', '2026-02-10'),
('Sanjay', 'Ravi', 'Male', '2001-06-22', '9876500009', 'sanjay@gmail.com', 'Chennai', '2026-02-15'),
('Kavya', 'Priya', 'Female', '1999-04-11', '9876500010', 'kavya@gmail.com', 'Vellore', '2026-02-20');

-- DEPARTMENTS

INSERT INTO departments
(department_name, location)
VALUES
('Cardiology', 'Block A - First Floor'),
('Neurology', 'Block B - Second Floor'),
('Orthopedics', 'Block C - First Floor'),
('Dermatology', 'Block D - Ground Floor'),
('General Medicine', 'Block A - Ground Floor');

-- DOCTORS

INSERT INTO doctors
(first_name, last_name, specialization, phone, email, department_id, consultation_fee)
VALUES
('Ramesh', 'Kumar', 'Heart Specialist', '9876510001', 'ramesh@hospital.com', 1, 800.00),
('Anitha', 'Devi', 'Neurologist', '9876510002', 'anitha@hospital.com', 2, 1000.00),
('Suresh', 'Raj', 'Bone Specialist', '9876510003', 'suresh@hospital.com', 3, 700.00),
('Lakshmi', 'Priya', 'Skin Specialist', '9876510004', 'lakshmi@hospital.com', 4, 600.00),
('Prakash', 'Ravi', 'General Physician', '9876510005', 'prakash@hospital.com', 5, 500.00),
('Deepa', 'Shankar', 'Cardiologist', '9876510006', 'deepa@hospital.com', 1, 900.00),
('Manoj', 'Kumar', 'Neurologist', '9876510007', 'manoj@hospital.com', 2, 850.00),
('Revathi', 'Devi', 'General Physician', '9876510008', 'revathi@hospital.com', 5, 550.00);

-- APPOINTMENTS

INSERT INTO appointments
(patient_id, doctor_id, appointment_date, appointment_time, status, reason)
VALUES
(1, 1, '2026-03-01', '09:00:00', 'Completed', 'Chest discomfort'),
(2, 2, '2026-03-02', '10:00:00', 'Completed', 'Headache'),
(3, 3, '2026-03-03', '11:00:00', 'Completed', 'Knee pain'),
(4, 4, '2026-03-04', '09:30:00', 'Completed', 'Skin allergy'),
(5, 5, '2026-03-05', '10:30:00', 'Completed', 'Fever'),
(6, 6, '2026-03-06', '11:00:00', 'Completed', 'Heart checkup'),
(7, 7, '2026-03-07', '12:00:00', 'Completed', 'Migraine'),
(8, 8, '2026-03-08', '09:00:00', 'Completed', 'General checkup'),
(9, 1, '2026-03-09', '10:00:00', 'Scheduled', 'Heart checkup'),
(10, 3, '2026-03-10', '11:30:00', 'Scheduled', 'Back pain'),
(1, 5, '2026-03-11', '12:00:00', 'Cancelled', 'Cold and cough'),
(2, 4, '2026-03-12', '14:00:00', 'Completed', 'Skin irritation');

-- ROOMS

INSERT INTO rooms
(room_number, room_type, daily_charge, room_status)
VALUES
('101', 'General Ward', 1000.00, 'Occupied'),
('102', 'General Ward', 1000.00, 'Available'),
('201', 'Private Room', 2500.00, 'Occupied'),
('202', 'Private Room', 2500.00, 'Available'),
('301', 'ICU', 5000.00, 'Occupied'),
('302', 'ICU', 5000.00, 'Available');

-- ADMISSIONS

INSERT INTO admissions
(patient_id, room_id, admission_date, discharge_date, admission_reason, admission_status)
VALUES
(1, 1, '2026-03-01', '2026-03-04', 'Heart observation', 'Discharged'),
(3, 3, '2026-03-03', '2026-03-07', 'Knee treatment', 'Discharged'),
(5, 5, '2026-03-05', NULL, 'Critical care observation', 'Admitted'),
(7, 2, '2026-03-07', '2026-03-09', 'Migraine observation', 'Discharged'),
(9, 4, '2026-03-09', NULL, 'Medical observation', 'Admitted');

-- TREATMENTS

INSERT INTO treatments
(appointment_id, treatment_name, treatment_date, description, treatment_cost)
VALUES
(1, 'ECG Test', '2026-03-01', 'Heart electrical activity test', 1200.00),
(2, 'Neurological Examination', '2026-03-02', 'Nerve system examination', 1500.00),
(3, 'X-Ray', '2026-03-03', 'Knee joint examination', 800.00),
(4, 'Skin Treatment', '2026-03-04', 'Allergy treatment', 900.00),
(5, 'Blood Test', '2026-03-05', 'Complete blood count', 600.00),
(6, 'ECG Test', '2026-03-06', 'Cardiac evaluation', 1300.00),
(7, 'MRI Scan', '2026-03-07', 'Brain examination', 4500.00),
(8, 'Health Checkup', '2026-03-08', 'General health assessment', 1000.00),
(9, 'Heart Screening', '2026-03-09', 'Routine heart screening', 1800.00),
(12, 'Allergy Test', '2026-03-12', 'Skin allergy evaluation', 1100.00);

-- PRESCRIPTIONS

INSERT INTO prescriptions
(treatment_id, medicine_name, dosage, frequency, duration, instructions)
VALUES
(1, 'Medicine A', '10 mg', 'Once daily', '5 days', 'After food'),
(1, 'Medicine B', '5 mg', 'Twice daily', '3 days', 'After food'),
(2, 'Medicine C', '250 mg', 'Twice daily', '5 days', 'After food'),
(3, 'Medicine D', '200 mg', 'Once daily', '3 days', 'After food'),
(4, 'Medicine E', '10 mg', 'Once daily', '7 days', 'As prescribed'),
(5, 'Medicine F', '500 mg', 'Twice daily', '3 days', 'After food'),
(6, 'Medicine A', '10 mg', 'Once daily', '5 days', 'After food'),
(7, 'Medicine G', '100 mg', 'Once daily', '5 days', 'As prescribed'),
(8, 'Medicine H', '1 tablet', 'Once daily', '3 days', 'After food'),
(9, 'Medicine B', '5 mg', 'Twice daily', '5 days', 'After food'),
(10, 'Medicine E', '10 mg', 'Once daily', '7 days', 'As prescribed'),
(10, 'Medicine I', '1 tablet', 'Once daily', '3 days', 'After food');

-- BILLS

INSERT INTO bills
(patient_id, admission_id, bill_date, total_amount, discount, final_amount, bill_status)
VALUES
(1, 1, '2026-03-04', 5000.00, 500.00, 4500.00, 'Paid'),
(2, NULL, '2026-03-02', 2500.00, 200.00, 2300.00, 'Paid'),
(3, 2, '2026-03-07', 8000.00, 500.00, 7500.00, 'Paid'),
(4, NULL, '2026-03-04', 3000.00, 0.00, 3000.00, 'Unpaid'),
(5, 3, '2026-03-10', 15000.00, 1000.00, 14000.00, 'Partial'),
(6, NULL, '2026-03-06', 4000.00, 500.00, 3500.00, 'Paid'),
(7, 4, '2026-03-09', 6000.00, 500.00, 5500.00, 'Paid'),
(9, 5, '2026-03-12', 9000.00, 1000.00, 8000.00, 'Partial');

-- PAYMENTS

INSERT INTO payments
(bill_id, payment_date, amount_paid, payment_method, payment_status)
VALUES
(1, '2026-03-04', 4500.00, 'UPI', 'Completed'),
(2, '2026-03-02', 2300.00, 'Cash', 'Completed'),
(3, '2026-03-07', 7500.00, 'Card', 'Completed'),
(4, '2026-03-04', 1000.00, 'Cash', 'Completed'),
(5, '2026-03-10', 5000.00, 'UPI', 'Completed'),
(5, '2026-03-11', 4000.00, 'Card', 'Completed'),
(6, '2026-03-06', 3500.00, 'UPI', 'Completed'),
(7, '2026-03-09', 5500.00, 'Cash', 'Completed'),
(8, '2026-03-12', 3000.00, 'Card', 'Completed'),
(8, '2026-03-13', 2000.00, 'UPI', 'Completed');
