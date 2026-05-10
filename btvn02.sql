USE rikkeiclinicdb;
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra OLD.status: nếu bản ghi ĐÃ là 'Completed' trong DB
    -- thì từ chối mọi thao tác UPDATE tiếp theo (dù đổi sang bất kỳ giá trị gì)
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám đã hoàn thành';
    END IF;
END //
DELIMITER ;