DELIMITER //
CREATE PROCEDURE SeedPatients( )
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT( '090', i), FLOOR(RAND( )*100), 'Ho Chi Minh City' );
SET i = i + 1;
END WHILE;
END //
DELIMITER ;

CALL SeedPatients( );
CREATE INDEX idx_seedPatients ON Patients(Phone);