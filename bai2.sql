DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Lỗi logic: Đang kiểm tra NEW.status khiến hệ thống chặn cả việc chuyển SANG 'Completed'
    IF NEW.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //

DELIMITER ;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- để đúng trong trường hợp này ta cần phải sử dụng đến old chứ k phải new, ở đây là lấy data cũ chứ không phải là lấy data từ người dùng

DROP TRIGGER PreventStatusRevert; 

DELIMITER //

CREATE TRIGGER PreventStatusRevert 
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Lỗi logic: Đang kiểm tra NEW.status khiến hệ thống chặn cả việc chuyển SANG 'Completed'
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //

DELIMITER ;