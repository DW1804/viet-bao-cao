**Bảng 1.1. Thông tin nhóm thực hiện và phạm vi bản ghép**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Hạng mục**                       **Nội dung**
  ---------------------------------- --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Giảng viên hướng dẫn               ThS. Tạ Việt Phương

  Sinh viên thực hiện                1\. Nguyễn Đại Tùng (23521742) --- Lõi Học máy, XAI & Nền tảng SupplyForge AI\
                                     2\. Đỗ Văn Vũ (23521804) --- Phân tích Nghiệp vụ, Tích hợp Odoo ERP & Đánh giá kinh tế

  Mục đích tài liệu này              Cô đọng 21 chương báo cáo kỹ thuật Odoo ERP thành các cụm chuẩn học thuật để ghép trực tiếp vào khung 6 chương KLTN chung; đã đồng bộ thuật ngữ, tách rõ hai bối cảnh dữ liệu và giữ chỗ chờ cho Mục khảo sát & Mục 4.6.

  Ngày chuẩn bị bản ghép             Tháng 12/2026 (đồng bộ bản chốt Odoo tag dx-hotfix-20261216-final, commit c68f4f0)
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Bảng 1.2. Quy ước ký hiệu dùng xuyên suốt phần Nghiệp vụ & ERP**

  --------------------------------------------------------------------------------------------------------------------------------------
  **Ký hiệu**                        **Ý nghĩa**
  ---------------------------------- ---------------------------------------------------------------------------------------------------
  \[ST\]                             Số thật, đọc trực tiếp từ cơ sở dữ liệu SupplyForceAI hoặc tập dữ liệu gốc vanhanh.products.

  \[TT\]                             Tham chiếu mặt bằng giá niêm yết công khai trên thị trường (hạ tầng đám mây, bản quyền phần mềm).

  \[GD\]                             Giả định --- chưa có dữ liệu vận hành thực tế, trình bày dưới dạng mô hình phân tích khả thi.

  \[ĐX\]                             Thiết kế đã hoàn chỉnh về mặt lập luận nhưng chưa triển khai trong phạm vi khóa luận.
  --------------------------------------------------------------------------------------------------------------------------------------

# PHẦN 1. NỘI DUNG BỔ SUNG CHO CHƯƠNG 1 --- GIỚI THIỆU

## 1.3.2. Mục tiêu cụ thể (Bổ sung mục tiêu tích hợp vận hành & khả thi)

- Mô hình hóa quy trình quản lý tồn kho hiện tại (AS-IS) và mục tiêu (TO-BE), đặc tả ánh xạ dữ liệu đa nguồn (SF-DM-001), đồng thời cấu hình và phát triển phân hệ quản trị dịch vụ trên nền tảng Odoo 18 Community (module sf_risk_snapshot) có cơ chế kiểm soát kép ở tầng dữ liệu, nhật ký giao dịch bất biến và quản trị thuê bao định kỳ.

- Kiểm thử chấp nhận (UAT), xác minh khả năng tái lập cấu hình của phân hệ Odoo ERP và xây dựng mô hình đánh giá chi phí -- lợi ích (tách biệt góc nhìn nhà cung cấp và nhà bán hàng) làm cơ sở cho khả năng áp dụng thực tiễn tại nhóm nhà bán hàng SME Việt Nam.

## 1.3.3. Câu hỏi nghiên cứu (Bổ sung RQ5)

**RQ5.** Hệ thống hỗ trợ quyết định nhận diện rủi ro hàng bán chậm cần được tích hợp vào quy trình vận hành CRM/ERP như thế nào (về phân quyền kiểm soát kép, ánh xạ dữ liệu, đồng bộ hai chiều và quản trị thuê bao) để bảo đảm tính nhất quán dữ liệu, khả năng truy vết và tính khả thi kinh tế đối với nhà bán hàng SME?

## 1.4.2 -- 1.4.3. Phân định hai bối cảnh dữ liệu và cầu nối thang đo rủi ro

Để bảo đảm tính chặt chẽ khoa học giữa phần nghiên cứu mô hình và phần tích hợp vận hành ERP, khóa luận tách bạch rõ hai bối cảnh dữ liệu và hai cấp độ rủi ro:

- **Bối cảnh thực nghiệm mô hình (cấp SKU --- 4 mức):** Trong tập dữ liệu giao dịch Shopee ngành Mẹ & Bé (22/04/2021 -- 15/12/2025, 940 SKU có giao dịch trên tổng số 1.335 sản phẩm), dữ liệu không có lịch sử tồn kho theo thời điểm và chỉ 88/1.335 sản phẩm (6,59%) có ghi nhận giá vốn gốc (1.247 giá trị còn lại được điền bổ sung). Do đó, mọi kết luận thực nghiệm mô hình ở Chương 3 và Mục 5.2 dừng ở proxy rủi ro lượng giao dịch ghi nhận thấp trong 60 ngày tới ở cấp từng SKU theo bốn mức: CRITICAL, HIGH_RISK, MEDIUM_RISK và LOW_RISK; không suy diễn thành tồn kho dư thừa hay quan hệ nhân quả từ SHAP.

- **Bối cảnh vận hành tích hợp ERP (cấp cửa hàng --- 3 mức churn_risk):** Khi nhà bán hàng kết nối hệ thống quản trị của họ (Odoo khách hàng, quyền chỉ đọc tối thiểu 6 mô hình gồm tồn kho thực tế stock.quant và chi tiết đơn bán .order.line) với SupplyForge AI, phân hệ quản trị nội bộ (Odoo back-office SupplyForceAI) tiếp nhận bản ghi tổng hợp rủi ro ở cấp cửa hàng (tenant). Tại cấp cửa hàng, chỉ số rủi ro rời bỏ (churn_risk) được tổng hợp thành ba mức dựa trên tỷ lệ phần trăm SKU rơi vào trạng thái CRITICAL: Cao (≥ 40%), Trung bình (20% -- \< 40%) và Thấp (\< 20%). Các phân tích định lượng thiệt hại vốn tồn (Mục 4.2.1) và mô hình chi phí -- lợi ích (Mục 5.5) được đặt trong bối cảnh vận hành có dữ liệu tồn kho/giá vốn và gắn nhãn giả định \[GD\] tường minh.

## 1.5. Cập nhật tóm tắt Chương 4 và Chương 5 trong Cấu trúc khóa luận

- **Chương 4 -- Thiết kế và triển khai hệ thống:** Ngoài kiến trúc và triển khai lõi SupplyForge AI (nhập liệu, đặc trưng, dự báo, SHAP, API, Frontend, giám sát), chương bổ sung đầy đủ phần phân tích nghiệp vụ AS-IS/TO-BE, đặc tả ánh xạ dữ liệu SF-DM-001 và thiết kế, cấu hình, tích hợp phân hệ quản trị Odoo 18 ERP (Mục 4.1.2--4.2, 4.3.1.1, 4.5.1, 4.5.2.2, 4.8--4.9).

- **Chương 5 -- Đánh giá, kết quả và thảo luận:** Bổ sung kết quả kiểm thử chấp nhận (UAT) và khả năng tái lập phân hệ Odoo ERP (Mục 5.4), mô hình đánh giá chi phí -- lợi ích và khả năng áp dụng thực tiễn (Mục 5.5), cùng thảo luận tổng hợp mười bài học kỹ thuật từ quá trình triển khai tích hợp (Mục 5.6).

# PHẦN 2. CÁC MỤC THUỘC CHƯƠNG 4 --- PHÂN TÍCH NGHIỆP VỤ, KIẾN TRÚC TÍCH HỢP VÀ PHÂN HỆ ODOO ERP

## 4.1.2. Các bên liên quan, vai trò người dùng và bối cảnh sử dụng

Hệ thống phục vụ đồng thời hai nhóm bối cảnh: (i) nhà bán hàng thương mại điện tử SME (quy mô khoảng 80--1.000 SKU, ngành Mẹ & Bé, Tạp hóa, Thời trang) cần nhận diện sớm SKU có rủi ro bán chậm để rà soát tồn kho; và (ii) đội ngũ vận hành dịch vụ nội bộ trên Odoo back-office gồm ba vai trò tách biệt nhằm bảo đảm kiểm soát kép (Bảng 4.2).

**Bảng 4.1. Phân vai các bên liên quan và quyền hạn chính trong quy trình vận hành**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Tác nhân**                             **Hệ thống tương tác**                     **Vai trò nghiệp vụ**                                                                                        **Giới hạn quyền hạn**
  ---------------------------------------- ------------------------------------------ ------------------------------------------------------------------------------------------------------------ ---------------------------------------------------------------------------------
  Nhà bán hàng (Seller)                    Frontend SupplyForge AI / Odoo của khách   Cung cấp dữ liệu (CSV hoặc cấp quyền chỉ đọc ERP), rà soát cảnh báo và ra quyết định xả hàng / ngừng nhập.   Không truy cập back-office; tự chịu trách nhiệm phê duyệt hành động kinh doanh.

  Nhân viên kinh doanh (Sales)             Odoo back-office (CRM)                     Tiếp nhận yêu cầu kết nối ERP, kiểm tra chất lượng dữ liệu đầu vào (Audit), cập nhật thông tin cơ hội.       Không được duyệt sang giai đoạn Đã duyệt (chặn bởi Quy tắc 17 và 19).

  Trưởng nhóm kinh doanh (Sales Manager)   Odoo back-office (CRM)                     Phê duyệt cấp quyền kết nối ERP sau khi kiểm tra đủ điều kiện.                                               Không được tự duyệt cơ hội do chính mình kiểm tra (Quy tắc 17).

  Bộ phận vận hành (Ops)                   Odoo back-office & hạ tầng kết nối         Thực hiện cấp quyền kỹ thuật, kích hoạt hợp đồng thuê bao và theo dõi cảnh báo quá hạn.                      Thao tác theo tác vụ sinh tự động; không được xóa nhật ký rủi ro.
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## 4.1.3. Tổ chức yêu cầu theo BABOK và nguyên tắc kiểm chứng ba lớp

Tài liệu đặc tả yêu cầu nghiệp vụ (SF-EP-001) được tổ chức theo mạch chuẩn hóa của BABOK: mục tiêu → phạm vi → tác nhân → yêu cầu chức năng (FR) → yêu cầu phi chức năng (NFR) → kịch bản chấp nhận (UAT) → ma trận truy vết. Để khắc phục tình trạng cấu hình lưu được trên giao diện nhưng sai hành vi thực tế, mọi hạng mục cấu hình và tích hợp ERP phải vượt qua ba lớp kiểm chứng tuần tự (Bảng 4.3) trước khi ghi nhận hoàn thành.

**Bảng 4.2. Nguyên tắc kiểm chứng ba lớp (L1/L2/L3) cho phân hệ ERP**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Lớp**           **Câu hỏi kiểm chứng**                            **Phương thức xác minh**                                                **Xử lý khi không đạt**
  ----------------- ------------------------------------------------- ----------------------------------------------------------------------- --------------------------------------
  L1 · Tồn tại      Cấu hình có thực sự lưu bền vững trong DB?        Lưu không báo lỗi đỏ; tải lại trang và truy vấn SQL kiểm tra giá trị.   Ghi THẤT BẠI (không ghi \'đã thử\').

  L2 · Hành vi      Hệ thống có thực thi đúng logic nghiệp vụ?        Chạy kịch bản kiểm thử hành vi và phép kiểm phá thử (negative test).    Ghi CHƯA XÁC NHẬN.

  L3 · Bằng chứng   Người khác có đối chiếu lại độc lập được không?   Lưu ảnh chụp màn hình có chú thích (EV-xx) và nhật ký chạy script.      Không tính vào kết quả bàn giao.
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## 4.2. Phân tích nghiệp vụ và đặc tả yêu cầu

### 4.2.1. Quy trình hiện tại (AS-IS), quy trình mục tiêu (TO-BE) và lượng hóa vấn đề

Khảo sát thực tế nhóm nhà bán hàng SME cho thấy vấn đề cốt lõi không nằm ở việc thiếu dữ liệu giao dịch, mà ở ba trục đứt gãy độc lập khiến dữ liệu không dùng được để ra quyết định sớm: (1) Độ trễ cao (30--90 ngày mới tổng hợp báo cáo cuối tháng/quý); (2) Độ phân giải thô (phát hiện ở mức lô hàng thay vì từng mã SKU); và (3) Thiếu khả năng giải thích (không rõ tín hiệu liên quan, buộc chủ shop giảm giá đồng loạt theo cảm tính).

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **\[CẦN BỔ SUNG TRƯỚC KHI NỘP --- Số liệu khảo sát nhà bán hàng (Mục 2.2 cũ)\]\**
  Chèn bảng tổng hợp số liệu khảo sát thực tế nhà bán hàng SME tại đây sau khi hoàn tất đối soát phiếu khảo sát (tổng số seller tiếp cận, cỡ mẫu phản hồi hợp lệ, tỷ lệ công cụ quản lý đang dùng, tỷ lệ phải xả hàng, mức độ sẵn sàng cung cấp dữ liệu mẫu/audit miễn phí và ghi chú làm sạch dữ liệu).

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Quy trình hiện tại (AS-IS, Hình 4.1) gồm bảy bước tuyến tính một chiều, không có cổng quyết định hay vòng phản hồi, đồng thời chịu tác động làm lệch sổ sách từ bốn nhánh phụ: nhập hàng theo lô lớn (ghi khi hàng về, không thấy trước nguy cơ dư), đổi trả/hàng hoàn (thường không ghi sổ), kiểm kê định kỳ (chỉ điều chỉnh số mà không truy nguyên nhân) và bán sỉ xả hàng ngoài báo cáo chính.

![](media/image3.png){width="6.0in" height="3.30826990376203in"}

*Hình 4.1. Sơ đồ luồng công việc quy trình quản lý tồn kho hiện tại (AS-IS) và bốn nhánh phụ gây lệch sổ sách.*

Để minh họa tác động kinh tế của độ trễ phát hiện trong bối cảnh vận hành có dữ liệu tồn kho và giá vốn, xét một mã hàng thực tế từ tập dữ liệu Shopee Mẹ & Bé (vanhanh.products): mã GR-B06V1 (Máy xay đa năng Bear 600ml), giá niêm yết 740.000 đồng, giá vốn 385.000 đồng, tồn kho khả dụng 87 chiếc \[ST\] (vốn tồn = 33.495.000 đồng). Tại ngày kết xuất 15/12/2025, mã này đã ở trạng thái ngừng hiển thị (UNLIST) và không cập nhật trong 225 ngày (\~7,5 tháng). Áp dụng mô hình chi phí vốn 10%/năm và lưu kho 1,5%/tháng \[GD\], việc phát hiện sớm hơn 4 tháng (kẹt 2 tháng, xả nhanh thu hồi 85% giá vốn thay vì kẹt 6 tháng phải xả sỉ thu hồi 60% giá vốn) giúp giảm tổng thiệt hại ước tính từ 18.087.300 đồng xuống 6.587.350 đồng --- tiết kiệm khoảng 11.499.950 đồng (\~34,3% vốn tồn của riêng mã này). Đáng chú ý, thống kê toàn bộ 1.335 sản phẩm cho thấy chỉ 88 sản phẩm (6,59%) có giá vốn gốc (khớp với 1.247 giá trị điền bổ sung ở Mục 3.2.3), khẳng định thiếu dữ liệu giá vốn là rào cản trực tiếp khiến nhà bán hàng khó lượng hóa thiệt hại.

Quy trình mục tiêu (TO-BE, Hình 4.2) được mô hình hóa bằng chuẩn BPMN 2.0 với ba bể hệ thống độc lập (Odoo của khách --- chỉ đọc; SupplyForge AI --- chủ sở hữu dữ liệu phân tích; Odoo back-office SupplyForceAI --- quản trị CRM/thuê bao) và một bể tác nhân (Nhà bán hàng). Quy trình bổ sung bốn cổng quyết định (G1: đủ trường bắt buộc; G2: điểm rủi ro ≥ ngưỡng; G3: có lý giải khả dụng; G4: người dùng chấp nhận hành động). Đường nét đứt đỏ từ Odoo back-office sang SupplyForge AI được giữ tường minh nhằm phản ánh trung thực ranh giới tự động hóa: luồng dữ liệu phân tích đã tự động, còn luồng đẩy quyền lợi/hạn mức đã triển khai webhook outbound phía Odoo (Phase 4) và chờ đầu nhận Redis phía AI \[ĐX\].

![](media/image14.png){width="6.0in" height="4.795497594050744in"}

*Hình 4.2. Sơ đồ BPMN 2.0 quy trình mục tiêu (TO-BE) gồm ba hệ thống và một tác nhân.*

**Bảng 4.3. Đối chiếu cải thiện theo ba trục từ quy trình AS-IS sang TO-BE**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Trục đánh giá**     **Hiện trạng (AS-IS)**      **Mục tiêu (TO-BE)**                                      **Cơ chế tạo cải thiện**
  --------------------- --------------------------- --------------------------------------------------------- -------------------------------------------------------------------------
  Độ trễ phát hiện      30--90 ngày (chờ cuối kỳ)   ≤ 1 ngày                                                  Đồng bộ tăng dần 15 phút/lần + tính toán rủi ro định kỳ.

  Độ phân giải          Mức lô hàng                 Mức từng mã SKU (4 mức) & tổng hợp cấp cửa hàng (3 mức)   Lưới ngày--SKU liên tục + phân loại 4 mức rủi ro SKU.

  Khả năng giải thích   Không có (cảm tính)         Đóng góp đặc trưng SHAP + gói bằng chứng có kiểm soát     TreeSHAP + đối chiếu quy tắc nghiệp vụ trước khi người dùng quyết định.
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### 4.2.2 -- 4.2.3. Yêu cầu chức năng, phi chức năng và các điều chỉnh từ thực tế cấu hình

Bộ đặc tả SF-EP-001 gồm chín yêu cầu chức năng cốt lõi (FR-EP-01 đến FR-EP-12, các mã khuyết 02/03/10/11 thuộc phân hệ AI ngoài phạm vi Odoo) và năm yêu cầu phi chức năng (NFR-01 đến NFR-05). Toàn bộ yêu cầu thuộc phạm vi Odoo đều đạt trạng thái hoàn thành ở tầng cấu hình và kiểm thử (Bảng 4.5).

**Bảng 4.4. Tổng hợp yêu cầu chức năng và phi chức năng cốt lõi phân hệ ERP (SF-EP-001)**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Mã**            **Nội dung yêu cầu**                                              **Cơ chế đáp ứng trên hệ thống**                                                            **Trạng thái**
  ----------------- ----------------------------------------------------------------- ------------------------------------------------------------------------------------------- -----------------
  FR-EP-04          Mọi yêu cầu vào hàng đợi có người chịu trách nhiệm                Pipeline 5 giai đoạn tiếng Việt, nhóm ERP Onboarding.                                       Đạt

  FR-EP-05          Không chuyển sang Đã duyệt khi thiếu thông tin bắt buộc           Quy tắc 15 (\[B\]) chặn ở tầng dữ liệu, liệt kê đúng trường thiếu.                          Đạt

  FR-EP-06          Duyệt phải sinh việc cho bộ phận vận hành                         Quy tắc 12 (ERP-Q3) tạo hoạt động cấp quyền.                                                Đạt

  FR-EP-07/08       Từ chối bắt buộc có lý do và thông báo khách                      Danh mục chuẩn 8 crm.lost.reason + mẫu thư ERP-YC-03.                                       Đạt

  FR-EP-09/12       Ghi nhận người/thời điểm cấp quyền; thu hồi không xóa dữ liệu     Trường x_audit_by, x_erp_entitlement_granted_at; cấm xóa sf.risk.snapshot; mẫu ERP-YC-05.   Đạt

  Kiểm soát kép     Người kiểm tra ≠ người duyệt; chỉ trưởng nhóm duyệt               Ba quy tắc độc lập 15 → 17 → 19; gỡ Admin khỏi group_sale_manager.                          Đạt

  NFR-01/02         Thời gian làm quen ≤ 15 phút; truy vết mọi thay đổi               Kanban 5 cột tiếng Việt; lưu chatter, x_audit_by và sf.transaction.log.                     Đạt

  NFR-03/04/05      Kiểm soát mọi đường vào; tái lập được; cấu hình ít phụ thuộc mã   Chặn tầng dữ liệu (ORM); bản sao lưu pg_dump + verify_final.sql v7.                         Đạt
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Quá trình triển khai thực tế phát hiện và khắc phục ba sai lệch ngay từ bản đặc tả ban đầu: (1) đặc tả dự kiến tạo 7 giai đoạn gồm \'Won\' và \'Lost\' --- sai với cơ chế quản lý thắng/thua của Odoo (cờ is_won và lưu trữ active=False), khiến báo cáo chuyển đổi bằng 0; (2) dự kiến tạo trường tự định nghĩa x_erp_reject_reason trong khi Odoo đã có danh mục chuẩn crm.lost.reason hỗ trợ báo cáo nhóm sẵn; và (3) dự kiến ẩn nút giao diện để kiểm soát quyền, nhưng thực tế ẩn nút không chặn được kéo thả Kanban, gọi API trực tiếp hay sửa hàng loạt nên đã chuyển sang chặn ở tầng dữ liệu.

### 4.2.4. Ma trận truy vết yêu cầu -- thành phần -- kiểm thử

**Bảng 4.5. Ma trận truy vết yêu cầu nghiệp vụ sang thành phần Odoo và kịch bản kiểm thử**

  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Nhóm yêu cầu**                                  **Thành phần hiện thực (Odoo 18)**                                 **Phép kiểm tự động (v7)**        **Kịch bản UAT**
  ------------------------------------------------- ------------------------------------------------------------------ --------------------------------- --------------------------
  Pipeline & Lý do mất (FR-EP-04, 07)               crm.stage (5 cột, team_id=4), crm.lost.reason (8 lý do)            C1--C3, C15                       UAT-01, UAT-05

  Kiểm soát kép & Dữ liệu bắt buộc (FR-EP-05, 09)   base.automation (15, 16, 17, 19), 15 trường x\_\*, View readonly   C4--C6, S4--S5                    UAT-02..04, UAT-08..09

  Truyền thông & Nhắc việc (FR-EP-06, 08, 12)       mail.template (ERP-YC-01..06), base.automation (10..14)            C7--C9                            UAT-05, UAT-07 (Mailpit)

  Thuê bao & Hạn mức (Phase 4)                      product.template (4 SP), OCA contract (3 mẫu), sf.plan.quota       C10--C14, Q1--Q6                  UAT-06, 18 ca L2 Phase 4

  Tích hợp AI & Nhật ký bất biến (Phase 1--3)       sf.risk.snapshot, mail.activity dọn kho, sf.transaction.log        D1--D14, S1--S3, A0--A6, T1--T7   48 ca L2 Phase 1--3
  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## 4.3.1.1. Sơ đồ bối cảnh, tác nhân và ranh giới ba hệ thống

Kiến trúc tích hợp phân định rạch ròi ba hệ thống theo ranh giới trách nhiệm và vòng đời dữ liệu, không gộp chung back-office với nền tảng phân tích:

- **Hệ thống nguồn (Odoo của khách):** Odoo/Sapo/KiotViet của nhà bán hàng, đóng vai trò nguồn dữ liệu SKU, tồn kho và đơn bán; nền tảng phân tích chỉ được cấp quyền đọc (read-only) theo cơ chế đồng bộ tăng dần (incremental sync) chu kỳ 15 phút/lần lọc theo write_date \> last_sync_at kết hợp phân trang theo id để giữ tải truy vấn thấp.

- **Nền tảng phân tích (SupplyForge AI):** Xây dựng trên Django 4.2, DRF, MySQL 8, Celery/Redis, Frontend (Angular) và Nginx; là chủ sở hữu dữ liệu phân tích, tính toán đặc trưng, dự báo rủi ro 4 mức cấp SKU và sinh gói bằng chứng SHAP.

- **Hệ thống quản trị nội bộ (Odoo back-office):** Triển khai trên Odoo 18 Community và PostgreSQL (cơ sở dữ liệu SupplyForceAI); quản trị CRM, quy trình duyệt cấp quyền, hợp đồng thuê bao định kỳ và nhật ký giao dịch. Mỗi thực thể khách hàng mang định danh kép (workspace_id do MySQL sinh và odoo_tenant_ref dạng SF-T-000142 phía Odoo); mọi yêu cầu lệch hai khóa bị từ chối với mã 409 IDENTITY_MISMATCH thay vì tự suy đoán.

Hệ thống duy trì hai luồng dữ liệu song song (nhập tệp CSV/Excel phục vụ nghiên cứu/SME chưa có ERP và luồng đồng bộ ERP phục vụ vận hành), nối nhau qua mã SKU nhưng không trộn lẫn nguồn bản ghi nhằm bảo toàn đồng thời tính tái lập và khả năng truy vết. Phía Odoo đã hoàn thiện đầy đủ API tiếp nhận và webhook outbound (kiểm chứng qua máy chủ giả lập), trong khi đầu nhận quyền lợi và bộ đếm Redis phía nền tảng AI hiện ở trạng thái thiết kế \[ĐX\].

## 4.5.1. Đặc tả ánh xạ dữ liệu đa nguồn (SF-DM-001)

Để xử lý dữ liệu nguồn không đồng nhất từ nhà bán hàng SME, bộ tài liệu đặc tả ánh xạ dữ liệu SF-DM-001 (16 bảng, đối chiếu trực tiếp với column_mapper.py, schema_validator.py và error_matrix.py) bàn giao bốn thành phần: tài liệu đặc tả ánh xạ (SF-DM-001_Data_Mapping.docx), biểu mẫu nhập liệu Excel 5 trang (SF-DM-001_Template_Import.xlsx), năm tệp CSV mẫu đại diện năm kịch bản nguồn thực tế (K1--K5), và lược đồ JSON chuẩn (canonical_dataset_row.schema.json).

**Bảng 4.6. Lược đồ chuẩn (12 trường) và năm kịch bản nguồn dữ liệu thực tế (SF-DM-001)**

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Hạng mục**                       **Nội dung chi tiết & Quy tắc kiểm soát**
  ---------------------------------- ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Lược đồ chuẩn (12 trường)          3 trường bắt buộc: sku, date, quantity (thiếu từ chối toàn tệp với ERR_SCHEMA_MISSING).\
                                     9 trường tùy chọn: product_name, price, cost, inventory, category, brand, order_id, promotion, discount (thiếu vẫn cho nạp nhưng phát cảnh báo tường minh như WARN_NO_COST, WARN_NO_STOCK).

  K1 · Shopee Product Performance    Có SKU, Units Sold, GMV, Date; thiếu giá vốn và tồn kho → vốn tồn chỉ ở mức ước lượng.

  K2 · Shopee Order Export           Dữ liệu mức đơn hàng, cần tổng hợp về mức ngày và xử lý đơn hoàn/hủy (is_return).

  K3 · Google Sheet tự làm           Tên cột tiếng Việt viết tắt (SL bán, Vốn, Tồn), dấu phân cách nghìn kiểu Việt Nam (1.234), ngày DD/MM/YYYY.

  K4 · Xuất từ kế toán / Odoo        Tên trường tiếng Anh kiểu ERP (Default Code, Quantity Done), ghép tồn kho và bút toán điều chỉnh.

  K5 · Tệp định dạng lạ              Tiêu đề nhiều dòng, ô gộp, nhiều bảng trong một sheet → xác nhận thủ công, ghi nhận mẫu lỗi vào trường x_weird_spreadsheet trên crm.lead để nhân viên kinh doanh hỗ trợ.
  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Trong quá trình đối chiếu chéo với mã nguồn phân hệ nhập liệu phía AI, nhóm ghi nhận ba điểm cần đồng bộ trước khi triển khai thực địa (G1--G3): (G1) danh sách alias của cột quantity đang chứa nhầm các từ khóa tồn kho (stock, tồn, tồn kho), tiềm ẩn rủi ro nhầm tồn kho thành doanh số; (G2) ba trường promotion, discount, inventory có ở validator nhưng thiếu ở CANONICAL_SCHEMA của mapper; và (G3) tồn tại hai nguồn định nghĩa lược đồ song song dễ gây trôi dạt cấu trúc (schema drift). Ngoài ra, quy tắc xử lý số lượng âm ở đơn hoàn/hủy (SF-DM-001 giữ dấu âm ở K2/K4, trong khi validate_strict_qty hiện chỉ nhận số nguyên dương ở Mục 4.4.1.4) được ghi nhận là đầu việc thống nhất hợp đồng dữ liệu giữa hai phân hệ.

## 4.5.2.2. Hợp đồng giao tiếp tích hợp AI ↔ Odoo

**Bảng 4.7. Tóm tắt các giao diện API và Webhook tích hợp giữa SupplyForge AI và Odoo ERP**

  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Chiều & Đường dẫn**        **Mục đích**                                                                              **Cơ chế bảo mật & Chống trùng**                                                                                                **Trạng thái**
  ---------------------------- ----------------------------------------------------------------------------------------- ------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------
  AI → Odoo\                   Đẩy bản ghi rủi ro định kỳ, cập nhật 5 chỉ số lên crm.lead và kích hoạt tác vụ dọn kho.   HMAC-SHA256 trên raw bytes (header X-Signature, so sánh hằng thời gian); X-Event-Id bắt buộc (trùng trả 200 duplicate: true).   Đã triển khai & kiểm chứng (Phase 1--3)
  POST /sf/api/risk-snapshot                                                                                                                                                                                                                             

  AI → Odoo\                   Đồng bộ đối tác không trùng lặp theo 3 lớp khóa (odoo_tenant_ref → email → SĐT).          HMAC-SHA256 + partial unique index trên sf_tenant_ref; tranh chấp đồng thời trả 409.                                            Đã triển khai & kiểm chứng (Phase 3)
  POST /sf/api/partner-sync                                                                                                                                                                                                                              

  Odoo → AI\                   Đẩy gói thuê bao và hạn sử dụng khi hợp đồng kích hoạt, đổi gói hoặc hủy.                 HMAC-SHA256; đẩy sau commit qua cr.postcommit.add(); retry backoff 2s/4s; ghi sf.transaction.log.                               Đã triển khai phía Odoo (mock server); AI \[ĐX\]
  PUT /sf/api/entitlement                                                                                                                                                                                                                                

  Odoo → AI\                   Cộng thêm khối lượt chạy AI (+100 lượt) khi xác nhận đơn hàng SF-ADD-50K.                 HMAC-SHA256; hook sale.order.action_confirm(); đẩy sau commit kèm ghi nhật ký.                                                  Đã triển khai phía Odoo (mock server); AI \[ĐX\]
  POST /sf/api/quota-credit                                                                                                                                                                                                                              
  ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Bảng mã lỗi giao diện chuẩn hóa gồm: 400 (thiếu X-Event-Id, JSON hoặc giá trị sai), 401 (INVALID_SIGNATURE), 404 (không tìm thấy đối tác), 409 (IDENTITY_MISMATCH hoặc TENANT_REF_CONFLICT), 422 (tổng không khớp, ví dụ critical_count \> total_skus) và 500 (thiếu cấu hình khóa bí mật). Việc trả về HTTP 200 kèm duplicate: true khi trùng X-Event-Id tuân thủ đúng chuẩn giao diện idempotent, tránh bên gửi hiểu nhầm thao tác thử lại do rớt mạng là lỗi nghiệp vụ.

## 4.6. Thiết kế giao diện người dùng (Frontend Web)

Lớp giao diện người dùng (Frontend) của SupplyForge AI được xây dựng theo mô hình ứng dụng web một trang (SPA), hướng tới nhóm người phụ trách vận hành và quản lý danh mục không chuyên sâu về học máy. Giao diện tổ chức quy trình tương tác theo mạch từ nạp dữ liệu, kiểm tra cấu trúc và chất lượng, theo dõi tổng quan rủi ro danh mục, rà soát hàng đợi SKU ưu tiên đến xem giải thích chi tiết và cân nhắc phương án xử lý.

Trước khi đăng nhập vào không gian vận hành, trang chủ của hệ thống trình bày trực quan luồng xử lý cốt lõi gồm ba bước: nạp tệp CSV đơn hàng (SKU, ngày, số lượng), kiểm tra chất lượng dữ liệu (cột thiếu, bản ghi trùng, phạm vi thời gian) và lọc ra danh sách SKU cần đội ngũ xem xét. Giao diện mở đầu cũng cung cấp lối vào nhanh cho việc nhập tệp dữ liệu, xem hướng dẫn hỗ trợ, trải nghiệm bản minh họa và đăng nhập tài khoản.\
![](media/image9.png){width="6.099245406824147in" height="2.9210236220472443in"}

*Hình 4.3. Trang chủ giới thiệu luồng xử lý cốt lõi và lối vào hệ thống SupplyForge AI.*

Để minh họa trực quan các màn hình chức năng trong phạm vi mục này, các ảnh chụp giao diện dưới đây được ghi nhận trên môi trường triển khai cục bộ với bộ dữ liệu mẫu (Cửa hàng Minh họa, gồm 24 SKU). Các số liệu hiển thị trên màn hình chỉ phục vụ kiểm thử và trình diễn luồng tương tác giao diện, tách biệt hoàn toàn với kết quả đánh giá thực nghiệm trên bộ dữ liệu ngành Mẹ & Bé ở Chương 5.

#### 4.6.1. Luồng nhập liệu và bảng điều khiển chất lượng dữ liệu 

Phân hệ nhập liệu trên giao diện Frontend được thiết kế theo dạng trình hướng dẫn bốn bước tuần tự (*1. Tải tệp → 2. Kiểm tra → 3. Xác nhận cột → 4. Sẵn sàng phân tích*), tương ứng với luồng Wizard tương tác đã mô tả ở Mục 4.4.1. Cách tổ chức theo từng bước kiểm tra bắt buộc giúp người dùng phát hiện sớm lỗi cấu trúc hoặc sai lệch tên cột trước khi dữ liệu vận hành hiện hành bị thay đổi.

Tại **Bước 1 (Tải tệp)**, giao diện cho phép người dùng lựa chọn rõ một trong hai chế độ nạp dữ liệu: *Bổ sung dữ liệu* (hợp nhất thêm dữ liệu mới vào bộ dữ liệu hiện có, tương ứng chế độ INCREMENTAL) hoặc *Thiết lập mới* (thay thế bộ dữ liệu hiện hành, tương ứng chế độ INITIAL). Vùng tải tệp hỗ trợ thao tác kéo--thả hoặc chọn tệp CSV từ thiết bị, hiển thị tường minh các giới hạn kỹ thuật (khuyến nghị bảng mã UTF-8, dung lượng tối đa 500 MB và cơ chế quét theo luồng đối với tệp lớn). Ngoài ra, giao diện tích hợp sẵn hai nút *Tải tệp mẫu* và *Xem cấu trúc cột* nhằm giúp người dùng lần đầu dễ dàng chuẩn bị tệp đúng định dạng.\
![](media/image4.png){width="6.101744313210848in" height="3.4444444444444446in"}**\**

*Hình 4.4. Giao diện Bước 1 trong quy trình nạp tệp dữ liệu bán hàng và tồn kho.*

Sau khi hệ thống kiểm tra định dạng và phân tích sơ bộ cấu trúc tệp ở Bước 2, người dùng chuyển sang **Bước 3 (Xác nhận ý nghĩa của từng cột)**. Tại đây, giao diện hiển thị danh sách các trường chuẩn của hệ thống, phân tách rõ nhóm trường bắt buộc (gắn nhãn \* Bắt buộc gồm *Mã SKU*, *Ngày giao dịch*, *Số lượng*) và các trường bổ sung (*Tên sản phẩm*, *Giá bán*\...). Mỗi trường đi kèm thẻ trạng thái *Khớp tự động*, giá trị trích mẫu thực tế từ tệp tải lên và danh sách thả xuống cho phép người dùng đối chiếu hoặc chỉnh lại cột nguồn tương ứng. Thiết kế kết hợp giữa gợi ý tự động và xác nhận thủ công giúp hạn chế rủi ro gán nhầm ý nghĩa nghiệp vụ của cột dữ liệu.\
![](media/image22.png){width="6.101744313210848in" height="2.888888888888889in"}**\**

*Hình 4.5. Màn hình Bước 3 xác nhận ánh xạ các cột dữ liệu nguồn vào lược đồ chuẩn.*

Đối với thao tác nhạy cảm có nguy cơ làm mất dữ liệu đang phân tích, khi người dùng chọn nút *Thay bộ dữ liệu* ở thanh điều hướng bên trái, giao diện bắt buộc bật hộp thoại cảnh báo xác nhận hai bước (*Xác nhận xóa toàn bộ dữ liệu?*). Hộp thoại nêu rõ phạm vi ảnh hưởng (xóa toàn bộ dữ liệu sản phẩm, đơn hàng và kết quả phân tích trên bảng điều hành) với hai lựa chọn tách biệt là *Hủy bỏ* và *Xóa Toàn Bộ & Nhập Mới*, qua đó giảm thiểu sai sót do thao tác nhầm.\
![](media/image1.png){width="6.101744313210848in" height="2.9305555555555554in"}

*Hình 4.6. Hộp thoại cảnh báo xác nhận hai bước khi thực hiện thay thế bộ dữ liệu.*

### 

#### 

#### 

###  4.6.2. Bảng điều khiển rủi ro và hàng đợi SKU

Sau khi bộ dữ liệu được nạp và xử lý, không gian vận hành tổ chức thanh điều hướng bên trái thành bốn phân khu chính (*Bảng điều hành*, *Rủi ro danh mục*, *Tác động vốn*, *Phương án xử lý*) kèm hai nút thao tác dữ liệu nhanh ở góc dưới. Màn hình **Bảng điều hành tồn kho** đóng vai trò điểm xuất phát tổng quan với ba khối thông tin chính:

- **Luồng phân tích từng bước:** Thanh điều hướng ngang gồm năm bước (*1. Tổng quan → 2. Cảnh báo rủi ro → 3. Nguyên nhân → 4. Đánh giá vốn đọng → 5. Phương án xử lý*), cho phép người dùng chuyển nhanh giữa các màn hình theo trình tự rà soát nghiệp vụ.

- **Khối đánh giá danh mục hiện tại:** Hiển thị trạng thái cảnh báo tổng hợp (ví dụ *CẦN ƯU TIÊN XỬ LÝ*) cùng đoạn tóm lược định lượng về số lượng SKU rủi ro cao, giá trị vốn liên quan và danh sách các mặt hàng cần ưu tiên xem xét trước.

- **Năm thẻ chỉ số điều hành trọng yếu:** Trình bày đồng thời quy mô danh mục đang theo dõi (24 sản phẩm), số sản phẩm rủi ro cao (9 sản phẩm), tổng giá trị vốn tồn kho (344,2 triệu VNĐ), phần vốn đang gặp rủi ro (212,4 triệu VNĐ) và phần vốn lưu kho trên 90 ngày (174,8 triệu VNĐ), kèm hai nút *Cập nhật dữ liệu* và *Theo bộ dữ liệu hiện hành* ở góc trên bên phải để người vận hành kiểm soát ngữ cảnh dữ liệu đang xem.

![](media/image23.png){width="6.101744313210848in" height="2.9444444444444446in"}

*Hình 4.7. Giao diện Bảng điều hành tồn kho tổng quan với các chỉ số điều hành trọng yếu.*

Từ bức tranh tổng quan, người dùng chuyển sang mục **Rủi ro danh mục (SKU cần theo dõi)** để làm việc trực tiếp với hàng đợi ưu tiên SKU. Màn hình **Đánh giá rủi ro tồn kho** cung cấp thanh lọc nhanh theo bốn phân nhóm mức độ (*Rủi ro rất cao*, *Rủi ro cao*, *Cần theo dõi*, *An toàn*), thanh tìm kiếm theo mã sản phẩm, tên hoặc danh mục, cùng các bộ lọc đa điều kiện theo khoảng vốn đọng, số ngày tồn kho và tiêu chí sắp xếp (mặc định theo xác suất rủi ro giảm dần). Bảng hàng đợi hiển thị năm cột thông tin cốt lõi gồm *Sản phẩm*, *Tình trạng bán*, *Mức rủi ro*, *Sản lượng bán / ngày* và *Số ngày chưa phát sinh đơn*, đồng thời hỗ trợ xuất dữ liệu trực tiếp qua hai nút *Xuất trang hiện tại* và *Xuất CSV (Excel)*. Cách tổ chức này giúp người quản lý tập trung nguồn lực vào nhóm SKU có nguy cơ cao nhất (như SKU-1001 với mức rủi ro 96,0% và 218 ngày chưa phát sinh đơn) thay vì rà soát dàn trải toàn bộ danh mục.

![](media/image19.png){width="6.101744313210848in" height="2.9027777777777777in"}

*Hình 4.8. Màn hình Đánh giá rủi ro tồn kho với danh sách hàng đợi SKU ưu tiên.*

###  4.6.3. Trang chi tiết SKU và giải thích 

Khi người dùng chọn một mặt hàng cụ thể trong hàng đợi rủi ro, hệ thống mở hộp thoại **Phân tích rủi ro chi tiết** nhằm cung cấp đầy đủ căn cứ giải thích ở cấp từng SKU. Minh họa trên SKU-2001 - Chuột không dây Nova, giao diện tách biệt rõ bốn khối thông tin để người dùng dễ dàng đối chiếu giữa đầu ra mô hình và dữ liệu thực tế:

- **Tín hiệu đánh giá của mô hình:** Liệt kê các đặc trưng đóng góp nổi bật vào mức rủi ro được dự đoán theo thứ tự quan trọng, gồm *Tín hiệu chính* (tốc độ bán hàng thấp, ghi nhận 0 sản phẩm/ngày) và *Tín hiệu hỗ trợ* (tỷ lệ ngày không có đơn trong 90 ngày đạt 99,0%), đi kèm liên kết *Xem cách tính toán* nhằm bảo đảm tính minh bạch.

- **Số liệu bán hàng thực tế:** Trình bày bốn chỉ số quan sát gốc để người dùng tự kiểm chứng trực tiếp gồm lượng bán 30 ngày qua (0 sản phẩm), lượng bán 90 ngày qua (0 sản phẩm), tỷ lệ ngày không đơn (99,0%) và số ngày liên tục không đơn (108 ngày).

- **Dự báo nhu cầu tương lai:** Hiển thị ước lượng nhu cầu ngắn hạn theo ba mốc 7 ngày, 14 ngày và 30 ngày tới (ghi nhận trạng thái khuyết rõ ràng bằng ký hiệu --- khi không có giá trị dự báo thay vì tự điền số giả định).

- **Đề xuất phương án xử lý:** Đưa ra định hướng rà soát ban đầu cho nhóm rủi ro cao và cung cấp hai nút điều hướng sang màn hình *Xem định giá vốn đọng* và *Xem đề xuất xử lý*.

![](media/image21.png){width="6.101744313210848in" height="2.8472222222222223in"}

*Hình 4.9. Hộp thoại Phân tích rủi ro chi tiết ở cấp độ từng mã SKU.*

Khi người dùng tiếp tục điều hướng sang màn hình **Phương án xử lý (Khuyến nghị xử lý hàng tồn và thu hồi vốn)**, giao diện tổng hợp toàn bộ các SKU cần xem xét cùng bức tranh dòng vốn ước tính theo phương án (gồm bốn thẻ chỉ số: 9 mã cần xử lý, 212,4 triệu VNĐ vốn đang đọng, 148,4 triệu VNĐ vốn dự kiến thu hồi và 9 mã ưu tiên cao). Khối **Dòng vốn theo phương án xử lý** trực quan hóa bằng thanh tiến độ và biểu đồ thác nước thể hiện cầu nối từ vốn cần xử lý sang phần dự kiến thu hồi (69,9% giá vốn) và phần chưa thu hồi dự kiến (64,0 triệu VNĐ). Bên dưới là bảng **Đề xuất xử lý tồn kho** tích hợp tìm kiếm, lọc theo mức rủi ro/ưu tiên/phương án, xuất CSV/Excel và nút *Tạo kế hoạch xử lý*.\
![](media/image10.png){width="6.101744313210848in" height="2.9305555555555554in"}\
Nhìn chung, thiết kế giao diện ở Mục 4.6 bảo đảm nhất quán nguyên tắc lấy người dùng làm chủ thể quyết định đã xác lập ở Mục 4.1.1: mọi tín hiệu mô hình, số liệu bán hàng gốc và phương án gợi ý đều được trình bày tách bạch để người quản lý tự đối chiếu với bối cảnh vận hành thực tế; giao diện không tự động áp dụng mức giảm giá hay thực thi lệnh thanh lý tồn kho.

*Hình 4.10. Màn hình Khuyến nghị xử lý hàng tồn và thu hồi vốn dòng tiền.*

## 4.8. Thiết kế, cấu hình và tích hợp phân hệ quản trị Odoo ERP

### 4.8.1. Môi trường triển khai và kiến trúc phân hệ

Phân hệ back-office được triển khai trên Odoo 18.0.1.3 Community kết hợp PostgreSQL 15 (cơ sở dữ liệu SupplyForceAI) trong môi trường Docker gồm hai container chính và một môi trường kiểm thử tách biệt sf_test (cổng 8082) bổ sung container Mailpit để kiểm chứng gửi thư điện tử thực tế. Hệ thống cài đặt bốn module nguồn mở của cộng đồng OCA --- gồm contract, contract_payment_mode, contract_sale (kho OCA/contract nhánh 18.0) và account_payment_partner (kho OCA/bank-payment) --- nhằm thay thế hoàn toàn phân hệ Subscriptions trả phí của Odoo Enterprise. Toàn bộ phần mở rộng tích hợp nằm trong một module tự phát triển duy nhất là sf_risk_snapshot (phiên bản 18.0.1.1.5, tag dx-hotfix-20261216-final, commit c68f4f0). Quy ước bản địa hóa phân vai rõ: nhãn giao diện, quy tắc nhắc việc (Q1--Q5) và mẫu thư dùng tiếng Việt có dấu; mã quy tắc kiểm soát kỹ thuật (\[B\], \[C1\], \[C2\], \[B3\]) dùng ASCII để ổn định khi đối chiếu truy vấn.

![](media/image15.png){width="5.8in" height="1.4590944881889765in"}

*Hình 4.11. Danh sách phân hệ tự phát triển sf_risk_snapshot và các module thuê bao OCA đã cài đặt trên Odoo 18 Community.*

### 4.8.2. Mô hình dữ liệu rủi ro và mở rộng đối tượng CRM

Mô hình sf.risk.snapshot lưu lịch sử bản ghi rủi ro từ SupplyForge AI gồm 8 trường: partner_id, snapshot_date, total_skus, critical_count, critical_pct, churn_risk (low/medium/high theo ngưỡng 40%/20%; trường hợp total_skus = 0 chủ đích xếp mức low để tránh báo động giả cho khách hàng mới), pain_point và event_id (UNIQUE). Phân quyền ir.model.access cho phép người dùng nội bộ Đọc/Ghi/Tạo nhưng cấm Xóa nhằm giữ toàn vẹn nhật ký đối chiếu.

Trên đối tượng cơ hội (crm.lead), hệ thống mở rộng 15 trường x\_\* chia làm hai trang hiển thị (định nghĩa trong views/crm_lead_analytics.xml để tái lập được từ mã nguồn): 7 trường nhóm Thông tin ERP (x_erp_odoo_url, x_erp_odoo_company, x_erp_sku_count, x_erp_has_cost, x_erp_entitlement_granted_at, x_audit_by và x_erp_reject_reason đã ẩn để nhường chỗ cho danh mục chuẩn) và 8 trường nhóm Chỉ số phân tích (x_churn_risk, x_biggest_pain, x_critical_pct, x_critical_sku_count, x_last_snapshot, x_last_interaction_date, x_gmv_month, x_weird_spreadsheet). Sáu trường do hệ thống ghi được đặt thuộc tính chỉ đọc (readonly) ở tầng giao diện (View) thay vì tầng mô hình (Model) để tránh ORM tự chặn quy tắc \[C1\] ghi x_audit_by. Đặc biệt, việc giữ song song hai mốc thời gian x_last_snapshot (tín hiệu máy) và x_last_interaction_date (tín hiệu người) cho phép phát hiện sớm trạng thái \'dữ liệu tươi nhưng quan hệ nguội\' --- minh họa trực tiếp trên cơ hội Hana (Hình 4.12) với khoảng lệch 8 ngày (02/12 so với 24/11).

![](media/image7.png){width="5.8in" height="4.383206474190726in"}

*Hình 4.12. Trang Chỉ số phân tích trên cơ hội Hana (id 11) hiển thị sáu trường chỉ đọc ở tầng giao diện và hai mốc thời gian máy--người.*

### 4.8.3. Pipeline 5 giai đoạn và cơ chế kiểm soát kép ở tầng dữ liệu

Quy trình cấp quyền ERP được tổ chức thành pipeline 5 giai đoạn tiếng Việt thuộc nhóm ERP Onboarding (team_id = 4): Mới → Kiểm tra → Chờ duyệt → Đã duyệt → Đang hoạt động (Hình 4.5). Duy nhất giai đoạn Đang hoạt động mang cờ is_won = True (giai đoạn Đã duyệt chưa mang cờ thắng vì khách chưa hoàn tất kết nối kỹ thuật); các yêu cầu bị từ chối được đánh dấu lưu trữ (active = False) kèm một trong 8 lý do mất khách chuẩn hóa (crm.lost.reason).

![](media/image6.png){width="5.8in" height="1.3857064741907261in"}

*Hình 4.13. Bảng Kanban Pipeline 5 giai đoạn tiếng Việt của nhóm ERP Onboarding.*

Thay vì ẩn nút trên giao diện (đã thử nghiệm bốn lần không hiệu quả và không ngăn được kéo thả Kanban hay gọi API trực tiếp), hệ thống đặt kiểm soát ở tầng dữ liệu thông qua 9 quy tắc tự động hóa (base.automation, Hình 4.14): 5 quy tắc nhắc việc theo thời gian (ERP-Q1..Q5) và 4 quy tắc kiểm soát kích hoạt theo sự kiện chuyển giai đoạn (on_stage_set, Bảng 4.8). Thứ tự thực thi tăng dần theo mã định danh (15 → 17 → 19) bảo đảm người dùng thiếu trường luôn nhận đúng thông báo tên trường thiếu trước khi kiểm tra quyền duyệt. Ở đợt gia cố chốt bản nộp (commit e5d0794, c68f4f0), Quy tắc 17 được bổ sung điều kiện chặn nhảy cóc khi x_audit_by rỗng (Hình 4.15a), Quy tắc 16 giữ nguyên ngữ cảnh env.user (không dùng sudo()), và tài khoản Administrator (id 2) được gỡ khỏi sales_team.group_sale_manager để không tồn tại \'cửa sau\' cho quản trị viên (Hình 4.15b). Toàn bộ mã nguồn 4 quy tắc được trình bày tại Phụ lục I.

**Bảng 4.8. Tóm tắt chín quy tắc tự động hóa trên đối tượng crm.lead**

  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Nhóm & ID**     **Tên quy tắc**                                                                                                     **Cơ chế kích hoạt**                                                   **Hành vi thực thi**
  ----------------- ------------------------------------------------------------------------------------------------------------------- ---------------------------------------------------------------------- ----------------------------------------------------------------------------------------------------------
  Nhắc việc\        ERP-Q1 (24h), Q2 (Kiểm tra 3 ngày), Q3 (Duyệt xong chưa cấp), Q4 (Chưa kết nối 7 ngày), Q5 (Nhắc gia hạn 14 ngày)   Theo thời gian (ngày tạo / ngày đổi giai đoạn / thời điểm cấp quyền)   Tạo hoạt động nhắc việc (Q1--Q4) hoặc gửi tự động mẫu thư ERP-YC-04 (Q5).
  (10 -- 14)                                                                                                                                                                                                   

  Kiểm soát\        Chặn duyệt khi thiếu thông tin                                                                                      Sự kiện chuyển giai đoạn (on_stage_set → Đã duyệt)                     Kiểm tra falsy 3 trường (URL Odoo, Số SKU dự kiến, Có giá vốn); thiếu ném UserError liệt kê đúng trường.
  15 · \[B\]                                                                                                                                                                                                   

  Kiểm soát\        Ghi người kiểm tra                                                                                                  on_stage_set → Kiểm tra                                                Ghi env.user.id vào x_audit_by (không dùng sudo()).
  16 · \[C1\]                                                                                                                                                                                                  

  Kiểm soát\        Chặn nhảy cóc và chặn tự duyệt                                                                                      on_stage_set → Đã duyệt                                                Ném UserError nếu x_audit_by rỗng (nhảy cóc) hoặc x_audit_by.id == env.user.id (tự duyệt).
  17 · \[C2\]                                                                                                                                                                                                  

  Kiểm soát\        Kiểm soát quyền duyệt                                                                                               on_stage_set → Đã duyệt                                                Chỉ cho phép thành viên sales_team.group_sale_manager; chặn cả Sales và Administrator.
  19 · \[B3\]                                                                                                                                                                                                  
  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

![](media/image8.png){width="5.8in" height="5.325288713910761in"}

*Hình 4.14. Màn hình cấu hình chín quy tắc tự động hóa (base.automation) trên đối tượng crm.lead.*

![](media/image5.png){width="5.4in" height="3.273248031496063in"}

*Hình 4.15a. Minh chứng Quy tắc 17 (\[C2\]) chặn thao tác kéo nhảy cóc từ Mới sang Đã duyệt khi chưa qua giai đoạn Kiểm tra.*

![](media/image20.png){width="5.4in" height="4.293907480314961in"}

*Hình 4.15b. Minh chứng Quy tắc 19 (\[B3\]) chặn tài khoản Administrator (id 2) không thuộc nhóm trưởng nhóm bán hàng.*

### 4.8.4. Tự động hóa tác vụ dọn kho, truyền thông khách hàng và thuê bao SaaS

1\) Tác vụ dọn kho tự động (Phase 2 --- commit ccbe0b5): Để khép kín vòng từ cảnh báo sang hành động mà không tạo thêm mô hình mới, hệ thống tận dụng mail.activity kết hợp loại hoạt động riêng \'SupplyForge -- Dọn kho\'. Ngay sau khi API /sf/api/risk-snapshot cập nhật đủ 5 trường lên crm.lead, phương thức \_sf_create_activity_safe(lead) (bọc savepoint và try/except) tự động sinh tác vụ hạn +3 ngày cho mức Cao (≥ 40%) và +7 ngày cho mức Trung bình (20--40%); mức Thấp không sinh tác vụ để tránh quá tải cảnh báo. Cơ chế chống nhiễu gồm ba lớp: không tạo trùng khi còn tác vụ mở, chỉ tạo khi mức rủi ro tăng/đổi bậc, và khoảng cách tối thiểu 7 ngày (cooldown). Trong ghi chú tác vụ mức Cao (Hình 4.16), hệ thống đính kèm hai nhánh hành động gợi ý --- Xả hàng (khi tín hiệu cho thấy rào cản giá hoặc còn cầu) và Ngừng nhập (khi tín hiệu cho thấy tỷ lệ bán bằng 0 kéo dài hoặc xu hướng giảm sâu) --- đóng vai trò tín hiệu tham khảo để người phụ trách đối chiếu thêm với dữ liệu tồn kho và giá vốn thực tế trước khi quyết định, phù hợp với nguyên tắc không suy luận nhân quả từ SHAP ở Mục 2.4.4 và 3.7.2.

![](media/image13.png){width="5.6in" height="5.089270559930009in"}

*Hình 4.16. Tác vụ dọn kho tự động loại \'SupplyForge -- Dọn kho\' (mức Cao, hạn +3 ngày, gợi ý hai nhánh) trên cơ hội Hana.*

2\) Thư viện sáu mẫu thư điện tử (ERP-YC-01...06): Bao gồm xác nhận yêu cầu (01), hướng dẫn cấp quyền (02), từ chối kèm lý do động (03), nhắc gia hạn động cộng 14 ngày ân hạn (04, gửi tự động qua Quy tắc 14), tạm ngưng cam kết giữ nguyên dữ liệu (05) và nhắc hạn mức 80--99% (06, bổ sung ở Phase 4). Mẫu quan trọng nhất ERP-YC-02 (1.110 ký tự, Hình 4.17) hướng dẫn khách tạo tài khoản dịch vụ quyền chỉ đọc trên đúng sáu mô hình tối thiểu (res.company, stock.warehouse, product.product, stock.quant, cùng cặp tiêu đề và chi tiết dòng đơn hàng pos.order/pos.order.line hoặc sale.order/sale.order.line) nhằm vừa đủ dựng chuỗi nhu cầu cấp SKU vừa giảm rào cản tâm lý về bảo mật. Cả 6/6 mẫu đã được kiểm chứng kết xuất UTF-8 sạch trên Mailpit (độ trễ 28--335 ms).

![](media/image16.png){width="5.6in" height="3.536534339457568in"}

*Hình 4.17. Kết quả kết xuất thực tế mẫu thư ERP-YC-02 trên Mailpit (HTML Check 100%, chuẩn thẻ danh sách \<ol\>, đủ cặp bảng .order.line).*

3\) Danh mục sản phẩm, bảng giá và hợp đồng thuê bao OCA: Hệ thống cấu hình 4 sản phẩm với đơn vị tính Tháng (Months) gồm ba gói thuê bao (SF-BASIC 499.000 đ, SF-ADV 1.290.000 đ, SF-ENT 3.900.000 đ/tháng) và một khoản phụ phí vượt định mức (SF-ADD-50K 199.000 đ, hiển thị thành dòng thứ hai trên cùng hóa đơn --- Hình 4.18). Hai bảng giá VND được thiết lập: \'Không khuyến mãi\' (0%) và \'Khách hàng mới\' (giảm 10% hiệu lực 01/12/2026--31/01/2027, giới hạn phạm vi riêng cho SF-ADV vì SF-BASIC có BCR \< 1 còn SF-ENT dùng giá đàm phán tắt tính giá tự động). Ba mẫu hợp đồng định kỳ (SF Basic -- tháng, SF Advanced -- tháng, SF Enterprise -- năm với automatic_price = False) đều hạch toán vào sổ nhật ký kế toán riêng \'Dịch vụ định kỳ\' (SUBSC) và được tác vụ định kỳ số hiệu 29 (Generate Recurring Invoices from Contracts, chu kỳ 1 ngày) tự động sinh hóa đơn.

![](media/image18.png){width="5.6in" height="4.941532152230971in"}

*Hình 4.18. Hợp đồng khách hàng minh họa hai dòng (thuê bao SF-ADV áp bảng giá Khách hàng mới giảm 10% còn 1.161.000 đ và phụ phí SF-ADD-50K 199.000 đ).*

### 4.8.5. Tích hợp hai chiều, nhật ký bất biến và quản trị hạn mức (Phase 3--4)

Ở giai đoạn mở rộng tích hợp, phân hệ Odoo hoàn thiện ba thành phần chịu tải và kiểm toán trọng yếu:

- **Đồng bộ đối tác ba lớp chống trùng:** Giao diện POST /sf/api/partner-sync (commit efcab58) đối chiếu tuần tự theo ba lớp khóa --- (1) odoo_tenant_ref, (2) email chuẩn hóa, (3) số điện thoại chuẩn hóa --- tự động ghi bổ sung khóa thiếu hoặc khôi phục đối tác đã lưu trữ thay vì tạo trùng; phân định rõ quyền sở hữu dữ liệu (Odoo thắng với thông tin liên hệ, AI thắng với chỉ số phân tích).

- **Nhật ký giao dịch bất biến (Append-only):** Mô hình sf.transaction.log (11 cột: request_uid UNIQUE, event_id có chỉ mục, attempt_no, direction ai_to_odoo/odoo_to_ai, endpoint, payload_hash, status_code, error_code, duration_ms, odoo_partner_id, created_at) được bảo vệ tính bất biến hai lớp ở cả ACL (cấm ghi/xóa) và ORM (ghi đè write()/unlink() ném UserError, chặn cả sudo()). Để nhật ký ngoại lệ HTTP 500 không bị xóa khi giao dịch chính rollback, hệ thống tách hai đường ghi: log_in_transaction (cho 200/4xx) và log_isolated trên cursor độc lập commit ngay (cho 500).

- **Quản trị định mức và Webhook outbound (Phase 4 --- commit 2781807):** Danh mục sf.plan.quota quản trị định mức lượt chạy AI theo gói (SF-BASIC: 40 lượt, SF-ADV: 200 lượt, SF-ENT: 1.500 lượt/tháng, SF-ADD-50K: +100 lượt/khối). Các hook Python trên contract.contract.write() và sale.order.action_confirm() đẩy webhook outbound ký HMAC-SHA256 sang nền tảng AI thông qua self.env.cr.postcommit.add(\...) kèm retry backoff (2s/4s) để bảo đảm không bao giờ đẩy thông báo của giao dịch bị rollback (Hình 4.20). Đánh đổi kiến trúc ở mức nguyên mẫu: do postcommit chạy đồng bộ trên worker HTTP, nếu máy chủ đích treo có thể giữ worker tối đa \~21 giây (3 × timeout 5s + 2s + 4s); ở quy mô tải cao cần tách sang hàng đợi bất đồng bộ (outbox/queue_job). Phần bộ đếm Redis và middleware chặn 429 phía AI (với cơ chế fail-open giới hạn 60 phút khi mất Redis) hiện ở trạng thái \[ĐX\].

![](media/image2.png){width="5.6in" height="2.5361701662292213in"}

*Hình 4.19. Kiểm thử hành vi chống trùng lặp idempotent của POST /sf/api/risk-snapshot khi gửi lại cùng X-Event-Id (trả 200, duplicate: true).*

![](media/image12.png){width="5.8in" height="1.7973622047244096in"}

*Hình 4.20. Nhật ký đẩy webhook outbound chiều odoo_to_ai trên bảng sf_transaction_log ghi nhận mã 200, 401, 500, timeout 5 giây và attempt_no 1--3.*

## 4.9. Đối chiếu mức độ hiện thực hóa và ranh giới mở rộng (Mục 4.8 khung chung)

**Bảng 4.9. Phân định chức năng đã hiện thực và phạm vi thiết kế đề xuất \[ĐX\] phía ERP**

  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Hạng mục**                                                                                        **Trạng thái**                                                       **Bằng chứng kiểm chứng**
  --------------------------------------------------------------------------------------------------- -------------------------------------------------------------------- ----------------------------------------------------------------------------
  Khảo sát AS-IS/TO-BE, đặc tả SF-EP-001 & SF-DM-001                                                  Hoàn tất (trừ bảng khảo sát Mục 4.2.1 chờ bổ sung)                   Sơ đồ Hình 4.1--4.2, bộ 4 tệp SF-DM-001.

  Cấu hình lõi Odoo 18 (Pipeline, 15 trường, 9 quy tắc, 6 mẫu thư, 4 SP, 3 hợp đồng OCA)              Đã triển khai & đóng băng                                            50/50 PASS verify_final.sql v7; 11/11 ca kiểm soát kép; 6/6 Mailpit.

  Đồng bộ 5 trường, Tác vụ dọn kho (Phase 1--2), Nhật ký bất biến & Đồng bộ đối tác 3 lớp (Phase 3)   Đã triển khai hoàn chỉnh phía Odoo                                   48 ca L2 + 12 phép phá thử trên sf_test; commit 4704589, ccbe0b5, efcab58.

  Quản trị định mức sf.plan.quota & Webhook outbound (Phase 4)                                        Đã triển khai phía Odoo (mock server); bộ đếm Redis phía AI \[ĐX\]   18 ca L2 + 5 phép phá thử (Q1--Q4, Q6); commit 2781807.

  Đánh giá hiệu quả chiến dịch xả hàng 90 ngày thực địa                                               Thiết kế đề xuất \[ĐX\]                                              Khung 4 chỉ số và công thức quy đổi tại Mục 5.5.4.
  -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

# PHẦN 3. CÁC MỤC BỔ SUNG CHO CHƯƠNG 5 --- KIỂM THỬ ODOO, ĐÁNH GIÁ KINH TẾ VÀ THẢO LUẬN

## 5.4. Kiểm thử chấp nhận (UAT) và khả năng tái lập phân hệ Odoo ERP

### 5.4.1. Bộ dữ liệu minh họa và kết quả kiểm thử hai tầng

Phân hệ Odoo được kiểm thử trên bộ dữ liệu đóng băng gồm 40 bản ghi rủi ro (max_id = 120, trong đó có 8 bản ghi lịch sử gán mã legacy-001...008 để bảo toàn bất biến UNIQUE không NULL) và 3 khách hàng minh họa chạm đúng ba nhánh ngưỡng phân loại cấp cửa hàng: Shop Mẹ và Bé Hana (id 11, 68/150 SKU = 45,33% → Cao), Tạp hóa Minh Anh (id 13, 12/150 SKU = 8,00% → Thấp) và Shop Thời trang Zizi (id 12, 20/80 SKU = 25,00% → Trung bình, ở trạng thái lưu trữ MẤT nhưng bảo toàn chỉ số phân tích).

Quá trình kiểm chứng tổ chức theo hai tầng bổ trợ nhau: (1) Tầng tự động bằng tệp verify_final.sql v7 gồm 55 phép kiểm phân ba tầng A/B/F (Dữ liệu D1--D14, Cấu hình C1--C15, Bảo mật S1--S5, Tác vụ dọn kho A0--A6, Nhật ký & Đối tác T1--T7, Định mức & Webhook Q1--Q6). Đáng chú ý, công cụ kiểm chứng thiết kế ba nhánh kết luận (Đạt / Không đạt / Chưa kết luận được khi số phép chạy nhỏ hơn ngưỡng) để triệt tiêu lỗi báo đạt giả trên tập rỗng. Kết quả đạt tuyệt đối 50/50 PASS trên DB nộp bài SupplyForceAI (0 FAIL, 5 SKIP tầng B, Hình 5.1) và 51/51 PASS trên DB kiểm thử sf_test (0 FAIL, 4 SKIP tầng F). (2) Tầng hành vi thủ công và tích hợp gồm 66 kịch bản L2 của Phase 1--4, 20/20 ca kiểm thử UAT-06 (Hình 5.2), 6/6 mẫu thư kiểm chứng qua SMTP Mailpit (độ trễ 28--335 ms), 11/11 ca kiểm soát kép chứng minh chặn thật trên SupplyForceAI qua savepoint/rollback (chặn thiếu trường, nhảy cóc, tự duyệt, Sales id 40 và Administrator id 2) cùng 16 kịch bản chấp nhận người dùng (UAT-01...16, chi tiết tại Phụ lục II).

![](media/image17.png){width="5.8in" height="2.415449475065617in"}

*Hình 5.1. Kết quả chạy bộ kiểm chứng tự động verify_final.sql v7 trên cơ sở dữ liệu nộp bài SupplyForceAI (50/55 PASS, 0 FAIL, 5 SKIP tầng B).*

![](media/image11.png){width="5.6in" height="4.073819991251094in"}

*Hình 5.2. Cơ hội UAT-06 (id 30) ở giai đoạn Đang hoạt động (ĐẠT/is_won), đáp ứng đầy đủ Tiêu chí nghiệm thu #5 trên sf_test.*

**Bảng 5.1. Kết quả đo sáu tiêu chí nghiệm thu UAT phân hệ Odoo ERP (ngày 15/12/2026)**

  ------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **\#**        **Tiêu chí nghiệm thu**                          **Ngưỡng**    **Kết quả đo được**                                                    **Đánh giá**
  ------------- ------------------------------------------------ ------------- ---------------------------------------------------------------------- --------------
  1             Không yêu cầu nào bị mất (bản ghi mồ côi)        100%          0/3 bản ghi mồ côi                                                     Đạt

  2             Không cơ hội vượt hạn giai đoạn                  ≤ 5%          0/1 vượt hạn                                                           Đạt

  3             Không từ chối thiếu lý do mất khách              100%          0/1 lưu trữ thiếu lý do                                                Đạt

  4             Thông báo trong ứng dụng ≤ 30 phút & gửi email   ≥ 95%         0,0 phút trong app (n=2); 6/6 email Mailpit trong 28--335 ms (\< 1s)   Đạt

  5             Cấp quyền có người kiểm tra & thời điểm hợp lệ   100%          1/1 (UAT-06 id 30: x_audit_by=40, duyệt bởi id 7 ≠ 40, is_won=true)    Đạt

  6             Thời gian đến lần đồng bộ đầu tiên               ≤ 4 ngày      Trung vị 1,23 ngày (n=3)                                               Đạt
  ------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Ghi nhận giới hạn UAT:** Giới hạn phương pháp luận của UAT: Do hệ thống chưa vận hành trên khách hàng thật, kiểm thử chấp nhận được thực hiện theo phương thức đóng vai theo đúng phân quyền (role-based walkthrough: Nhân viên Sales id 40, Trưởng nhóm Sales id 7, Administrator id 2) trên cỡ mẫu đóng băng nhỏ (n = 1 đến n = 3). Vì vậy, kết quả 6/6 tiêu chí và nhận định thời gian làm quen ≤ 15 phút (NFR-01) mang ý nghĩa xác minh chuẩn chức năng (functional baseline) ở mức nguyên mẫu, không thay thế kiểm định SLA thống kê hay khảo sát người dùng ngoài nhóm trên thực địa.

### 5.4.2. Khả năng tái lập cấu hình và thử nghiệm khai báo hóa

Cấu trúc triển khai phân tách rõ hai lớp: toàn bộ mô hình dữ liệu (sf.risk.snapshot, sf.transaction.log, sf.plan.quota), 15 trường mở rộng, giao diện hai trang, logic tác vụ dọn kho và webhook outbound tái lập được 100% từ mã nguồn module sf_risk_snapshot; trong khi cấu hình nghiệp vụ tạo qua giao diện (5 giai đoạn, 8 lý do, 4 sản phẩm, 2 bảng giá, 3 mẫu hợp đồng, 9 quy tắc, 6 mẫu thư) nằm trong cơ sở dữ liệu. Do đó, bản sao lưu chốt backups/sf_final_20261216_final_v3.dump (kích thước 11.180.296 byte, SHA-256: EEF6A65E2ACE3F1FEC2109E10E2A967B8ECC3034CC1B259090BE61DB58617FD8) là thành phần bắt buộc của sản phẩm bàn giao và đã được kiểm chứng khôi phục thực tế bằng lệnh pg_restore \--clean \--no-owner sang cơ sở dữ liệu tạm (sf_restore_v3_check), đạt lại trọn vẹn 50/50 phép kiểm v7.

Nhóm cũng đã thử nghiệm xuất toàn bộ 53 bản ghi cấu hình trên 13 mô hình sang tệp XML khai báo (config_seed.xml) để dựng lại hoàn toàn từ mã nguồn. Tuy nhiên, dù bộ kiểm chứng theo định danh báo đạt 56/56, kiểm tra dữ liệu thật phát hiện ba lỗi ngữ nghĩa nghiêm trọng: bốn giai đoạn ghi đè mã ngoài của module crm bị bỏ qua do cờ noupdate (giữ tên tiếng Anh); nhân tử đơn vị tính Tháng bị xuất thành 1,0 (hiểu 1 tháng = 1 ngày); và các mẫu thư thiếu trường tiêu đề. Vì rủi ro ghi đè ngược khi nâng cấp, tệp XML được rút khỏi manifest và ghi nhận thành hướng phát triển kèm yêu cầu kiểm chứng theo giá trị.

## 5.5. Đánh giá chi phí -- lợi ích và khả năng áp dụng thực tiễn

### 5.5.1. Phân tầng độ tin cậy số liệu và cơ cấu chi phí vận hành

Mục này trình bày mô hình phân tích khả thi kinh tế (không phải báo cáo tài chính thực nghiệm). Mọi số liệu được gắn nhãn theo ba mức tin cậy: \[ST\] cho đơn giá bán ba gói thuê bao đã cấu hình trong Odoo; \[TT\] cho mặt bằng giá niêm yết hạ tầng đám mây và bản quyền Odoo Enterprise; và \[GD\] cho tỷ trọng chọn gói (60/30/10), biến phí lượt chạy, điểm hòa vốn và tỷ lệ lợi ích/chi phí (BCR). Tuân thủ nguyên tắc hai chủ thể, chi phí -- lợi ích của nhà cung cấp và của nhà bán hàng được tính tách biệt, không cộng gộp.

Chi phí cố định hạ tầng hằng tháng cho phương án tự vận hành ước tính 2.700.000 đồng \[TT\] (gồm VPS SupplyForge AI 4 vCPU/8 GB RAM: 1,2 triệu; VPS Odoo 2 vCPU/4 GB RAM: 0,6 triệu; Object Storage sao lưu: 0,25 triệu; tên miền/SSL/SMTP: 0,25 triệu; giám sát hạ tầng: 0,4 triệu). Phương án thuê ngoài vận hành bổ sung 7.500.000 đ/tháng nhân sự bán thời gian \[GD\], nâng tổng định phí lên 10.200.000 đ/tháng (mô hình chưa vốn hóa chi phí thu hút khách hàng CAC và công sức tiền bán hàng của bước audit miễn phí).

**Bảng 5.2. Phân rã biến phí, biên lợi nhuận gộp theo gói và phân tích độ nhạy điểm hòa vốn \[GD\]**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Gói / Kịch bản phân bổ**            **Giá bán / ARPU (đ/tháng)**   **Biến phí bình quân (đ)**   **Lãi gộp / khách (đ)**   **Biên gộp (%)**   **Hòa vốn tự vận hành / thuê ngoài**
  ------------------------------------- ------------------------------ ---------------------------- ------------------------- ------------------ --------------------------------------
  SF-BASIC (Cơ Bản) \[ST\]              499.000                        65.500                       433.500                   86,87%             ---

  SF-ADV (Nâng Cao) \[ST\]              1.290.000                      184.350                      1.105.650                 85,71%             ---

  SF-ENT (Doanh Nghiệp) \[ST\]          3.900.000                      1.173.500                    2.726.500                 69,91%             ---

  Kịch bản Thận trọng (100% Basic)      499.000                        65.500                       433.500                   86,87%             7 khách / 24 khách

  Kịch bản Cơ sở (60% / 30% / 10%)      1.076.400                      211.955                      864.445                   80,31%             4 khách / 12 khách

  Kịch bản Tích cực (30% / 50% / 20%)   1.574.700                      346.525                      1.228.175                 77,99%             3 khách / 9 khách
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### 5.5.2. So sánh chi phí nền tảng 36 tháng và tỷ lệ lợi ích/chi phí (BCR) cho nhà bán hàng

Xét riêng chi phí bản quyền phần mềm và thiết lập phân hệ ERP trong 36 tháng cho 5 người dùng nội bộ (tách biệt chi phí VPS đã tính ở trên): phương án Odoo Enterprise gói Custom (\~24,90 USD/user/tháng × 5 user × 36 tháng, bắt buộc gói Custom để cài module tự phát triển) tiêu tốn khoảng 112.000.000 đồng \[TT\]; trong khi phương án Odoo 18 Community kết hợp 4 module OCA chỉ tốn khoảng 2.750.000 đồng chi phí cài đặt ban đầu --- tiết kiệm khoảng 109.250.000 đồng (97,5%).

Ở góc nhìn nhà bán hàng, áp dụng công thức BCR = (Vốn tồn rủi ro bình quân/năm × Tỷ lệ tiết kiệm ròng kỳ vọng 15,35%/năm) / Phí thuê bao cả năm \[GD\] (mức 15,35% thận trọng hơn mức 34,3% ở ví dụ đơn lẻ Mục 4.2.1 để trừ biên an toàn vận hành), kết quả phân khúc cho thấy sự phân hóa rõ rệt (Bảng 5.3).

**Bảng 5.3. Ước tính tỷ lệ lợi ích/chi phí (BCR) theo phân khúc nhà bán hàng \[GD\]**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Gói dịch vụ**      **Phí cả năm \[ST\]**   **Vốn tồn rủi ro giả định \[GD\]**   **Lợi ích kỳ vọng/năm \[GD\]**   **BCR \[GD\]**   **Hàm ý cấu hình thực tế**
  -------------------- ----------------------- ------------------------------------ -------------------------------- ---------------- ----------------------------------------------------------------------------------------------
  SF-BASIC (499k/th)   5.988.000 đ             \~30 triệu đ                         \~4,61 triệu đ                   0,77             Hòa vốn ở mức vốn tồn ≥ 39 triệu đ → không gán chiết khấu 10%; dùng audit miễn phí làm phễu.

  SF-ADV (1.290k/th)   15.480.000 đ            \~184 triệu đ                        \~28,24 triệu đ                  1,82             Phân khúc trọng tâm kích cầu → gán ưu đãi 10% bảng giá Khách hàng mới.

  SF-ENT (3.900k/th)   46.800.000 đ            \~800 triệu đ                        \~122,80 triệu đ                 2,62             Giá đàm phán trực tiếp → tắt tính giá tự động trên hợp đồng năm.
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### 5.5.3. Khung đánh giá chiến dịch xả hàng 90 ngày \[ĐX\] và khả năng áp dụng cho SME

Để chuyển đổi mô hình dự báo thành bằng chứng thực nghiệm khi triển khai thí điểm 90 ngày, khóa luận thiết kế khung đánh giá gồm bốn chỉ số đo trực tiếp: (1) Tỉ lệ vốn thu hồi (doanh thu xả hàng / giá vốn tồn), (2) Thời gian từ cảnh báo đến hết tồn, (3) Mức giảm giá thực tế so với giá niêm yết, và (4) Tồn kho dư \> 90 ngày sau xử lý. Công thức quy đổi tiết kiệm mỗi mã hàng là: Giá vốn × \[(1 − tỉ lệ thu hồi cũ) − (1 − tỉ lệ thu hồi mới)\] + chi phí lưu kho tiết kiệm được. Bốn hạn chế phương pháp cần lưu ý khi triển khai thí điểm là: chưa có khách hàng thật, cỡ mẫu nhỏ (phải so sánh trước--sau), hiệu ứng học tập theo thời gian, và chưa tách riêng được đóng góp của lời giải thích SHAP so với bản thân cảnh báo (cần thử nghiệm đối chứng có/không có giải thích ở nghiên cứu tiếp theo).

Về khả năng áp dụng thực tiễn cho nhà bán hàng SME Việt Nam, giải pháp xử lý đồng thời bốn rào cản chính: (i) hỗ trợ song song luồng nhập CSV 3 trường bắt buộc cho nhóm chưa có ERP; (ii) chỉ yêu cầu tài khoản dịch vụ chỉ đọc 6 mô hình tối thiểu để giảm lo ngại lộ dữ liệu; (iii) tiết kiệm 97,5% chi phí bản quyền nhờ Odoo Community + OCA; và (iv) áp dụng mô hình bán hàng có hỗ trợ (sales-assisted) kèm audit dữ liệu đầu vào để khắc phục dữ liệu bẩn/thiếu giá vốn.

## 5.6. Thảo luận tổng hợp --- Mười bài học kỹ thuật từ triển khai tích hợp ERP

Bên cạnh thảo luận về giới hạn mô hình và hiệu năng tải ở Mục 5.2--5.3, quá trình triển khai thực chiến phân hệ Odoo 18 ERP (gồm 6 bài học giai đoạn lõi và 4 bài học mở rộng Phase 1--4) rút ra mười bài học kỹ thuật đều gắn với sự cố có thật và phép kiểm khắc phục tương ứng (Bảng 5.4). Trong đó, bốn phát hiện có giá trị tham khảo cao nhất cho các hệ thống tích hợp ERP gồm: (1) cấu hình đúng cú pháp không đồng nghĩa đúng nghiệp vụ (cờ is_won để NULL làm báo cáo bằng 0 mà không báo lỗi); (2) ẩn nút không phải biện pháp kiểm soát (chỉ chặn ở tầng dữ liệu mới phủ được Kanban/API); (3) công cụ kiểm chứng thiếu nhánh \'Chưa kết luận được\' sẽ báo đạt giả trên tập rỗng; và (4) các cơ chế đặc thù của Odoo 18 ORM (cache Float 0.0 để lại NULL trong PostgreSQL, \_\_slots\_\_ trên BaseModel, \@ormcache trên tham số hệ thống, tách cursor log_isolated chống mất nhật ký khi 500 rollback, và đẩy webhook sau commit qua cr.postcommit.add).

**Bảng 5.4. Tổng hợp mười bài học kỹ thuật rút ra từ triển khai tích hợp Odoo 18 ERP**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **\#**            **Bài học kỹ thuật**                     **Sự cố gốc phát hiện thực tế**                                                                                                        **Cơ chế / Phép kiểm khắc phục**
  ----------------- ---------------------------------------- -------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------
  1                 Cú pháp đúng ≠ nghiệp vụ đúng            Cờ is_won để NULL thay vì false làm báo cáo chuyển đổi bằng 0.                                                                         Phép kiểm C3: cấm giá trị NULL ở cột điều kiện lọc.

  2                 Ẩn nút ≠ kiểm soát                       Bốn lần thử xpath thất bại; Kanban và API vẫn vượt qua giao diện.                                                                      Chặn ở tầng dữ liệu (15 → 17 → 19); readonly đặt ở tầng View.

  3                 API đạt ≠ giao diện đúng                 7/7 test API đạt nhưng trường x_critical_sku_count không ghi vào lead.                                                                 Phép kiểm D7: đối chiếu chéo trực tiếp snapshot ↔ crm.lead.

  4                 Ghi một phần ≠ thành công                Hiển thị mâu thuẫn 8,00% nằm cạnh 0 mã hàng mà không có ngoại lệ.                                                                      Hằng LEAD_SYNC_FIELDS đồng bộ đủ 5/5 trường + D7.

  5                 Kiểm thử đạt ≠ có kiểm thử               Lỗi SQL làm bảng kết quả rỗng nhưng điều kiện fail=0 vẫn in \'ĐẠT\'.                                                                   Bổ sung nhánh \'Chưa kết luận được\' khi số phép chạy thiếu.

  6                 Tồn tại ≠ đúng nội dung                  56/56 XML đạt định danh nhưng sai 3 ngữ nghĩa; C4/C9 đạt nhưng ẩn mojibake, HTML escape, Markup.replace() lỗi im lặng & quyền Admin.   Kiểm theo giá trị thực + tự kiểm cấu trúc sau ghi + Mailpit & 11/11 ca savepoint/rollback.

  7                 Cache Float 0.0 ≠ đã ghi DB              12/40 bản ghi 0% bị NULL trong PostgreSQL do cache mặc định ORM.                                                                       Tính toán ngay trong \@api.model_create_multi + phép kiểm D14.

  8                 ORM \_\_slots\_\_ & \@ormcache           Gán thuộc tính động lên self gây 500; UPDATE psql không xóa cache.                                                                     Trả qua return value; thay đổi tham số qua set_param().

  9                 Log chung cursor mất khi rollback        Ngoại lệ HTTP 500 gây rollback xóa sạch dòng nhật ký lỗi.                                                                              Tách đường ghi log_isolated (cursor độc lập) + request_uid UNIQUE.

  10                Gọi webhook trong transaction gây lệch   Nguy cơ đẩy sự kiện kích hoạt gói của một giao dịch bị hủy.                                                                            Đẩy qua cr.postcommit.add() + retry backoff (tách outbox khi tải cao).
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

# PHẦN 4. NỘI DUNG ĐÓNG GÓP CHO CHƯƠNG 6 --- KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN

## 6.1 -- 6.3. Kết quả đạt được và đóng góp nổi bật của phân hệ Nghiệp vụ & ERP

- **Về phân tích nghiệp vụ và chuẩn hóa dữ liệu:** Hoàn thành trọn vẹn phân tích hiện trạng theo khung 3 trục (độ trễ -- độ phân giải -- khả năng giải thích), mô hình hóa quy trình AS-IS/TO-BE (BPMN 2.0), đặc tả yêu cầu SF-EP-001 và bộ tài liệu ánh xạ dữ liệu đa nguồn 4 thành phần SF-DM-001 (phát hiện 3 điểm cần đồng bộ mã nguồn G1--G3).

- **Về hệ thống ERP và tích hợp:** Cấu hình và lập trình hoàn chỉnh phân hệ quản trị dịch vụ trên Odoo 18 Community (module sf_risk_snapshot v18.0.1.1.5, tag dx-hotfix-20261216-final) cùng 4 module OCA thuê bao: pipeline 5 giai đoạn, 15 trường mở rộng, 9 quy tắc tự động hóa (kiểm soát kép 15 → 17 → 19 không có cửa sau cho quản trị viên), 6 mẫu thư kiểm chứng thực tế qua Mailpit, tác vụ dọn kho chống nhiễu 3 lớp, đồng bộ đối tác 3 lớp, nhật ký giao dịch bất biến 2 lớp và webhook outbound đẩy quyền lợi.

- **Về phương pháp kiểm chứng và đánh giá khả thi:** Xây dựng bộ kiểm chứng tự động 55 phép verify_final.sql v7 có cơ chế tự phát hiện \'chưa kết luận được\' (50/50 PASS SupplyForceAI, 51/51 PASS sf_test), 66 ca L2 Phase 1--4, 11/11 ca kiểm soát kép trên DB chính qua savepoint/rollback, kiểm chứng khôi phục thực tế bản sao lưu pg_restore (kèm SHA-256), và xây dựng mô hình chi phí -- lợi ích tách bạch hai chủ thể (tiết kiệm 97,5% bản quyền ERP 3 năm \[TT\], điểm hòa vốn 4/12 khách \[GD\]).

## 6.4. Hạn chế còn tồn đọng của phân hệ ERP & Tích hợp

- Chưa kết nối trực tiếp hai hệ thống trên môi trường vận hành thật: phía Odoo đã hoàn thiện API tiếp nhận và webhook outbound (kiểm chứng qua mock server), nhưng đầu nhận quyền lợi và bộ đếm Redis/middleware chặn 429 phía nền tảng AI vẫn ở trạng thái \[ĐX\].

- Ba quy tắc kiểm soát 15/17/19 hiện chốt chặt cổng phê duyệt (Đã duyệt), chưa bổ sung chốt chặn máy trạng thái tuần tự (state-machine guard) ngăn thao tác kéo nhảy trực tiếp sang Đang hoạt động.

- Webhook outbound đẩy qua cr.postcommit.add(\...) thực thi đồng bộ trên worker HTTP (có thể giữ worker tối đa \~21 giây nếu máy chủ đích treo ở tải đồng thời cao).

- Cấu hình nghiệp vụ nằm trong cơ sở dữ liệu (phụ thuộc bản sao lưu pg_dump để tái lập); UAT mới thực hiện đóng vai nội bộ trên cỡ mẫu đóng băng nhỏ; và các chỉ số kinh tế (Chương 5.5) ở mức mô hình giả định \[GD\] chưa đo trên chiến dịch xả hàng 90 ngày thực tế.

## 6.5. Hướng phát triển tiếp theo

- Hoàn thiện bộ đếm Redis và middleware giới hạn tần suất 429 phía nền tảng AI để tiếp nhận trực tiếp webhook outbound từ Odoo, khép kín luồng quản trị hạn mức hai chiều; đồng thời thống nhất quy tắc xử lý đơn hoàn/số lượng âm và vá lỗi G1 trong column_mapper.py.

- Tách luồng đẩy webhook outbound từ cr.postcommit.add(\...) sang hàng đợi bất đồng bộ (bảng outbox + cron hoặc queue_job) để chống nghẽn worker HTTP ở tải cao.

- Bổ sung chốt chặn chuyển trạng thái tuần tự (state-machine guard) cho giai đoạn Đang hoạt động và phát triển bộ khai báo hóa cấu hình (XML/script) đi kèm kiểm chứng theo giá trị nghiệp vụ để tái lập hoàn toàn từ mã nguồn.

- Triển khai thí điểm tối thiểu một chu kỳ 90 ngày với 3--5 nhà bán hàng SME thực tế (có nhóm đối chứng) để đo lường dữ liệu vận hành thật thay thế các tham số giả định \[GD\].

# PHỤ LỤC I. MÃ NGUỒN BỐN QUY TẮC KIỂM SOÁT VÀ ĐỐI CHIẾU MÃ KỸ THUẬT

**Quy tắc 15 (\[B\] --- ir.actions.server id 503): Chặn duyệt khi thiếu thông tin ERP bắt buộc**

  ---------------------------------------------------------------------
  missing = \[\]\
  if not record.x_erp_odoo_url:\
  missing.append(\'URL Odoo\')\
  if not record.x_erp_sku_count:\
  missing.append(\'Số SKU dự kiến\')\
  if not record.x_erp_has_cost:\
  missing.append(\'Có giá vốn?\')\
  if missing:\
  raise UserError(\'Chưa thể duyệt. Thiếu: \' + \', \'.join(missing))

  ---------------------------------------------------------------------

**Quy tắc 16 (\[C1\] --- id 504): Ghi nhận người kiểm tra (không dùng sudo())**

  --------------------------------------------------------------------
  record.write({\'x_audit_by\': env.user.id})

  --------------------------------------------------------------------

**Quy tắc 17 (\[C2\] --- id 505): Chặn nhảy cóc (x_audit_by rỗng) và chặn tự duyệt**

  ---------------------------------------------------------------------
  if not record.x_audit_by:\
  raise UserError(\
  \'Cơ hội phải qua giai đoạn Kiểm tra để ghi nhận người kiểm tra \'\
  \'trước khi chuyển sang Đã duyệt.\'\
  )\
  if record.x_audit_by.id == env.user.id:\
  raise UserError(\
  \'Người duyệt phải khác người đã kiểm tra. Không có ngoại lệ.\'\
  )

  ---------------------------------------------------------------------

**Quy tắc 19 (\[B3\] --- id 507): Chỉ trưởng nhóm bán hàng được duyệt sang Đã duyệt**

  ---------------------------------------------------------------------------
  if not env.user.has_group(\'sales_team.group_sale_manager\'):\
  raise UserError(\'Chỉ trưởng nhóm được duyệt yêu cầu ERP sang Granted.\')

  ---------------------------------------------------------------------------

**Bảng PL-1. Đối chiếu mã kỹ thuật ASCII và tên nghiệp vụ tiếng Việt**

  -------------------------------------------------------------------------------------------------------------------------------
  **Mã kỹ thuật**                           **Tên nghiệp vụ tương ứng**
  ----------------------------------------- -------------------------------------------------------------------------------------
  \[B\] Chan Granted thieu thong tin        Chặn chuyển sang Đã duyệt khi thiếu thông tin ERP bắt buộc

  \[C1\] Ghi nguoi kiem tra khi vao Audit   Ghi nhận người kiểm tra vào x_audit_by khi vào giai đoạn Kiểm tra

  \[C2\] Chan tu duyet                      Chặn nhảy cóc khi chưa kiểm tra và chặn người kiểm tra tự duyệt

  \[B3\] Kiem soat quyen duyet Granted      Chỉ thành viên nhóm trưởng nhóm bán hàng được duyệt sang Đã duyệt

  ERP-Q1 ... ERP-Q5                         Năm quy tắc nhắc việc tự động theo thời gian (24h, 3 ngày, 1 ngày, 7 ngày, 14 ngày)
  -------------------------------------------------------------------------------------------------------------------------------

# PHỤ LỤC II. DANH MỤC 16 KỊCH BẢN UAT, CHECKLIST VÀ BẢN ĐỒ TRUY VẾT SQL

**Bảng PL-2. Tóm tắt 16 kịch bản kiểm thử chấp nhận người dùng (UAT-01...16)**

  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Mã**            **Nhóm**          **Kịch bản kiểm thử**                                                                    **Kết quả mong đợi / Xác minh**
  ----------------- ----------------- ---------------------------------------------------------------------------------------- -------------------------------------------------------------------------------------------------------------------------------------
  UAT-01            Odoo              Cơ hội xuất hiện đúng trong pipeline                                                     Ở giai đoạn Mới, đủ 5 trường ERP, sinh nhắc Q1 sau 24h (EV-30, 31).

  UAT-02            Odoo              Chuyển sang giai đoạn Kiểm tra                                                           Lưu được dù trống trường; \[C1\] tự ghi x_audit_by (EV-31, 34).

  UAT-03            Odoo              Trưởng nhóm duyệt sang Đã duyệt                                                          Đủ 3 trường, lưu được, sinh việc Q3 cho vận hành (EV-34).

  UAT-04            Odoo              Chặn duyệt khi thiếu thông tin                                                           Bị chặn bởi Quy tắc 15, nêu đúng tên trường thiếu (EV-45).

  UAT-05            Odoo              Từ chối kèm lý do, gửi thư ERP-YC-03                                                     Rời pipeline bằng lưu trữ (active=False), chèn đúng lý do (EV-52).

  UAT-06            Odoo              Cấp quyền kỹ thuật → Đang hoạt động                                                      Ghi thời điểm cấp, cờ is_won=True trên báo cáo (id 30, EV-48).

  UAT-07            Odoo              Thu hồi quyền không xóa dữ liệu                                                          Bảng sf.risk.snapshot cấm xóa; gửi ERP-YC-05 (EV-42).

  UAT-08            Odoo              Chặn người kiểm tra tự duyệt                                                             Bị chặn bởi Quy tắc 17 dù đủ 3 trường (EV-46).

  UAT-09            Odoo              Chặn người không phải trưởng nhóm                                                        Bị chặn bởi Quy tắc 19 (chặn cả Sales và Admin id 2, EV-47).

  UAT-10..16        AI App            Luồng khách yêu cầu kết nối, kiểm tra định dạng URL, phân quyền 403 và hết hạn tự động   Hiển thị đúng trạng thái quyền, trả mã ERP-YYYY-NNNN, chặn form thiếu/sai URL, chặn 403 khi thiếu quyền, gửi ERP-YC-05 khi hết hạn.
  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Bảng PL-3. Bản đồ truy vết số liệu cấu hình (odoo_config_dump_v2.sql & verify_final.sql v7)**

  ----------------------------------------------------------------------------------------------------------------------------------------
  **Nhóm đối tượng trong báo cáo**           **Bảng / Câu truy vấn truy vết PostgreSQL**
  ------------------------------------------ ---------------------------------------------------------------------------------------------
  Môi trường, module & quyền truy cập        ir_module_module (state=\'installed\'); ir_model_access (sf.risk.snapshot)

  Mô hình rủi ro & 15 trường mở rộng         ir_model_fields (sf.risk.snapshot; crm.lead WHERE name \~ \'\^x\_\'); ir_ui_view (readonly)

  Pipeline 5 giai đoạn & 8 lý do mất         crm_stage (team_id=4 ORDER BY sequence); crm_lost_reason

  9 quy tắc tự động hóa & 6 mẫu thư          base_automation; ir_actions_server (503,504,505,507); mail_template (27..32)

  Thương mại, hợp đồng & cron định kỳ        product_template JOIN uom_uom; product_pricelist_item; contract_template; ir_cron (id=29)

  Dữ liệu minh họa & 55 phép kiểm v7         crm_lead (11,12,13); sf_risk_snapshot (40 dòng, max_id=120); verify_final.sql v7

  Mở rộng Phase 2--4 (Dọn kho, Log, Quota)   mail_activity (A0--A6); sf_transaction_log & res_partner (T1--T7); sf_plan_quota (Q1--Q6)
  ----------------------------------------------------------------------------------------------------------------------------------------

# TÀI LIỆU THAM KHẢO BỔ SUNG (PHẦN NGHIỆP VỤ & ODOO ERP)

\[B1\] Object Management Group (OMG). (2011). Business Process Model and Notation (BPMN), Version 2.0. OMG Document Number: formal/2011-01-03.

\[B2\] Odoo S.A. (2024). Odoo 18.0 Technical & Functional Documentation (ORM API, Automated Actions, Security & Mail Templates). https://www.odoo.com/documentation/18.0/

\[B3\] Odoo Community Association (OCA). (2024). OCA/contract (contract, contract_sale, contract_payment_mode) & OCA/bank-payment (account_payment_partner), Branch 18.0. GitHub Repositories.

\[B4\] Krawczyk, H., Bellare, M., & Canetti, R. (1997). HMAC: Keyed-Hashing for Message Authentication. Internet Engineering Task Force (IETF), RFC 2104.

\[B5\] PostgreSQL Global Development Group. (2024). PostgreSQL 15 Documentation (Unique Constraints, Partial Indexes, pg_dump and pg_restore). https://www.postgresql.org/docs/15/
