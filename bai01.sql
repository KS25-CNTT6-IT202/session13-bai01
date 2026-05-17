UPDATE Appointments
SET appointment_date = '2025-01-15 09:00:00'
WHERE appointment_id = 104;


/* 
	hiện tại trong đoạn code của đề bài bạn này làm đang nhầm lẫn giữa câu lênhj OLD và NEW
    NEW là giá trị mới mà tiếp viên nhập vào
    OLD là giá trị cũ trước khi cập nhật
    Trigger hiện tại chỉ kiểm tra OLD.appointment_date < NOW(), tức là ngày cũ so với hiện tại. Vì ngày cũ vốn hợp lệ, hệ thống bỏ qua, dẫn đến việc ngày mới (NEW) có thể rơi vào quá khứ mà không bị chặn.
*/

-- sửa lỗi
DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra ngày giờ mới phải nằm ở tương lai
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không thể dời lịch khám về thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;
