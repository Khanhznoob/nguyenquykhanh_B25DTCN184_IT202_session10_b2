CREATE DATABASE HospitalManagement;
USE HospitalManagement;

CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

-- truoc khi danh index
SELECT * FROM Patients WHERE Phone = '090250000';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

-- sau khi danh index 
ALTER TABLE Patients ADD INDEX idx_patients_phone (Phone);

SELECT * FROM Patients WHERE Phone = '090250000';

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

-- tieu chi			| Khi 0 co index | Khi co index
-- toc do tim kiem  | Rất chậm       | Tức thì
-- toc do ghi moi   | Nhanh			 | Chậm hơn vài phần nghìn giây
-- dung luong       | Tối ưu		 | Tốn thêm không gian lưu file Index.