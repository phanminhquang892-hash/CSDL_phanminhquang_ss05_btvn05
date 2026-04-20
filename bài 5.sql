
/*
1. Giải pháp kiến trúc:
Sử dụng CASE WHEN để rẽ nhánh logic ngay trong SELECT,
tự động tạo cột ảo Xep_Hang dựa trên total_orders.

2. Xử lý ngoại lệ (NULL):
NULL không thỏa mãn các điều kiện WHEN nên sẽ rơi vào ELSE sẽ được xếp "Bạc".


*/

select 
    user_name as ten_khach_hang,
    case 
        when total_orders > 500 then 'Kim Cương'
        when total_orders >= 100 then 'Vàng'
        else 'Bạc'
    end as xep_hang
from users;