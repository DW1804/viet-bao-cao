# Quy tắc chỉnh sửa phần Nghiệp vụ & Odoo ERP — KLTN SupplyForge AI

## 1. Phạm vi (BẮT BUỘC)
- `phan-cua-vu.md`: File làm việc chính để sửa theo R1–R6 trong `YEU-CAU.md` (BAO GỒM cả Mục 4.6).
- `bao-cao.md`: File khóa luận tổng của 2 người — TUYỆT ĐỐI KHÔNG viết lại từ đầu hoặc sửa bất kỳ chương/mục nào không nằm trong `phan-cua-vu.md` (phần của Nguyễn Đại Tùng).
- Khi ghép từ `phan-cua-vu.md` sang `bao-cao.md`: CHỈ thay thế đúng nội dung các mục tương ứng bằng thao tác sửa cục bộ (patch), GIỮ NGUYÊN toàn bộ đường dẫn/thẻ chèn ảnh sẵn có của `bao-cao.md`.
- Lưu ý riêng cho Mục 4.6:
  - Xóa dòng lỗi thời "giữ chỗ chờ cho ... Mục 4.6" ở Bảng 1.1 khi rà R4.
  - Kiểm tra lại sự lệch nhau giữa chữ minh họa `SKU-2001` (108 ngày) và ảnh Hình 4.9 đang hiển thị `SKU-1001` (218 ngày) — đánh dấu để người dùng chốt sửa cho khớp.
- BẢO VỆ NGUYÊN VẸN (không xóa, không đổi số):
  1. Toàn bộ số liệu định lượng (VD: 940/1.335 SKU, 88/1.335 = 6,59%, GR-B06V1, bảng giá 499k/1.290k/3.900k/199k, 50/50, 51/51, BCR 0,77/1,82/2,62, 97,5%, 109.250.000đ...).
  2. Các quy ước tin cậy học thuật: `[ST]`, `[TT]`, `[GD]`, `[ĐX]`.
  3. Đoạn giữ chỗ khảo sát: `[CẦN BỔ SUNG TRƯỚC KHI NỘP — Số liệu khảo sát nhà bán hàng (Mục 2.2 cũ)]`.
  4. Ảnh chụp giao diện/BPMN có sẵn (`Hình 4.1`–`4.20`, `Hình 5.1`–`5.2`): chỉ giữ nguyên vị trí và chú thích (trừ chỉnh lỗi số hiệu dẫn chiếu nếu sai).
  5. Mã nguồn & tên bảng SQL trong **Phụ lục I** và **Phụ lục II** (R3 chỉ áp dụng cho văn xuôi thân bài).

## 2. Chi tiết áp dụng từng yêu cầu (R1–R6)
- **R1 (Chuyển bảng ma trận / sơ đồ phức tạp thành vị trí chèn hình):**
  - Chuyển các bảng ma trận/luồng chữ dày thành khối đánh dấu:
    `[CHÈN HÌNH X.X — Tên sơ đồ | Nội dung cần vẽ: ... | Chú thích: ...]`
  - GIỮ NGUYÊN các bảng số liệu/tiêu chí gọn (`Bảng 5.1`, `5.2`, `5.3`, `Bảng 4.3`, `Bảng PL-1`). Với các bảng lưỡng tính (`Bảng 4.1`, `4.4`, `4.5`, `4.7`, `5.4`), trình bày phương án trong bước Lập kế hoạch chờ người dùng duyệt trước khi xóa bảng.
- **R2 (Ma trận truy vết & mã kiểm thử):**
  - Bổ sung bảng/khối chú thích ý nghĩa từng mã kiểm thử (`C1–C3`, `C4–C15`, `D1–D14`, `S1–S5`, `A0–A6`, `T1–T7`, `Q1–Q6`) ngay trước Ma trận truy vết.
  - Phân biệt rõ bằng cách gọi khác nhau giữa phép kiểm tự động (`C1/C2`, `Q1–Q6`) với quy tắc nghiệp vụ (`[C1]/[C2]`, `ERP-Q1..Q5`).
  - CHỈ lấy định nghĩa từ `phan-cua-vu.md` hoặc `tai-lieu/`. Tuyệt đối KHÔNG tự bịa nội dung phép kiểm nếu không thấy nguồn — gắn `[CẦN BỔ SUNG TỪ VERIFY_FINAL.SQL]`.
- **R3 (Thuật ngữ & ký hiệu trong văn xuôi thân bài):**
  - Loại bỏ tên biến, trường DB, tên hàm, đường dẫn endpoint thô trong văn xuôi (như `x_erp_reject_reason`, `x_audit_by`, `crm.lead`, `sf.risk.snapshot`, `_sf_create_activity_safe`, `cr.postcommit.add`, `sudo()`, `is_won = True`, `vanhanh.products`, `sales_team.group_sale_manager`...). Diễn đạt lại bằng tiếng Việt học thuật tự nhiên.
  - Chỉ mở ngoặc tiếng Anh ở lần xuất hiện đầu tiên khi thuật ngữ thật sự cần thiết.
- **R4 (Mã Git & dấu vết nháp/AI):**
  - Xóa sạch toàn bộ mã commit (`c68f4f0`, `e5d0794`, `ccbe0b5`, `efcab58`, `2781807`, `4704589`), tag (`dx-hotfix-20261216-final`), và câu/nhãn thừa kiểu bản nháp (như lặp tiêu đề *"Ghi nhận giới hạn UAT: Giới hạn phương pháp luận của UAT:"*).
  - Lưu ý giữ phân biệt nhất quán giữa tên nền tảng (`SupplyForge AI`) và tên cơ sở dữ liệu (nếu cần nhắc).
- **R5 (Cô đọng đúng scope) & R6 (Thuần Việt mạch lạc):**
  - Cắt chi tiết kỹ thuật vụn trong thân bài (VD: số port `8082`, số ký tự `1.110`, mã `id` nội bộ `id 2/7/11/12/13/30/40`, chuỗi SHA-256 dài 64 ký tự — có thể chuyển xuống Phụ lục nếu cần giữ bằng chứng).
  - Rà soát và sửa các lỗi đánh số dẫn chiếu bảng/hình/mục bị lệch.

## 3. Báo cáo sau mỗi đợt sửa
- Liệt kê ngắn gọn đã sửa những gì theo từng mã R*, kèm danh sách mọi chỗ còn gắn `[CẦN BỔ SUNG...]`.