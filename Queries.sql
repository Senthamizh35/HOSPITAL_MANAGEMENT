													-- HOSPITAL_MANAGEMENT--
                                                    
                                                    
	                                --	SELECT,WHERE,ORDER BY,LIKE  --
    
-- 1.Display all patient details

 SELECT * FROM patients;
 
 -- 2.Display only the first name, last name, and phone number of all patients
 
 SELECT first_name, last_name, phone as phone_number from patients;
 
-- 3.Find all female patients

SELECT * FROM patients
WHERE gender = "Female";

-- 4.Display patients who registered after February 1, 2026

SELECT * FROM patients
WHERE registration_date > "2026-02-02";

-- 5.Find patients living in Chennai

SELECT * FROM patients 
WHERE address = "Chennai";

-- 6.Find patients whose first name starts with the letter 'A'

SELECT first_name FROM patients
WHERE first_name LIKE "A%";

-- 7.Display doctors in descending order of consultation fees

SELECT first_name,last_name,consultation_fee FROM doctors
ORDER BY consultation_fee DESC;

										 -- GROUP BY, HAVING, Aggregate Functions, JOINS --
        
-- 8.Find the total number of doctors in each department

SELECT department_name, count(doc.doctor_id) as Total_doctors
FROM doctors doc
INNER JOIN departments as dep
ON dep.department_id = doc.department_id
GROUP BY department_name;

-- 9.Calculate the average consultation fee of doctors

SELECT AVG(consultation_fee) as average_consultation_fee
FROM doctors;

-- 10.Find the highest consultation fee

SELECT MAX(consultation_fee)as highest_fee 
FROM doctors;

-- 11.Count appointments based on their status

SELECT `status`, COUNT(appointment_id) AS status_count FROM
appointments
GROUP BY `status`;

-- 12.Find departments having more than one doctor

SELECT department_name , count(doc.doctor_id) as Total_doctors FROM doctors as doc
INNER JOIN departments as dep
ON dep.department_id = doc.department_id
GROUP BY department_name
HAVING Total_doctors > 1;

-- 13.Calculate the total amount collected through payments

SELECT payment_method,sum(amount_paid) as amount_paid 
FROM payments
GROUP BY payment_method;

-- 14.Display patient names along with their appointment dates

SELECT p.first_name, p.last_name, a.appointment_date FROM patients as p
INNER JOIN appointments as a
ON p.patient_id = a.patient_id;

-- 15.Display patient names, bill amounts, and bill status

SELECT p.first_name,p.last_name,bi.total_amount as bill_amounts,bi.bill_status 
FROM patients as p
LEFT JOIN bills as bi
ON p.patient_id = bi.patient_id;

-- 16.Display doctor names along with their department names

SELECT concat(d.first_name," ",d.last_name) as doctors_name, dep.department_name FROM doctors d
inner join departments dep
ON dep.department_id = d.department_id;

								-- SUBQUERRY, CASE ,WINDOW FUNCTION,TRIGGER --
                                                    
-- 17.Find doctors whose consultation fees are greater than the average consultation feeselect 

SELECT concat(first_name," ",last_name) AS Full_name,consultation_fee, (SELECT AVG(consultation_fee) FROM doctors) AS avg_fee
FROM doctors
WHERE consultation_fee > (SELECT AVG(consultation_fee) FROM doctors)
GROUP BY doctor_id;

-- 18.Find doctors who have no appointments

SELECT d.doctor_id, d.first_name, d.last_name, d.specialization
FROM doctors d
LEFT JOIN appointments a
    ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;

-- 19.Display the total payment received for each bill and calculate the remaining balance

SELECT b.bill_id, b.patient_id, b.final_amount, SUM(p.amount_paid) AS total_payment_received,
b.final_amount - COALESCE(SUM(p.amount_paid), 0) AS remaining_balance
FROM bills b
LEFT JOIN payments p
ON b.bill_id = p.bill_id
GROUP BY
    b.bill_id,
    b.patient_id,
    b.final_amount;
    
-- 20.Calculate total hospital revenue

SELECT SUM(amount_paid) AS total_hospital_revenue
FROM payments
WHERE payment_status = 'Completed';

-- 21.	Rank doctors within each department based on consultation fees

SELECT d.department_name, concat(doc.doctor_id," " <doc.first_name) AS doctors_name, doc.last_name, doc.consultation_fee,
DENSE_RANK() OVER (
			PARTITION BY d.department_id
			ORDER BY doc.consultation_fee DESC
			) AS fee_rank
FROM doctors doc
JOIN departments d
ON doc.department_id = d.department_id;

-- 22.Display each patient's appointment count alongside their name

SELECT p.patient_id, p.first_name, p.last_name, a.appointment_id,
    COUNT(a.appointment_id) OVER (
        PARTITION BY p.patient_id
		) AS total_appointments
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id;

-- 23.Categorize room charges as Expensive, Moderate, or Affordable

SELECT room_id, room_number, room_type, daily_charge,
	CASE
        WHEN daily_charge >= 4000 THEN 'Expensive'
        WHEN daily_charge >= 2000 THEN 'Moderate'
        ELSE 'Affordable'
	END AS charge_category
FROM rooms;

-- 24.Create a procedure to find patients admitted in the hospital

DELIMITER $$

CREATE PROCEDURE GetAdmittedPatients()
BEGIN
SELECT p.patient_id, p.first_name, p.last_name, p.phone, a.admission_date, a.room_id, a.admission_reason, a.admission_status
FROM patients p
    JOIN admissions a
	ON p.patient_id = a.patient_id
	WHERE a.admission_status = 'Admitted';
    
END $$

DELIMITER ;

-- EXECUTE --
		
	CALL GetAdmittedPatients();
    
-- 25.Automatically mark a room as available after discharge

DELIMITER $$

CREATE TRIGGER update_room_after_discharge
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF NEW.admission_status = 'Discharged'
       AND OLD.admission_status <> 'Discharged' THEN
		UPDATE rooms
        SET room_status = 'Available'
        WHERE room_id = NEW.room_id;
END IF;
END $$

DELIMITER ;

-- TEST THE TRIGER --

UPDATE admissions
SET admission_status = 'Discharged', discharge_date = '2026-03-15'
WHERE admission_id = 3;

-- CHECK THE STATUS --

SELECT room_id, room_number, room_status
FROM rooms
WHERE room_id = 5;


    
