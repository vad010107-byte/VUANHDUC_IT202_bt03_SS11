-- 1. Xác định Input / Output
--  Input (IN)
p_total_cost DECIMAL(10,2) -- → Tổng chi phí
p_patient_type VARCHAR(10) -- → Diện bệnh nhân (BHYT, VIP, THUONG)
--  Output (OUT)
p_final_amount DECIMAL(10,2) -- → Số tiền phải thu
p_message VARCHAR(255) -- → Thông báo trạng thái

-- Vì cần trả kết quả ra ngoài → dùng OUT

-- 2. Giải pháp
-- Logic xử lý:
-- Nếu chi phí < 0 → lỗi
-- Nếu hợp lệ:
-- BHYT → trả 20%
-- VIP → giảm 10%
-- THUONG → giữ nguyên
-- Gán thông báo
-- 3. Triển khai Stored Procedure (KHÔNG dùng ELSE)
DELIMITER $$

CREATE PROCEDURE TinhChiPhiXuatVien(
    IN p_total_cost DECIMAL(10,2),
    IN p_patient_type VARCHAR(10),
    OUT p_final_amount DECIMAL(10,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    -- Trường hợp lỗi
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    END IF;

    -- BHYT (20%)
    IF p_total_cost >= 0 AND p_patient_type = 'BHYT' THEN
        SET p_final_amount = p_total_cost * 0.2;
        SET p_message = 'Đã tính toán xong';
    END IF;

    -- VIP (giảm 10%)
    IF p_total_cost >= 0 AND p_patient_type = 'VIP' THEN
        SET p_final_amount = p_total_cost * 0.9;
        SET p_message = 'Đã tính toán xong';
    END IF;

    -- THUONG (100%)
    IF p_total_cost >= 0 AND p_patient_type = 'THUONG' THEN
        SET p_final_amount = p_total_cost;
        SET p_message = 'Đã tính toán xong';
    END IF;

END $$

DELIMITER ;
-- 4. Kiểm thử (Test)
-- 1. BHYT
CALL TinhChiPhiXuatVien(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;

-- 2. VIP
CALL TinhChiPhiXuatVien(1000000, 'VIP', @amount, @msg);
SELECT @amount, @msg;

-- 3. THUONG
CALL TinhChiPhiXuatVien(1000000, 'THUONG', @amount, @msg);
SELECT @amount, @msg;

-- 4. Lỗi (chi phí âm)
CALL TinhChiPhiXuatVien(-500000, 'VIP', @amount, @msg);
SELECT @amount, @msg;