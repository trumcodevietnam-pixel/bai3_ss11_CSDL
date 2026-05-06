CREATE DATABASE bai3;
USE bai3;

CREATE TABLE Bills (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_type VARCHAR(20),
    total_cost DECIMAL(15,2)
);

INSERT INTO Bills (patient_type, total_cost) VALUES
('BHYT', 1000000),
('VIP', 2000000),
('THUONG', 1500000),
('VIP', -500000); -- dữ liệu lỗi để test

DELIMITER //

CREATE PROCEDURE Calculate_FinalBill(
    IN p_total_cost DECIMAL(15,2),
    IN p_patient_type VARCHAR(20),
    OUT o_final_amount DECIMAL(15,2),
    OUT o_message VARCHAR(255)
)
BEGIN

    -- Kiểm tra chi phí hợp lệ
    IF p_total_cost < 0 THEN
        SET o_final_amount = 0;
        SET o_message = 'Lỗi: Chi phí không hợp lệ';

    ELSE
        -- Xử lý theo diện bệnh nhân
        IF p_patient_type = 'BHYT' THEN
            SET o_final_amount = p_total_cost * 0.2;

        ELSEIF p_patient_type = 'VIP' THEN
            SET o_final_amount = p_total_cost * 0.9;

        ELSEIF p_patient_type = 'THUONG' THEN
            SET o_final_amount = p_total_cost;

        ELSE
            -- Trường hợp nhập sai loại
            SET o_final_amount = 0;
            SET o_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
        END IF;

        -- Nếu không phải lỗi loại bệnh nhân thì báo thành công
        IF o_message IS NULL THEN
            SET o_message = 'Đã tính toán xong';
        END IF;

    END IF;

END //

DELIMITER ;

-- kiểm thử
-- 'BHYT'
CALL Calculate_FinalBill(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;

-- 'VIP'
CALL Calculate_FinalBill(1000000, 'VIP', @amount, @msg);
SELECT @amount, @msg;

-- 'THUONG'
CALL Calculate_FinalBill(1000000, 'THUONG', @amount, @msg);
SELECT @amount, @msg;

-- Lỗi
CALL Calculate_FinalBill(-500000, 'VIP', @amount, @msg);
SELECT @amount, @msg;
