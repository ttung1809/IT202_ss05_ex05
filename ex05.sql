-- =====================================
-- Auto Tagging Khách Hàng theo Độ Trung Thành
-- Xử lý đầy đủ: logic rẽ nhánh + NULL safety
-- =====================================
SELECT
    Ten_Khach_Hang,
    CASE
        WHEN total_orders IS NULL   THEN 'Chưa xếp hạng'  -- Khách mới, chưa có dữ liệu
        WHEN total_orders > 500     THEN 'Kim Cương'       -- Trên 500 đơn
        WHEN total_orders >= 100    THEN 'Vàng'            -- Từ 100 đến 500 đơn
        ELSE                             'Bạc'             -- Dưới 100 đơn
    END AS Xep_Hang
FROM Users
ORDER BY total_orders DESC NULLS LAST;  -- Đẩy NULL xuống cuối cho báo cáo gọn