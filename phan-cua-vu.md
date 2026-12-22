**Bảng 1.1. Thông tin nhóm thực hiện và phạm vi bản ghép**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Hạng mục**                       **Nội dung**
  ---------------------------------- --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  Giảng viên hướng dẫn               ThS. Tạ Việt Phương

  Sinh viên thực hiện                1\. Nguyễn Đại Tùng (23521742) --- Lõi Học máy, XAI & Nền tảng SupplyForge AI\
                                     2\. Đỗ Văn Vũ (23521804) --- Phân tích Nghiệp vụ, Tích hợp Odoo ERP & Đánh giá kinh tế

  Mục đích tài liệu này              Cô đọng 21 chương báo cáo kỹ thuật Odoo ERP thành các cụm chuẩn học thuật để ghép trực tiếp vào khung 6 chương KLTN chung; đã đồng bộ thuật ngữ, tách rõ hai bối cảnh dữ liệu và giữ chỗ chờ cho mục khảo sát.

  Ngày chuẩn bị bản ghép             Tháng 12/2026 (đồng bộ bản chốt phân hệ Odoo ERP)
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Bảng 1.2. Quy ước ký hiệu dùng xuyên suốt phần Nghiệp vụ & ERP**

  --------------------------------------------------------------------------------------------------------------------------------------
  **Ký hiệu**                        **Ý nghĩa**
  ---------------------------------- ---------------------------------------------------------------------------------------------------
  \[ST\]                             Số thật, đọc trực tiếp từ cơ sở dữ liệu SupplyForceAI hoặc tập dữ liệu sản phẩm gốc.

  \[TT\]                             Tham chiếu mặt bằng giá niêm yết công khai trên thị trường (hạ tầng đám mây, bản quyền phần mềm).

  \[GD\]                             Giả định --- chưa có dữ liệu vận hành thực tế, trình bày dưới dạng mô hình phân tích khả thi.

  \[ĐX\]                             Thiết kế đã hoàn chỉnh về mặt lập luận nhưng chưa triển khai trong phạm vi khóa luận.
  --------------------------------------------------------------------------------------------------------------------------------------

# PHẦN 1. NỘI DUNG BỔ SUNG CHO CHƯƠNG 1 --- GIỚI THIỆU

## 1.3.2. Mục tiêu cụ thể (Bổ sung mục tiêu tích hợp vận hành & khả thi)

- Mô hình hóa quy trình quản lý tồn kho hiện tại và mục tiêu, đặc tả ánh xạ dữ liệu đa nguồn (SF-DM-001), đồng thời cấu hình và phát triển phân hệ quản trị dịch vụ trên nền tảng Odoo 18 Community có cơ chế kiểm soát kép ở tầng dữ liệu, nhật ký giao dịch bất biến và quản trị thuê bao định kỳ.

- Kiểm thử chấp nhận người dùng, xác minh khả năng tái lập cấu hình của phân hệ Odoo ERP và xây dựng mô hình đánh giá chi phí – lợi ích tách biệt giữa góc nhìn nhà cung cấp và nhà bán hàng, làm cơ sở đánh giá khả năng áp dụng thực tiễn cho doanh nghiệp vừa và nhỏ (SME) tại Việt Nam.

## 1.3.3. Câu hỏi nghiên cứu (Bổ sung RQ5)

**RQ5.** Hệ thống hỗ trợ quyết định nhận diện rủi ro hàng bán chậm cần được tích hợp vào quy trình vận hành CRM/ERP như thế nào (về phân quyền kiểm soát kép, ánh xạ dữ liệu, đồng bộ hai chiều và quản trị thuê bao) để bảo đảm tính nhất quán dữ liệu, khả năng truy vết và tính khả thi kinh tế đối với nhà bán hàng SME?

## 1.4.2 – 1.4.3. Phân định hai bối cảnh dữ liệu và cầu nối thang đo rủi ro

Để bảo đảm tính chặt chẽ khoa học giữa phần nghiên cứu mô hình và phần tích hợp vận hành ERP, khóa luận tách bạch rõ hai bối cảnh dữ liệu và hai cấp độ rủi ro:

- **Bối cảnh thực nghiệm mô hình (cấp SKU — 4 mức):** Trong tập dữ liệu giao dịch Shopee ngành Mẹ & Bé (22/04/2021 – 15/12/2025, 940 SKU có giao dịch trên tổng số 1.335 sản phẩm), dữ liệu không có lịch sử tồn kho theo thời điểm và chỉ 88/1.335 sản phẩm (6,59%) có ghi nhận giá vốn gốc (1.247 giá trị còn lại được điền bổ sung). Do đó, mọi kết luận thực nghiệm mô hình ở Chương 3 và Mục 5.2 dừng ở proxy rủi ro lượng giao dịch ghi nhận thấp trong 60 ngày tới ở cấp từng SKU theo bốn mức: CRITICAL, HIGH_RISK, MEDIUM_RISK và LOW_RISK; không suy diễn thành tồn kho dư thừa hay quan hệ nhân quả từ SHAP.

- **Bối cảnh vận hành tích hợp ERP (cấp cửa hàng — 3 mức rủi ro rời bỏ):** Khi nhà bán hàng kết nối hệ thống quản trị của họ (quyền chỉ đọc tối thiểu sáu bảng dữ liệu, bao gồm tồn kho thực tế và chi tiết dòng đơn bán) với SupplyForge AI, phân hệ quản trị nội bộ (phân hệ quản trị nội bộ Odoo) tiếp nhận bản ghi tổng hợp rủi ro ở cấp cửa hàng. Tại cấp độ này, chỉ số rủi ro rời bỏ được tổng hợp thành ba mức dựa trên tỷ lệ phần trăm SKU rơi vào trạng thái CRITICAL: Cao (≥ 40%), Trung bình (20% – \< 40%) và Thấp (\< 20%). Các phân tích định lượng thiệt hại vốn tồn (Mục 4.2.1) và mô hình chi phí – lợi ích (Mục 5.5) được đặt trong bối cảnh vận hành có dữ liệu tồn kho/giá vốn và gắn nhãn giả định \[GD\] tường minh.

## 1.5. Cập nhật tóm tắt Chương 4 và Chương 5 trong Cấu trúc khóa luận

- **Chương 4 – Thiết kế và triển khai hệ thống:** Ngoài kiến trúc và triển khai lõi SupplyForge AI (nhập liệu, đặc trưng, dự báo, giải thích SHAP, API, giao diện người dùng, giám sát), chương bổ sung đầy đủ phần phân tích nghiệp vụ hiện tại và mục tiêu, đặc tả ánh xạ dữ liệu SF-DM-001 cùng thiết kế, cấu hình và tích hợp phân hệ quản trị Odoo 18 ERP (Mục 4.1.2–4.2, 4.3.1.1, 4.5.1, 4.5.2.2, 4.8–4.9).

- **Chương 5 – Đánh giá, kết quả và thảo luận:** Bổ sung kết quả kiểm thử chấp nhận và khả năng tái lập phân hệ Odoo ERP (Mục 5.4), mô hình đánh giá chi phí – lợi ích và khả năng áp dụng thực tiễn (Mục 5.5), cùng thảo luận tổng hợp mười bài học kỹ thuật từ quá trình triển khai tích hợp (Mục 5.6).

# PHẦN 2. CÁC MỤC THUỘC CHƯƠNG 4 --- PHÂN TÍCH NGHIỆP VỤ, KIẾN TRÚC TÍCH HỢP VÀ PHÂN HỆ ODOO ERP

## 4.1.2. Các bên liên quan, vai trò người dùng và bối cảnh sử dụng

Hệ thống phục vụ đồng thời hai nhóm bối cảnh: (i) nhà bán hàng thương mại điện tử SME (quy mô khoảng 80–1.000 SKU, ngành Mẹ & Bé, Tạp hóa, Thời trang) cần nhận diện sớm SKU có rủi ro bán chậm để rà soát tồn kho; và (ii) đội ngũ vận hành dịch vụ nội bộ trên phân hệ quản trị nội bộ Odoo gồm ba vai trò tách biệt nhằm bảo đảm kiểm soát kép (Hình 4.21).

\[CHÈN HÌNH 4.21 — Sơ đồ phân vai các bên liên quan và ranh giới quyền hạn | Nội dung cần vẽ: Bốn tác nhân (Nhà bán hàng tương tác giao diện SupplyForge AI / Odoo khách chỉ đọc; Nhân viên kinh doanh, Trưởng nhóm kinh doanh và Bộ phận vận hành tương tác phân hệ quản trị khách hàng của Odoo), kèm mũi tên luồng nghiệp vụ và nhãn giới hạn quyền (Nhà bán hàng không vào hệ thống quản trị nội bộ; nhân viên kinh doanh không duyệt sang Đã duyệt do Quy tắc 17 & 19; Trưởng nhóm không tự duyệt cơ hội tự kiểm tra do Quy tắc 17; bộ phận vận hành thao tác theo tác vụ tự động và không được xóa nhật ký rủi ro). | Chú thích: Hình 4.21. Phân vai các bên liên quan và giới hạn quyền hạn chính trong quy trình vận hành.\]

## 4.1.3. Tổ chức yêu cầu theo BABOK và nguyên tắc kiểm chứng ba lớp

Tài liệu đặc tả yêu cầu nghiệp vụ (SF-EP-001) được tổ chức theo mạch chuẩn hóa của BABOK: mục tiêu → phạm vi → tác nhân → yêu cầu chức năng (FR) → yêu cầu phi chức năng (NFR) → kịch bản chấp nhận (UAT) → ma trận truy vết. Để khắc phục tình trạng cấu hình lưu được trên giao diện nhưng sai hành vi thực tế, mọi hạng mục cấu hình và tích hợp ERP phải vượt qua ba lớp kiểm chứng tuần tự (Bảng 4.2) trước khi ghi nhận hoàn thành.

**Bảng 4.2. Nguyên tắc kiểm chứng ba lớp (L1/L2/L3) cho phân hệ ERP**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Lớp**           **Câu hỏi kiểm chứng**                            **Phương thức xác minh**                                                **Xử lý khi không đạt**
  ----------------- ------------------------------------------------- ----------------------------------------------------------------------- --------------------------------------
  L1 · Tồn tại      Cấu hình có lưu bền vững trong cơ sở dữ liệu?      Lưu không báo lỗi; tải lại trang và truy vấn cơ sở dữ liệu để đối chiếu.   Ghi THẤT BẠI (không ghi \'đã thử\').

  L2 · Hành vi      Hệ thống có thực thi đúng logic nghiệp vụ?        Chạy kịch bản kiểm thử hành vi và kiểm thử phủ định.                        Ghi CHƯA XÁC NHẬN.

  L3 · Bằng chứng   Người khác có đối chiếu lại độc lập được không?   Lưu ảnh chụp màn hình có chú thích (EV-xx) và nhật ký chạy kiểm thử.        Không tính vào kết quả bàn giao.
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

## 4.2. Phân tích nghiệp vụ và đặc tả yêu cầu

### 4.2.1. Quy trình hiện tại (AS-IS), quy trình mục tiêu (TO-BE) và lượng hóa vấn đề

Khảo sát thực tế nhóm nhà bán hàng SME cho thấy vấn đề cốt lõi không nằm ở việc thiếu dữ liệu giao dịch, mà ở ba trục đứt gãy độc lập khiến dữ liệu không dùng được để ra quyết định sớm: (1) Độ trễ cao (30–90 ngày mới tổng hợp báo cáo cuối tháng/quý); (2) Độ phân giải thô (phát hiện ở mức lô hàng thay vì từng mã SKU); và (3) Thiếu khả năng giải thích (không rõ tín hiệu liên quan, buộc chủ shop giảm giá đồng loạt theo cảm tính).

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **\[CẦN BỔ SUNG TRƯỚC KHI NỘP --- Số liệu khảo sát nhà bán hàng (Mục 2.2 cũ)\]\**
  Chèn bảng tổng hợp số liệu khảo sát thực tế nhà bán hàng SME tại đây sau khi hoàn tất đối soát phiếu khảo sát (tổng số seller tiếp cận, cỡ mẫu phản hồi hợp lệ, tỷ lệ công cụ quản lý đang dùng, tỷ lệ phải xả hàng, mức độ sẵn sàng cung cấp dữ liệu mẫu/audit miễn phí và ghi chú làm sạch dữ liệu).

  --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Quy trình hiện tại (AS-IS, Hình 4.1) gồm bảy bước tuyến tính một chiều, không có cổng quyết định hay vòng phản hồi, đồng thời chịu tác động làm lệch sổ sách từ bốn nhánh phụ: nhập hàng theo lô lớn (ghi khi hàng về, không thấy trước nguy cơ dư), đổi trả/hàng hoàn (thường không ghi sổ), kiểm kê định kỳ (chỉ điều chỉnh số mà không truy nguyên nhân) và bán sỉ xả hàng ngoài báo cáo chính.

![](media/image3.png){width="6.0in" height="3.30826990376203in"}

*Hình 4.1. Sơ đồ luồng công việc quy trình quản lý tồn kho hiện tại (AS-IS) và bốn nhánh phụ gây lệch sổ sách.*

Để minh họa tác động kinh tế của độ trễ phát hiện trong bối cảnh vận hành có dữ liệu tồn kho và giá vốn, xét một mã hàng thực tế từ tập dữ liệu sản phẩm Shopee Mẹ & Bé: mã GR-B06V1 (Máy xay đa năng Bear 600ml), giá niêm yết 740.000 đồng, giá vốn 385.000 đồng, tồn kho khả dụng 87 chiếc \[ST\] (vốn tồn = 33.495.000 đồng). Tại ngày kết xuất 15/12/2025, mã này đã ngừng hiển thị và không cập nhật trong 225 ngày (\~7,5 tháng). Áp dụng mô hình chi phí vốn 10%/năm và lưu kho 1,5%/tháng \[GD\], việc phát hiện sớm hơn 4 tháng (kẹt 2 tháng, xả nhanh thu hồi 85% giá vốn thay vì kẹt 6 tháng phải xả sỉ thu hồi 60% giá vốn) giúp giảm tổng thiệt hại ước tính từ 18.087.300 đồng xuống 6.587.350 đồng — tiết kiệm khoảng 11.499.950 đồng (\~34,3% vốn tồn của riêng mã này). Đáng chú ý, thống kê toàn bộ 1.335 sản phẩm cho thấy chỉ 88 sản phẩm (6,59%) có giá vốn gốc (khớp với 1.247 giá trị điền bổ sung ở Mục 3.2.3), khẳng định thiếu dữ liệu giá vốn là rào cản trực tiếp khiến nhà bán hàng khó lượng hóa thiệt hại.

Quy trình mục tiêu (Hình 4.2) được mô hình hóa theo chuẩn BPMN 2.0 với ba phân vùng hệ thống độc lập (hệ thống Odoo của khách với quyền chỉ đọc; nền tảng SupplyForge AI làm chủ dữ liệu phân tích; phân hệ quản trị nội bộ Odoo quản trị quan hệ khách hàng và thuê bao) cùng một phân vùng tác nhân là nhà bán hàng. Quy trình bổ sung bốn cổng quyết định (G1: đủ trường bắt buộc; G2: điểm rủi ro đạt ngưỡng; G3: có lý giải khả dụng; G4: người dùng chấp nhận hành động). Đường nét đứt đỏ từ phân hệ quản trị nội bộ Odoo sang SupplyForge AI phản ánh trung thực ranh giới tự động hóa: luồng dữ liệu phân tích đã tự động, còn luồng đẩy quyền lợi và hạn mức đã triển khai đầu đẩy sự kiện phía Odoo (giai đoạn 4) và chờ đầu nhận trên Redis phía AI \[ĐX\].

![](media/image14.png){width="6.0in" height="4.795497594050744in"}

*Hình 4.2. Sơ đồ BPMN 2.0 quy trình mục tiêu (TO-BE) gồm ba hệ thống và một tác nhân.*

**Bảng 4.3. Đối chiếu cải thiện theo ba trục từ quy trình AS-IS sang TO-BE**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Trục đánh giá**     **Hiện trạng (AS-IS)**      **Mục tiêu (TO-BE)**                                      **Cơ chế tạo cải thiện**
  --------------------- --------------------------- --------------------------------------------------------- -------------------------------------------------------------------------
  Độ trễ phát hiện      30–90 ngày (chờ cuối kỳ)   ≤ 1 ngày                                                  Đồng bộ tăng dần 15 phút/lần + tính toán rủi ro định kỳ.

  Độ phân giải          Mức lô hàng                 Mức từng mã SKU (4 mức) & tổng hợp cấp cửa hàng (3 mức)   Lưới ngày–SKU liên tục + phân loại 4 mức rủi ro SKU.

  Khả năng giải thích   Không có (cảm tính)         Đóng góp đặc trưng SHAP + gói bằng chứng có kiểm soát     TreeSHAP + đối chiếu quy tắc nghiệp vụ trước khi người dùng quyết định.
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

### 4.2.2. Yêu cầu chức năng, phi chức năng và các điều chỉnh từ thực tế cấu hình

Bộ đặc tả SF-EP-001 gồm tám yêu cầu chức năng cốt lõi (FR-EP-01 đến FR-EP-12, trừ các mã khuyết 02/03/10/11 thuộc phân hệ AI ngoài phạm vi Odoo; Bảng 4.4 tổng hợp 7 mã đang triển khai trực tiếp trên Odoo là FR-EP-04–FR-EP-09, FR-EP-12 và hạng mục Kiểm soát kép; mã FR-EP-01 hiện chưa có dòng chi tiết trong tài liệu gốc \[CẦN BỔ SUNG\]) và năm yêu cầu phi chức năng (NFR-01 đến NFR-05). Toàn bộ yêu cầu thuộc phạm vi Odoo đều đạt trạng thái hoàn thành ở tầng cấu hình và kiểm thử (Bảng 4.4).

**Bảng 4.4. Tổng hợp yêu cầu chức năng và phi chức năng cốt lõi phân hệ ERP (SF-EP-001)**

  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **Mã**            **Nội dung yêu cầu**                                              **Cơ chế đáp ứng trên hệ thống**                                                            **Trạng thái**
  ----------------- ----------------------------------------------------------------- ------------------------------------------------------------------------------------------- -----------------
  FR-EP-04          Mọi yêu cầu vào hàng đợi có người chịu trách nhiệm                Quy trình bán hàng 5 giai đoạn tiếng Việt, nhóm ERP Onboarding.                                       Đạt

  FR-EP-05          Không chuyển sang Đã duyệt khi thiếu thông tin bắt buộc           Quy tắc 15 (\[B\]) chặn ở tầng dữ liệu, liệt kê đúng trường thiếu.                          Đạt

  FR-EP-06          Duyệt phải sinh việc cho bộ phận vận hành                         Quy tắc 12 (ERP-Q3) tạo hoạt động cấp quyền.                                                Đạt

  FR-EP-07/08       Từ chối bắt buộc có lý do và thông báo khách                      Danh mục chuẩn 8 lý do từ chối và mẫu thư ERP-YC-03.                                    Đạt

  FR-EP-09/12       Ghi nhận người/thời điểm cấp quyền; thu hồi không xóa dữ liệu     Lưu người kiểm tra và thời điểm cấp quyền; cấm xóa lịch sử rủi ro; mẫu ERP-YC-05.       Đạt

  Kiểm soát kép     Người kiểm tra khác người duyệt; chỉ trưởng nhóm duyệt            Ba quy tắc độc lập 15 → 17 → 19; gỡ quyền duyệt khỏi tài khoản quản trị hệ thống.       Đạt

  NFR-01/02         Thời gian làm quen ≤ 15 phút; truy vết mọi thay đổi               Bảng cột 5 giai đoạn tiếng Việt; lưu lịch sử trao đổi và nhật ký giao dịch bất biến.    Đạt

  NFR-03/04/05      Kiểm soát mọi đường vào; tái lập được; cấu hình ít phụ thuộc mã   Chặn ở tầng dữ liệu; bản sao lưu cơ sở dữ liệu và bộ kịch bản kiểm chứng tự động v7.    Đạt
  -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

Quá trình triển khai thực tế đã phát hiện và điều chỉnh ba sai lệch so với bản đặc tả ban đầu: (1) đặc tả dự kiến tạo 7 giai đoạn gồm cả trạng thái thắng và thua riêng biệt, nhưng điều này trái với cơ chế mặc định của Odoo (dùng cờ đánh dấu thành công và chế độ lưu trữ hồ sơ), khiến báo cáo chuyển đổi trả về 0; (2) đặc tả dự kiến bổ sung trường lý do từ chối tự định nghĩa, trong khi Odoo đã có sẵn danh mục lý do từ chối chuẩn hỗ trợ thống kê theo nhóm; và (3) đặc tả dự kiến ẩn nút trên giao diện để kiểm soát quyền, nhưng thao tác ẩn nút không ngăn được việc kéo thả trên bảng tiến độ, gọi giao diện lập trình trực tiếp hay chỉnh sửa hàng loạt, nên giải pháp đã được chuyển sang chặn ở tầng dữ liệu.

### 4.2.3. Ma trận truy vết yêu cầu – thành phần – kiểm thử

**Bảng 4.5. Điều kiện đánh giá của 55 phép kiểm tự động**

| Mã | Tầng | Điều kiện đạt |
|---|:---:|---|
| D1 | A | Mỗi bản ghi rủi ro có mã sự kiện khác rỗng sau khi bỏ khoảng trắng ở hai đầu. |
| D2 | A | Không có mã sự kiện nào xuất hiện nhiều lần. |
| D3 | F | Lịch sử rủi ro có đúng 40 bản ghi. |
| D4 | F | Mã định danh lớn nhất của bản ghi rủi ro bằng 120. |
| D5 | F | Có đúng 3 bản ghi mang tiền tố sự kiện dành cho dữ liệu minh họa. |
| D6 | F | Có đúng 8 bản ghi mang tiền tố sự kiện dành cho dữ liệu kế thừa. |
| D7 | A | Với các cơ hội 11, 12 và 13, tỷ lệ và số SKU ở mức nghiêm trọng cùng nguy cơ rời bỏ phải khớp với bản ghi rủi ro mới nhất của từng đối tác. |
| D8 | A | Cả hai cơ hội 11 và 13 đều có thời điểm ghi nhận rủi ro gần nhất và ngày tương tác gần nhất. |
| D9 | A | Cơ hội 11 ở giai đoạn Kiểm tra và đã ghi nhận người kiểm tra. |
| D10 | A | Cơ hội 13 ở giai đoạn Chờ duyệt. |
| D11 | A | Cơ hội 12 đã được lưu trữ. |
| C1 | A | Nhóm bán hàng số 4 có đúng 5 giai đoạn. |
| C2 | A | Đúng một giai đoạn của nhóm số 4 được đánh dấu thành công. |
| C3 | A | Mỗi giai đoạn của nhóm số 4 đều có giá trị xác định cho trạng thái thành công và trạng thái thu gọn. |
| C4 | A | Có đúng 9 quy tắc tự động hóa và cả 9 đều hoạt động. |
| C5 | A | Đúng 4 quy tắc được kích hoạt khi thiết lập giai đoạn. |
| C6 | A | Không có điều kiện lọc nào so sánh bằng với một mã giai đoạn cố định dạng số. |
| C7 | A | Có đúng 6 mẫu thư dành cho cơ hội bán hàng. |
| C8 | A | Có đúng 6 mẫu thư cơ hội với tiêu đề tiếng Việt khác rỗng sau khi bỏ khoảng trắng ở hai đầu. |
| C9 | A | Có đúng 6 mẫu thư cơ hội với nội dung tiếng Việt dài hơn 400 ký tự. |
| C10 | A | Có đúng 4 sản phẩm mang mã bắt đầu bằng SF-. |
| C11 | A | Có đúng 4 sản phẩm SF dùng đơn vị tháng với hệ số quy đổi tương ứng 30 ngày sau khi làm tròn đến hai chữ số thập phân. |
| C11b | A | Không có đơn vị tháng nào được chọn làm đơn vị tham chiếu. |
| C12 | A | Bảng giá số 1 có đúng một dòng áp dụng mức giảm 10% cho sản phẩm SF-ADV. |
| C13 | A | Có đúng 3 mẫu hợp đồng, trong đó đúng một mẫu gia hạn hằng năm. |
| C14 | A | Có đúng một dòng hợp đồng thuộc mẫu theo năm đã tắt chức năng tự động tính giá. |
| C15 | A | Có đúng 8 lý do mất cơ hội. |
| S1 | A | Chế độ bỏ qua xác minh chữ ký phải được tắt. |
| S2 | A | Khóa bí mật dùng để xác thực HMAC đã được cấu hình và khác rỗng. |
| S3 | A | Có ít nhất một quy định phân quyền đối với lịch sử rủi ro và không quy định nào cho phép xóa. |
| S4 | A | Mô hình cơ hội có đúng 15 trường dữ liệu tùy chỉnh. |
| S5 | A | Không trường tùy chỉnh nào của cơ hội bị đặt ở chế độ chỉ đọc tại tầng mô hình. |
| D12 | A | Với cơ hội đang hoạt động của các đối tác 47, 48 và 49, ba chỉ số ở D7 và 20 ký tự đầu của mô tả khó khăn phải khớp bản ghi mới nhất. Thời điểm ghi nhận rủi ro phải có giá trị. |
| D13 | A | Mọi cơ hội đang hoạt động đã có thời điểm ghi nhận rủi ro đều có số SKU ở mức nghiêm trọng. |
| D14 | A | Khi số SKU ở mức nghiêm trọng bằng 0, tỷ lệ tương ứng phải có giá trị. Phép kiểm chỉ phát hiện giá trị bị thiếu. |
| A1 | A | Mỗi cơ hội có tối đa một cảnh báo dọn kho đang mở trong từng nhóm phân theo tiền tố tiêu đề. |
| A2 | A | Hạn xử lý từng cảnh báo dọn kho cách ngày tạo 3 hoặc 7 ngày. |
| A3 | A | Trong 7 ngày gần nhất, mỗi cơ hội có tối đa một cảnh báo dọn kho được tạo. |
| A4 | A | Mỗi cảnh báo dọn kho đều có người phụ trách. |
| A0 | A | Mã tham chiếu ngoài của tác vụ dọn kho xác định đúng một loại tác vụ đang hoạt động có tên bắt đầu bằng SupplyForge. |
| A5 | B | Đã phát sinh ít nhất một cảnh báo dọn kho. |
| A6 | A | Ghi chú của mỗi cảnh báo mức cao có ít nhất hai mục trong danh sách hành động. |
| T1 | A | Bảng nhật ký giao dịch tồn tại và có đủ 11 cột bắt buộc. |
| T2 | A | Có quy định phân quyền nhật ký. Mọi quy định đều cho phép đọc và tạo, đồng thời cấm sửa và xóa. |
| T3 | A | Mỗi giao dịch có mã yêu cầu khác rỗng, chiều truyền, điểm tiếp nhận, số thứ tự lần gửi, mã trạng thái, thời lượng và mã băm gồm 64 ký tự thập lục phân viết thường. |
| T4 | A | Giao dịch có mã trạng thái từ 400 trở lên phải có mã băm và mã lỗi. |
| T5 | A | Có chỉ mục chống trùng mã khách hàng trên dữ liệu đối tác và không có mã khác rỗng nào bị trùng. |
| T6 | B | Nhật ký ghi nhận ít nhất hai điểm tiếp nhận khác nhau theo chiều từ SupplyForge AI đến Odoo. |
| T7 | B | Nhật ký có ít nhất một giao dịch mang mã trạng thái từ 400 trở lên. |
| Q1 | A | Có 4 bản ghi hạn mức đang hoạt động khớp các cặp gói và số lượt BASIC (40), ADV (200), ENT (1.500), ADD50K (100). Tổng hạn mức là 1.840 lượt. |
| Q2 | A | Mã tham chiếu của ERP-YC-06 xác định đúng một mẫu thư cơ hội có tiêu đề tiếng Việt khác rỗng và nội dung tiếng Việt dài hơn 400 ký tự. |
| Q3 | A | Mỗi lần Odoo gửi dữ liệu sang SupplyForge AI phải có điểm tiếp nhận, thời lượng, số thứ tự lần gửi từ 1 trở lên và mã băm gồm 64 ký tự thập lục phân viết thường. |
| Q4 | A | Odoo chỉ gửi dữ liệu đến hai giao diện đã quy định để cấp quyền sử dụng hoặc cộng hạn mức. |
| Q5 | B | Nhật ký ghi nhận ít nhất hai điểm tiếp nhận khác nhau theo chiều từ Odoo đến SupplyForge AI. |
| Q6 | B | Có ít nhất một giao dịch từ Odoo đến SupplyForge AI được gửi lại, với số thứ tự lần gửi từ 2 trở lên. |

*Phạm vi kiểm tra.* Tầng A gồm 46 phép kiểm áp dụng cho cả hai cơ sở dữ liệu. Tầng B gồm 5 phép kiểm cần dữ liệu phát sinh trong môi trường kiểm thử. Tầng F gồm 4 phép kiểm đặc trưng cho cơ sở dữ liệu nộp bài SupplyForceAI. Bảng trình bày các điều kiện thực thi của bộ kiểm chứng phiên bản 7. Riêng C7 kiểm tra 6 mẫu thư dù chú thích cũ ghi 5.

*Lưu ý phân biệt ký hiệu.* C1 và C2 là phép kiểm tự động về các giai đoạn bán hàng, còn `[C1]` và `[C2]` là quy tắc kiểm soát nghiệp vụ. Q1–Q6 kiểm tra hạn mức, mẫu thư và việc gửi dữ liệu từ Odoo đến SupplyForge AI. ERP-Q1–ERP-Q5 là năm quy tắc nhắc việc theo thời gian.

\[CHÈN HÌNH 4.22 — Sơ đồ ma trận truy vết yêu cầu sang thành phần Odoo và kịch bản kiểm thử | Nội dung cần vẽ: Sơ đồ ma trận/luồng nối 4 cột (Nhóm yêu cầu → Thành phần Odoo 18 → Mã phép kiểm tự động v7 → Kịch bản UAT/L2) cho 5 nhóm: (1) Quy trình bán hàng & Lý do mất (FR-EP-04, 07) → 5 giai đoạn, 8 lý do → C1–C3, C15 → UAT-01, UAT-05; (2) Kiểm soát kép & Dữ liệu bắt buộc (FR-EP-05, 09) → Quy tắc 15/16/17/19, 15 trường tùy chỉnh chỉ đọc trên giao diện → C4–C6, S4–S5 → UAT-02–UAT-04, UAT-08–UAT-09; (3) Truyền thông & Nhắc việc (FR-EP-06, 08, 12) → ERP-YC-01–ERP-YC-06, ERP-Q1–ERP-Q5 → C7–C9 → UAT-05, UAT-07 (Mailpit); (4) Thuê bao & Hạn mức (giai đoạn 4) → 4 sản phẩm SF, 3 mẫu hợp đồng OCA, bảng định mức → C10–C14 (gồm C11b), Q1–Q6 → UAT-06, 18 ca L2 giai đoạn 4; (5) Tích hợp AI & Nhật ký bất biến (giai đoạn 1–3) → Lịch sử rủi ro, tác vụ dọn kho, nhật ký bất biến → D1–D14, S1–S3, A0–A6, T1–T7 → 48 ca L2 giai đoạn 1–3. | Chú thích: Hình 4.22. Ma trận truy vết yêu cầu nghiệp vụ sang thành phần Odoo 18 và kịch bản kiểm thử.\]

## 4.3.1.1. Sơ đồ bối cảnh, tác nhân và ranh giới ba hệ thống

Kiến trúc tích hợp phân định rạch ròi ba hệ thống theo trách nhiệm và vòng đời dữ liệu, không gộp chung bộ phận quản trị nội bộ với nền tảng phân tích:

- **Hệ thống nguồn (Odoo của khách):** Hệ thống quản lý bán hàng và kho của nhà bán hàng (Odoo, Sapo hoặc KiotViet), cung cấp dữ liệu SKU, tồn kho và đơn bán. Nền tảng phân tích chỉ được cấp quyền chỉ đọc theo cơ chế đồng bộ tăng dần 15 phút/lần, chỉ truy vấn các bản ghi mới cập nhật và phân trang theo thứ tự để giữ tải thấp.

- **Nền tảng phân tích (SupplyForge AI):** Xây dựng trên Django 4.2, DRF, MySQL 8, Celery/Redis, Angular và Nginx; đảm nhận lưu trữ dữ liệu phân tích, tính toán đặc trưng, dự báo rủi ro bốn mức ở cấp SKU và sinh gói bằng chứng giải thích SHAP.

- **Hệ thống quản trị nội bộ (phân hệ quản trị nội bộ Odoo):** Triển khai trên Odoo 18 Community và PostgreSQL (cơ sở dữ liệu SupplyForceAI); quản trị quan hệ khách hàng, quy trình duyệt cấp quyền, hợp đồng thuê bao định kỳ và nhật ký giao dịch. Mỗi khách hàng mang cặp định danh kép gồm mã không gian làm việc phía nền tảng phân tích và mã khách hàng phía Odoo; mọi yêu cầu lệch hai khóa đều bị từ chối bằng mã lỗi HTTP 409 (không khớp định danh) thay vì tự suy đoán.

Hệ thống duy trì hai luồng dữ liệu song song — nạp tệp bảng tính phục vụ nghiên cứu hoặc nhà bán hàng chưa có ERP, và đồng bộ trực tiếp từ ERP phục vụ vận hành — nối nhau qua mã SKU nhưng tách biệt nguồn bản ghi nhằm bảo toàn tính tái lập và khả năng truy vết. Phía Odoo đã hoàn thiện giao diện tiếp nhận và luồng đẩy sự kiện ra ngoài (kiểm chứng qua máy chủ giả lập), trong khi đầu nhận quyền lợi và bộ đếm giới hạn tần suất trên Redis phía nền tảng AI hiện ở trạng thái thiết kế \[ĐX\].

## 4.5.1. Đặc tả ánh xạ dữ liệu đa nguồn (SF-DM-001)

Để chuẩn hóa dữ liệu nguồn không đồng nhất từ nhà bán hàng SME, bộ tài liệu đặc tả ánh xạ SF-DM-001 (16 bảng, đối chiếu trực tiếp với mã nguồn bộ ánh xạ, bộ kiểm tra lược đồ và bảng mã lỗi phía AI) bàn giao bốn thành phần: tài liệu đặc tả ánh xạ, biểu mẫu nhập liệu Excel 5 trang, năm tệp dữ liệu mẫu đại diện năm kịch bản nguồn thực tế (K1–K5) và tệp lược đồ chuẩn định dạng JSON.

\[CHÈN HÌNH 4.23 — Sơ đồ ánh xạ dữ liệu đa nguồn về lược đồ chuẩn (SF-DM-001) | Nội dung cần vẽ: Cột trái gồm 5 kịch bản nguồn thực tế (K1 Shopee Product Performance — thiếu giá vốn/tồn kho; K2 Shopee Order Export — tổng hợp về ngày & xử lý đơn hoàn; K3 Google Sheet tự làm — cột tiếng Việt viết tắt, dấu phân cách 1.234, ngày DD/MM/YYYY; K4 Xuất từ kế toán/Odoo — ghép tồn kho & bút toán điều chỉnh; K5 Tệp định dạng lạ — tiêu đề nhiều dòng, ô gộp, ghi nhận hỗ trợ thủ công) trỏ mũi tên qua bước chuẩn hóa vào lược đồ chuẩn 12 trường bên phải (3 bắt buộc: mã SKU, ngày, số lượng; 9 tùy chọn: tên sản phẩm, giá bán, giá vốn, tồn kho, danh mục, thương hiệu, mã đơn, khuyến mãi, chiết khấu — thiếu trường bắt buộc sẽ từ chối toàn tệp, thiếu giá vốn hoặc tồn kho sẽ phát cảnh báo tường minh). | Chú thích: Hình 4.23. Sơ đồ ánh xạ năm kịch bản nguồn dữ liệu thực tế về lược đồ chuẩn 12 trường (SF-DM-001).\]

Khi đối chiếu chéo với mã nguồn phân hệ nhập liệu phía AI, nhóm ghi nhận ba điểm cần đồng bộ trước khi triển khai thực địa (G1–G3): (G1) danh sách từ khóa đồng nghĩa của cột số lượng bán đang lẫn các từ khóa về tồn kho, tiềm ẩn nguy cơ hiểu nhầm tồn kho thành doanh số; (G2) ba trường khuyến mãi, chiết khấu và tồn kho có trong bộ kiểm tra nhưng còn thiếu trong định nghĩa lược đồ chuẩn của bộ ánh xạ; và (G3) tồn tại song song hai nguồn định nghĩa lược đồ dễ gây sai lệch cấu trúc khi cập nhật. Bên cạnh đó, cách xử lý số lượng âm đối với đơn hoàn/hủy đang khác biệt giữa đặc tả SF-DM-001 (giữ dấu âm ở K2/K4) và hàm kiểm tra hiện hành ở Mục 4.4.1.4 (chỉ chấp nhận số nguyên dương), cần được thống nhất thành một hợp đồng dữ liệu chung giữa hai phân hệ.

## 4.5.2.2. Hợp đồng giao tiếp tích hợp AI ↔ Odoo

\[CHÈN HÌNH 4.24 — Sơ đồ hợp đồng giao tiếp API và Webhook hai chiều AI ↔ Odoo | Nội dung cần vẽ: Hai làn hệ thống (SupplyForge AI ↔ phân hệ quản trị nội bộ Odoo) với 4 luồng giao tiếp có đánh nhãn trạng thái: (1) AI → Odoo nhận bản ghi rủi ro định kỳ (ký xác thực HMAC-SHA256, mã sự kiện chống trùng trả 200 kèm đánh dấu trùng, cập nhật 5 chỉ số & tạo tác vụ dọn kho — đã kiểm chứng giai đoạn 1–3); (2) AI → Odoo đồng bộ đối tác 3 lớp khóa (mã khách hàng → email → số điện thoại, ràng buộc duy nhất một phần, tranh chấp trả 409 — đã kiểm chứng giai đoạn 3); (3) Odoo → AI đẩy gói thuê bao và hạn sử dụng sau xác nhận giao dịch, thử lại trễ tăng dần 2s/4s & ghi nhật ký (kiểm chứng máy chủ giả lập; đầu nhận AI \[ĐX\]); (4) Odoo → AI cộng +100 lượt chạy khi xác nhận đơn phụ phí sau giao dịch (kiểm chứng máy chủ giả lập; đầu nhận AI \[ĐX\]). | Chú thích: Hình 4.24. Hợp đồng giao tiếp API và Webhook hai chiều giữa SupplyForge AI và phân hệ quản trị nội bộ Odoo.\]

Hệ thống chuẩn hóa sáu nhóm mã phản hồi lỗi: 400 (thiếu mã định danh sự kiện, sai định dạng dữ liệu hoặc giá trị không hợp lệ), 401 (chữ ký xác thực không hợp lệ), 404 (không tìm thấy đối tác), 409 (không khớp định danh hoặc xung đột mã khách hàng), 422 (số liệu tổng hợp mâu thuẫn, ví dụ số SKU rủi ro rất cao vượt tổng số SKU) và 500 (thiếu cấu hình khóa bí mật). Khi nhận lại một sự kiện trùng mã, hệ thống trả mã HTTP 200 kèm cờ đánh dấu bản ghi trùng theo nguyên tắc xử lý lũy đẳng, giúp bên gửi không nhầm thao tác thử lại do rớt mạng thành lỗi nghiệp vụ.

## 4.6. Thiết kế giao diện người dùng

Lớp giao diện người dùng của SupplyForge AI được xây dựng theo mô hình ứng dụng web một trang, hướng tới người phụ trách vận hành và quản lý danh mục không chuyên sâu về học máy. Luồng tương tác được tổ chức mạch lạc từ nạp dữ liệu, kiểm tra cấu trúc và chất lượng, theo dõi tổng quan rủi ro danh mục, rà soát hàng đợi SKU ưu tiên cho đến xem giải thích chi tiết và cân nhắc phương án xử lý.

Trước khi đăng nhập vào không gian vận hành, trang chủ trình bày trực quan luồng xử lý cốt lõi gồm ba bước: nạp tệp CSV đơn hàng (mã SKU, ngày, số lượng), kiểm tra chất lượng dữ liệu (cột thiếu, bản ghi trùng, phạm vi thời gian) và lọc ra danh sách SKU cần đội ngũ xem xét. Giao diện mở đầu đồng thời cung cấp lối vào nhanh cho việc nhập tệp dữ liệu, xem hướng dẫn hỗ trợ, trải nghiệm bản minh họa và đăng nhập tài khoản.\
![](media/image9.png){width="6.099245406824147in" height="2.9210236220472443in"}

*Hình 4.3. Trang chủ giới thiệu luồng xử lý cốt lõi và lối vào hệ thống SupplyForge AI.*

Để minh họa trực quan các màn hình chức năng trong phạm vi mục này, các ảnh chụp giao diện dưới đây được ghi nhận trên môi trường triển khai cục bộ với bộ dữ liệu mẫu (Cửa hàng Minh họa, gồm 24 SKU). Các số liệu trên màn hình chỉ phục vụ kiểm thử và trình diễn luồng tương tác giao diện, tách biệt hoàn toàn với kết quả đánh giá thực nghiệm trên bộ dữ liệu ngành Mẹ & Bé ở Chương 5.

#### 4.6.1. Luồng nhập liệu và bảng điều khiển chất lượng dữ liệu 

Phân hệ nhập liệu được thiết kế dưới dạng trình hướng dẫn bốn bước tuần tự (*1. Tải tệp → 2. Kiểm tra → 3. Xác nhận cột → 4. Sẵn sàng phân tích*), tương ứng với quy trình tương tác đã mô tả ở Mục 4.4.1. Việc chia nhỏ theo từng bước kiểm tra bắt buộc giúp người dùng phát hiện sớm lỗi cấu trúc hoặc sai lệch tên cột trước khi dữ liệu vận hành hiện hành bị thay đổi.

Tại **Bước 1 (Tải tệp)**, giao diện cho phép lựa chọn rõ một trong hai chế độ nạp dữ liệu: *Bổ sung dữ liệu* (hợp nhất thêm dữ liệu mới vào bộ dữ liệu hiện có) hoặc *Thiết lập mới* (thay thế hoàn toàn bộ dữ liệu hiện hành). Vùng tải tệp hỗ trợ kéo thả hoặc chọn tệp CSV từ thiết bị, hiển thị tường minh các giới hạn kỹ thuật (khuyến nghị bảng mã UTF-8, dung lượng tối đa 500 MB và cơ chế quét theo luồng cho tệp lớn). Ngoài ra, hai nút *Tải tệp mẫu* và *Xem cấu trúc cột* hỗ trợ người dùng mới chuẩn bị tệp đúng định dạng ngay từ lần đầu.\
![](media/image4.png){width="6.101744313210848in" height="3.4444444444444446in"}**\**

*Hình 4.4. Giao diện Bước 1 trong quy trình nạp tệp dữ liệu bán hàng và tồn kho.*

Sau khi hệ thống kiểm tra định dạng và phân tích sơ bộ cấu trúc tệp ở Bước 2, người dùng chuyển sang **Bước 3 (Xác nhận ý nghĩa của từng cột)**. Tại đây, giao diện hiển thị danh sách các trường chuẩn của hệ thống, phân tách rõ nhóm trường bắt buộc (gắn nhãn \* Bắt buộc gồm *Mã SKU*, *Ngày giao dịch*, *Số lượng*) và các trường bổ sung (*Tên sản phẩm*, *Giá bán*\...). Mỗi trường đi kèm thẻ trạng thái *Khớp tự động*, giá trị trích mẫu thực tế từ tệp tải lên và danh sách thả xuống cho phép người dùng đối chiếu hoặc chỉnh lại cột nguồn tương ứng. Thiết kế kết hợp giữa gợi ý tự động và xác nhận thủ công giúp hạn chế rủi ro gán nhầm ý nghĩa nghiệp vụ của cột dữ liệu.\
![](media/image22.png){width="6.101744313210848in" height="2.888888888888889in"}**\**

*Hình 4.5. Màn hình Bước 3 xác nhận ánh xạ các cột dữ liệu nguồn vào lược đồ chuẩn.*

Đối với thao tác nhạy cảm có nguy cơ làm mất dữ liệu đang phân tích, khi người dùng chọn nút *Thay bộ dữ liệu* ở thanh điều hướng bên trái, giao diện bắt buộc bật hộp thoại cảnh báo xác nhận hai bước (*Xác nhận xóa toàn bộ dữ liệu?*). Hộp thoại nêu rõ phạm vi ảnh hưởng (xóa toàn bộ dữ liệu sản phẩm, đơn hàng và kết quả phân tích trên bảng điều hành) với hai lựa chọn tách biệt là *Hủy bỏ* và *Xóa Toàn Bộ & Nhập Mới*, qua đó giảm thiểu sai sót do thao tác nhầm.\
![](media/image1.png){width="6.101744313210848in" height="2.9305555555555554in"}

*Hình 4.6. Hộp thoại cảnh báo xác nhận hai bước khi thực hiện thay thế bộ dữ liệu.*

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

Khi người dùng chọn một mặt hàng cụ thể trong hàng đợi rủi ro, hệ thống mở hộp thoại **Phân tích rủi ro chi tiết** nhằm cung cấp đầy đủ căn cứ giải thích ở cấp từng SKU. Với SKU-1001 (Tai nghe không dây AirFlow), Hình 4.9 minh họa cách giao diện tách biệt rõ bốn khối thông tin để người dùng dễ dàng đối chiếu giữa đầu ra mô hình và dữ liệu thực tế:

- **Tín hiệu đánh giá của mô hình:** Hiển thị tín hiệu đóng góp nổi bật vào mức rủi ro được dự đoán gồm *1. Tỷ lệ ngày không có đơn cao* (nhãn *Tín hiệu hỗ trợ*, tỷ lệ ngày không có đơn trong 90 ngày đạt 99,0%), đi kèm liên kết *Xem cách tính toán* nhằm bảo đảm tính minh bạch.

- **Số liệu bán hàng thực tế:** Trình bày bốn chỉ số quan sát gốc để người dùng tự kiểm chứng trực tiếp gồm đã bán 30 ngày qua (0 sản phẩm), đã bán 90 ngày qua (0 sản phẩm), tỷ lệ ngày không đơn (99,0%) và số ngày liên tục chưa phát sinh đơn của SKU-1001 (218 ngày).

- **Dự báo nhu cầu tương lai:** Hiển thị ước lượng nhu cầu ngắn hạn theo ba mốc gồm 7 ngày tới (1 đơn vị), 14 ngày tới (– đơn vị, biểu thị rõ trạng thái khuyết thay vì tự điền số giả định) và 30 ngày tới (2 đơn vị).

- **Đề xuất phương án xử lý:** Đưa ra định hướng rà soát ban đầu cho nhóm nguy cơ vốn cao (*Ưu tiên đánh giá phương án giảm tồn kho và kịch bản thu hồi vốn*) và cung cấp hai nút điều hướng sang màn hình *Xem định giá vốn đọng* và *Xem đề xuất xử lý*.

![](media/image21.png){width="6.101744313210848in" height="2.8472222222222223in"}

*Hình 4.9. Hộp thoại Phân tích rủi ro chi tiết ở cấp độ từng mã SKU.*

Khi người dùng tiếp tục điều hướng sang màn hình **Phương án xử lý (Khuyến nghị xử lý hàng tồn và thu hồi vốn)**, giao diện tổng hợp toàn bộ các SKU cần xem xét cùng bức tranh dòng vốn ước tính theo phương án (gồm bốn thẻ chỉ số: 9 mã cần xử lý, 212,4 triệu VNĐ vốn đang đọng, 148,4 triệu VNĐ vốn dự kiến thu hồi và 9 mã ưu tiên cao). Khối **Dòng vốn theo phương án xử lý** trực quan hóa bằng thanh tiến độ và biểu đồ thác nước thể hiện cầu nối từ vốn cần xử lý sang phần dự kiến thu hồi (69,9% giá vốn) và phần chưa thu hồi dự kiến (64,0 triệu VNĐ). Bên dưới là bảng **Đề xuất xử lý tồn kho** tích hợp tìm kiếm, lọc theo mức rủi ro/ưu tiên/phương án, xuất CSV/Excel và nút *Tạo kế hoạch xử lý*.\
![](media/image10.png){width="6.101744313210848in" height="2.9305555555555554in"}\
Nhìn chung, thiết kế giao diện ở Mục 4.6 bảo đảm nhất quán nguyên tắc lấy người dùng làm chủ thể quyết định đã xác lập ở Mục 4.1.1: mọi tín hiệu mô hình, số liệu bán hàng gốc và phương án gợi ý đều được trình bày tách bạch để người quản lý tự đối chiếu với bối cảnh vận hành thực tế; giao diện không tự động áp dụng mức giảm giá hay thực thi lệnh thanh lý tồn kho.

*Hình 4.10. Màn hình Khuyến nghị xử lý hàng tồn và thu hồi vốn dòng tiền.*

## 4.8. Thiết kế, cấu hình và tích hợp phân hệ quản trị Odoo ERP

### 4.8.1. Môi trường triển khai và kiến trúc phân hệ

Phân hệ quản trị nội bộ được triển khai trên nền tảng Odoo 18 Community kết hợp PostgreSQL 15 (cơ sở dữ liệu SupplyForceAI) cùng một môi trường kiểm thử tách biệt có máy chủ thư giả lập Mailpit để kiểm chứng gửi thư điện tử thực tế. Hệ thống cài đặt bốn phân hệ mã nguồn mở của cộng đồng OCA về quản lý hợp đồng định kỳ và thanh toán, thay thế hoàn toàn phân hệ thuê bao trả phí của Odoo Enterprise. Toàn bộ phần mở rộng tích hợp được đóng gói trong một phân hệ tùy chỉnh duy nhất (Hình 4.11). Quy ước ngôn ngữ phân vai rõ ràng: nhãn giao diện, năm quy tắc nhắc việc (ERP-Q1–ERP-Q5) và mẫu thư sử dụng tiếng Việt có dấu; mã quy tắc kiểm soát kỹ thuật (\[B\], \[C1\], \[C2\], \[B3\]) dùng ký tự không dấu để thuận tiện đối chiếu trong quá trình kiểm thử.

![](media/image15.png){width="5.8in" height="1.4590944881889765in"}

*Hình 4.11. Danh sách phân hệ tự phát triển sf_risk_snapshot và các module thuê bao OCA đã cài đặt trên Odoo 18 Community.*

### 4.8.2. Mô hình dữ liệu rủi ro và mở rộng đối tượng cơ hội

Phân hệ lưu trữ lịch sử bản ghi rủi ro nhận từ SupplyForge AI gồm 8 trường thông tin: khách hàng, ngày ghi nhận, tổng số SKU, số SKU rủi ro rất cao, tỷ lệ phần trăm tương ứng, mức rủi ro rời bỏ (ba mức Thấp, Trung bình và Cao theo ngưỡng 20% và 40%; trường hợp cửa hàng chưa có SKU được chủ đích xếp mức Thấp để tránh báo động giả), điểm nghẽn chính và mã sự kiện duy nhất chống trùng. Cơ chế phân quyền cho phép nhân sự nội bộ đọc, thêm và cập nhật bản ghi nhưng nghiêm cấm xóa nhằm giữ nguyên vẹn lịch sử đối chiếu.

Trên đối tượng cơ hội của phân hệ quản trị quan hệ khách hàng, hệ thống mở rộng 15 trường thông tin chia thành hai trang hiển thị được khai báo trong mã nguồn để bảo đảm khả năng tái lập: 7 trường nhóm *Thông tin ERP* (đường dẫn hệ thống Odoo của khách, tên công ty, số SKU dự kiến, trạng thái có giá vốn, thời điểm cấp quyền, người kiểm tra và trường lý do từ chối cũ đã ẩn để nhường chỗ cho danh mục chuẩn) cùng 8 trường nhóm *Chỉ số phân tích* (mức rủi ro rời bỏ, điểm nghẽn lớn nhất, tỷ lệ SKU rủi ro rất cao, số SKU rủi ro rất cao, thời điểm đồng bộ bản ghi gần nhất, ngày tương tác gần nhất của nhân viên, doanh số tháng và ghi chú tệp bảng tính bất thường). Sáu trường do hệ thống tự cập nhật được đặt chế độ chỉ đọc ở tầng giao diện thay vì tầng dữ liệu, nhằm tránh làm gián đoạn quy tắc tự động ghi nhận người kiểm tra. Việc duy trì song song hai mốc thời gian — tín hiệu từ máy (lần đồng bộ gần nhất) và tín hiệu từ người (lần tương tác gần nhất) — cho phép phát hiện sớm trạng thái "dữ liệu mới nhưng quan hệ nguội", minh họa trực tiếp trên cơ hội Hana (Hình 4.12) với khoảng lệch 8 ngày (02/12 so với 24/11).

![](media/image7.png){width="5.8in" height="4.383206474190726in"}

*Hình 4.12. Trang Chỉ số phân tích trên cơ hội Hana (id 11) hiển thị sáu trường chỉ đọc ở tầng giao diện và hai mốc thời gian máy--người.*

### 4.8.3. Quy trình 5 giai đoạn và cơ chế kiểm soát kép ở tầng dữ liệu

Quy trình cấp quyền ERP được tổ chức thành bảng tiến độ gồm 5 giai đoạn tiếng Việt thuộc nhóm tiếp nhận khách hàng ERP: *Mới → Kiểm tra → Chờ duyệt → Đã duyệt → Đang hoạt động* (Hình 4.13). Duy nhất giai đoạn *Đang hoạt động* được đánh dấu là thành công (giai đoạn *Đã duyệt* chưa đánh dấu vì khách hàng chưa hoàn tất kết nối kỹ thuật). Các yêu cầu bị từ chối sẽ được chuyển sang trạng thái lưu trữ kèm một trong 8 lý do từ chối chuẩn hóa.

![](media/image6.png){width="5.8in" height="1.3857064741907261in"}

*Hình 4.13. Bảng Kanban Pipeline 5 giai đoạn tiếng Việt của nhóm ERP Onboarding.*

Thay vì ẩn nút trên giao diện — phương án đã thử nghiệm bốn lần nhưng không ngăn được việc kéo thả trực tiếp trên bảng tiến độ hay gọi giao diện lập trình — hệ thống đặt cơ chế kiểm soát ngay ở tầng dữ liệu thông qua 9 quy tắc tự động hóa (Hình 4.14): 5 quy tắc nhắc việc theo thời gian (ERP-Q1–ERP-Q5) và 4 quy tắc kiểm soát kích hoạt khi chuyển giai đoạn (Hình 4.25). Thứ tự thực thi tăng dần (15 → 17 → 19) bảo đảm người dùng nhập thiếu dữ liệu luôn nhận thông báo đúng trường còn thiếu trước khi hệ thống kiểm tra quyền phê duyệt. Trong đợt gia cố hoàn thiện, Quy tắc 17 được bổ sung điều kiện chặn thao tác nhảy cóc khi chưa ghi nhận người kiểm tra (Hình 4.15a), Quy tắc 16 giữ nguyên ngữ cảnh tài khoản đang thao tác mà không nâng quyền hệ thống, và tài khoản quản trị viên được gỡ khỏi nhóm trưởng nhóm kinh doanh để loại bỏ hoàn toàn khả năng vượt quyền duyệt (Hình 4.15b). Mã nguồn chi tiết của bốn quy tắc kiểm soát được trình bày tại Phụ lục I.

\[CHÈN HÌNH 4.25 — Sơ đồ chín quy tắc tự động hóa và thứ tự kiểm soát kép trên cơ hội | Nội dung cần vẽ: Hai nhánh tách rõ: (A) Nhánh 5 quy tắc nhắc việc theo thời gian ERP-Q1–ERP-Q5: ERP-Q1 (24h), ERP-Q2 (Kiểm tra 3 ngày), ERP-Q3 (Duyệt xong chưa cấp 1 ngày), ERP-Q4 (Chưa kết nối 7 ngày) tạo hoạt động nhắc việc; ERP-Q5 (Nhắc gia hạn 14 ngày) gửi tự động mẫu thư ERP-YC-04; (B) Nhánh 4 quy tắc kiểm soát chuyển giai đoạn: Quy tắc 16 \[C1\] khi vào Kiểm tra ghi người kiểm tra (không nâng quyền); khi chuyển sang Đã duyệt chạy tuần tự 15 \[B\] (kiểm tra 3 trường bắt buộc) → 17 \[C2\] (chặn nhảy cóc & tự duyệt) → 19 \[B3\] (chỉ trưởng nhóm bán hàng được duyệt, chặn cả nhân viên kinh doanh và quản trị viên). | Chú thích: Hình 4.25. Sơ đồ hoạt động của chín quy tắc tự động hóa trên đối tượng cơ hội (CRM).\]

![](media/image8.png){width="5.8in" height="5.325288713910761in"}

*Hình 4.14. Màn hình cấu hình chín quy tắc tự động hóa (base.automation) trên đối tượng crm.lead.*

![](media/image5.png){width="5.4in" height="3.273248031496063in"}

*Hình 4.15a. Minh chứng Quy tắc 17 (\[C2\]) chặn thao tác kéo nhảy cóc từ Mới sang Đã duyệt khi chưa qua giai đoạn Kiểm tra.*

![](media/image20.png){width="5.4in" height="4.293907480314961in"}

*Hình 4.15b. Minh chứng Quy tắc 19 (\[B3\]) chặn tài khoản Administrator (id 2) không thuộc nhóm trưởng nhóm bán hàng.*

### 4.8.4. Tự động hóa tác vụ dọn kho, truyền thông khách hàng và thuê bao SaaS

1\) **Tác vụ dọn kho tự động (giai đoạn 2):** Để khép kín vòng từ cảnh báo sang hành động mà không phát sinh mô hình dữ liệu mới, hệ thống tận dụng cơ chế quản lý công việc sẵn có của Odoo với loại tác vụ riêng *"SupplyForge – Dọn kho"*. Ngay sau khi giao diện tiếp nhận bản ghi rủi ro cập nhật đủ 5 chỉ số lên hồ sơ cơ hội (kiểm thử chống trùng lặp tại Hình 4.19), hệ thống tự động sinh tác vụ có hạn +3 ngày cho mức Cao (≥ 40%) và +7 ngày cho mức Trung bình (20–40%), còn mức Thấp không sinh tác vụ để tránh gây nhiễu cảnh báo. Cơ chế tạo tác vụ được bọc an toàn nhằm không làm hỏng giao dịch chính nếu xảy ra lỗi phụ, đồng thời áp dụng ba lớp chống nhiễu: không tạo trùng khi đang còn tác vụ mở, chỉ tạo khi mức rủi ro tăng hoặc đổi bậc, và giãn cách tối thiểu 7 ngày giữa hai lần cảnh báo. Ghi chú tác vụ mức Cao (Hình 4.16) đính kèm hai nhánh gợi ý — *Xả hàng* (khi tín hiệu cho thấy rào cản giá hoặc còn sức mua) và *Ngừng nhập* (khi tỷ lệ ngày không bán kéo dài hoặc xu hướng giảm sâu) — đóng vai trò tham khảo để người phụ trách đối chiếu với tồn kho và giá vốn thực tế trước khi quyết định, phù hợp nguyên tắc không suy luận nhân quả từ SHAP ở Mục 2.4.4 và 3.7.2.

![](media/image13.png){width="5.6in" height="5.089270559930009in"}

*Hình 4.16. Tác vụ dọn kho tự động loại \'SupplyForge -- Dọn kho\' (mức Cao, hạn +3 ngày, gợi ý hai nhánh) trên cơ hội Hana.*

2\) **Thư viện sáu mẫu thư điện tử (ERP-YC-01–ERP-YC-06):** Bao gồm xác nhận yêu cầu (01), hướng dẫn cấp quyền (02), từ chối kèm lý do động (03), nhắc gia hạn kèm 14 ngày ân hạn (04, gửi tự động qua Quy tắc 14), tạm ngưng cam kết giữ nguyên dữ liệu (05) và nhắc hạn mức 80–99% (06, bổ sung ở giai đoạn 4). Mẫu trọng tâm ERP-YC-02 (Hình 4.17) hướng dẫn khách hàng tạo tài khoản dịch vụ chỉ đọc trên đúng sáu nhóm dữ liệu tối thiểu (thông tin công ty, kho hàng, danh mục sản phẩm, tồn kho thực tế, cùng cặp bảng tiêu đề và chi tiết dòng đơn hàng bán hoặc tại quầy), vừa đủ dựng chuỗi nhu cầu cấp SKU vừa giảm lo ngại bảo mật. Cả 6/6 mẫu đã được kiểm chứng hiển thị tiếng Việt sạch trên Mailpit với độ trễ 28–335 ms.

![](media/image16.png){width="5.6in" height="3.536534339457568in"}

*Hình 4.17. Kết quả kết xuất thực tế mẫu thư ERP-YC-02 trên Mailpit (HTML Check 100%, chuẩn thẻ danh sách \<ol\>, đủ cặp bảng .order.line).*

3\) **Danh mục sản phẩm, bảng giá và hợp đồng thuê bao OCA:** Hệ thống cấu hình 4 sản phẩm tính theo đơn vị Tháng, gồm ba gói thuê bao (SF-BASIC 499.000 đ, SF-ADV 1.290.000 đ, SF-ENT 3.900.000 đ/tháng) và một khoản phụ phí vượt định mức (SF-ADD-50K 199.000 đ, hiển thị thành dòng thứ hai trên cùng hóa đơn — Hình 4.18). Hai bảng giá VND được thiết lập: *"Không khuyến mãi"* (0%) và *"Khách hàng mới"* (giảm 10% trong giai đoạn 01/12/2026–31/01/2027, chỉ áp dụng cho SF-ADV vì SF-BASIC có tỷ lệ lợi ích/chi phí thấp hơn 1 còn SF-ENT dùng giá đàm phán tắt tính giá tự động). Ba mẫu hợp đồng định kỳ (Cơ Bản theo tháng, Nâng Cao theo tháng, Doanh Nghiệp theo năm không tự áp giá) đều hạch toán vào sổ nhật ký kế toán riêng *"Dịch vụ định kỳ"* và tự động sinh hóa đơn hằng ngày thông qua tác vụ định kỳ.

![](media/image18.png){width="5.6in" height="4.941532152230971in"}

*Hình 4.18. Hợp đồng khách hàng minh họa hai dòng (thuê bao SF-ADV áp bảng giá Khách hàng mới giảm 10% còn 1.161.000 đ và phụ phí SF-ADD-50K 199.000 đ).*

### 4.8.5. Tích hợp hai chiều, nhật ký bất biến và quản trị hạn mức (giai đoạn 3–4)

Ở giai đoạn mở rộng tích hợp, phân hệ Odoo hoàn thiện ba thành phần chịu tải và kiểm toán trọng yếu:

- **Đồng bộ đối tác ba lớp chống trùng:** Giao diện đồng bộ đối tác đối chiếu tuần tự theo ba lớp khóa — mã khách hàng, địa chỉ thư điện tử chuẩn hóa và số điện thoại chuẩn hóa — để tự động bổ sung khóa còn thiếu hoặc khôi phục hồ sơ đã lưu trữ thay vì tạo trùng; đồng thời phân định rõ quyền làm chủ dữ liệu (Odoo quản lý thông tin liên hệ, nền tảng AI quản lý chỉ số phân tích).

- **Nhật ký giao dịch bất biến:** Bảng nhật ký giao dịch gồm 11 trường thông tin (mã yêu cầu duy nhất, mã sự kiện, số lần thử, chiều giao tiếp, đích gọi, mã băm nội dung, mã trạng thái HTTP, mã lỗi, thời gian xử lý, đối tác liên quan và thời điểm ghi) được bảo vệ tính bất biến hai lớp ở cả tầng phân quyền (cấm sửa và xóa) lẫn tầng logic xử lý (mọi thao tác chỉnh sửa hoặc xóa đều bị từ chối kể cả từ tài khoản quản trị). Để nhật ký của các lỗi HTTP 500 không bị cuốn trôi khi giao dịch chính hoàn tác, hệ thống tách hai đường ghi: ghi chung trong giao dịch cho phản hồi 200/4xx và ghi trên kết nối độc lập chốt ngay cho lỗi 500.

- **Quản trị định mức và đẩy sự kiện ra ngoài (giai đoạn 4):** Bảng định mức quản lý số lượt chạy AI theo từng gói (SF-BASIC: 40 lượt, SF-ADV: 200 lượt, SF-ENT: 1.500 lượt/tháng, phụ phí SF-ADD-50K: cộng 100 lượt/khối). Khi hợp đồng thay đổi trạng thái hoặc đơn hàng phụ phí được xác nhận, hệ thống đẩy sự kiện có chữ ký xác thực HMAC-SHA256 sang nền tảng AI ngay sau khi giao dịch cơ sở dữ liệu đã được chốt lưu thành công, kèm cơ chế thử lại với độ trễ tăng dần 2 giây và 4 giây (Hình 4.20) để không bao giờ phát thông báo của giao dịch bị hủy. Do bước đẩy sự kiện hiện chạy đồng bộ trên tiến trình xử lý HTTP, nếu máy chủ đích treo có thể giữ tiến trình tối đa khoảng 21 giây (3 lần chờ 5 giây cộng 2 giây và 4 giây); khi triển khai ở tải cao cần tách sang hàng đợi bất đồng bộ. Phần bộ đếm Redis và lớp chặn giới hạn tần suất HTTP 429 phía nền tảng AI (kèm cơ chế cho phép qua tạm tối đa 60 phút nếu mất kết nối Redis) hiện ở trạng thái thiết kế \[ĐX\].

![](media/image2.png){width="5.6in" height="2.5361701662292213in"}

*Hình 4.19. Kiểm thử hành vi chống trùng lặp idempotent của POST /sf/api/risk-snapshot khi gửi lại cùng X-Event-Id (trả 200, duplicate: true).*

![](media/image12.png){width="5.8in" height="1.7973622047244096in"}

*Hình 4.20. Nhật ký đẩy webhook outbound chiều odoo_to_ai trên bảng sf_transaction_log ghi nhận mã 200, 401, 500, timeout 5 giây và attempt_no 1--3.*

## 4.9. Đối chiếu mức độ hiện thực hóa và ranh giới mở rộng

\[CHÈN HÌNH 4.26 — Sơ đồ đối chiếu mức độ hiện thực hóa và ranh giới mở rộng \[ĐX\] phía ERP | Nội dung cần vẽ: Sơ đồ phân tầng 3 mức trạng thái kèm bằng chứng kiểm chứng: (1) Đã triển khai & đóng băng — khảo sát AS-IS/TO-BE, SF-EP-001 & SF-DM-001 (Hình 4.1–4.2, bộ 4 tệp SF-DM-001; riêng bảng khảo sát Mục 4.2.1 chờ bổ sung); cấu hình lõi Odoo 18 (50/50 phép kiểm áp dụng đạt yêu cầu ở phiên bản 7; 11/11 ca kiểm soát kép; 6/6 Mailpit); (2) Đã triển khai phía Odoo (kiểm chứng trên môi trường kiểm thử với máy chủ giả lập) — giai đoạn 1–3 gồm đồng bộ 5 trường, tác vụ dọn kho, nhật ký bất biến, đối tác 3 lớp (48 ca L2 + 12 phép phá thử) và giai đoạn 4 gồm định mức lượt chạy & cơ chế gửi sự kiện từ Odoo đến SupplyForge AI (18 ca L2 + 5 phép phá thử; Q1–Q4 tầng A chạy trên cả hai CSDL, Q5–Q6 tầng B chạy trên môi trường kiểm thử); (3) Thiết kế đề xuất \[ĐX\] — bộ đếm Redis và lớp trung gian chặn 429 phía AI và đánh giá hiệu quả chiến dịch xả hàng 90 ngày thực địa (khung 4 chỉ số và công thức quy đổi tại Mục 5.5.3). | Chú thích: Hình 4.26. Phân định chức năng đã hiện thực hóa và phạm vi thiết kế đề xuất \[ĐX\] phía ERP.\]

# PHẦN 3. CÁC MỤC BỔ SUNG CHO CHƯƠNG 5 --- KIỂM THỬ ODOO, ĐÁNH GIÁ KINH TẾ VÀ THẢO LUẬN

## 5.4. Kiểm thử chấp nhận (UAT) và khả năng tái lập phân hệ Odoo ERP

### 5.4.1. Bộ dữ liệu minh họa và kết quả kiểm thử hai tầng

Phân hệ Odoo được kiểm thử trên bộ dữ liệu đóng băng gồm 40 bản ghi rủi ro (trong đó có 8 bản ghi lịch sử được gán mã riêng để bảo toàn ràng buộc duy nhất không rỗng) và 3 khách hàng minh họa chạm đúng ba nhánh ngưỡng phân loại cấp cửa hàng: Shop Mẹ và Bé Hana (68/150 SKU = 45,33% → Cao), Tạp hóa Minh Anh (12/150 SKU = 8,00% → Thấp) và Shop Thời trang Zizi (20/80 SKU = 25,00% → Trung bình, ở trạng thái lưu trữ nhưng vẫn bảo toàn chỉ số phân tích).

Quá trình kiểm chứng tổ chức theo hai tầng bổ trợ nhau: (1) Tầng tự động gồm 55 phép kiểm phân ba tầng A/B/F (Dữ liệu D1–D14, Cấu hình C1–C15 gồm C11b, Bảo mật S1–S5, Tác vụ dọn kho A0–A6, Nhật ký & Đối tác T1–T7, Định mức & đẩy sự kiện Q1–Q6; xem điều kiện của từng phép kiểm tại Bảng 4.5). Công cụ kiểm chứng được thiết kế ba nhánh kết luận (Đạt, Không đạt và Chưa kết luận được khi số phép chạy thiếu ngưỡng) để triệt tiêu lỗi báo đạt giả trên tập rỗng. Kết quả đạt 50/50 phép kiểm áp dụng trên cơ sở dữ liệu nộp bài SupplyForceAI (trên tổng 55 phép: 0 lỗi, 5 bỏ qua ở tầng B, Hình 5.1) và 51/51 phép kiểm áp dụng trên cơ sở dữ liệu kiểm thử tách biệt (trên tổng 55 phép: 0 lỗi, 4 bỏ qua ở tầng F). (2) Tầng hành vi thủ công và tích hợp gồm 66 kịch bản kiểm thử hành vi giai đoạn 1–4, 20/20 ca kiểm thử UAT-06 (Hình 5.2), 6/6 mẫu thư kiểm chứng qua máy chủ Mailpit (độ trễ 28–335 ms), 11/11 ca kiểm soát kép chứng minh chặn thật trên cơ sở dữ liệu nộp bài qua điểm lưu tạm và hoàn tác (chặn thiếu trường, nhảy cóc, tự duyệt, nhân viên kinh doanh và quản trị viên) cùng 16 kịch bản chấp nhận người dùng (UAT-01–UAT-16; kết quả sáu tiêu chí nghiệm thu tại Bảng 5.1 và chi tiết kịch bản tại Phụ lục II).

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

  4             Thông báo trong ứng dụng ≤ 30 phút & gửi email   ≥ 95%         0,0 phút trong ứng dụng (n=2); 6/6 thư Mailpit trong 28–335 ms (\< 1s)     Đạt

  5             Cấp quyền có người kiểm tra & thời điểm hợp lệ   100%          1/1 (kịch bản UAT-06: người duyệt khác người kiểm tra, đánh dấu thành công)   Đạt

  6             Thời gian đến lần đồng bộ đầu tiên               ≤ 4 ngày      Trung vị 1,23 ngày (n=3)                                                      Đạt
  ------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**Giới hạn phương pháp luận của UAT:** Do hệ thống chưa vận hành trên khách hàng thật, kiểm thử chấp nhận được thực hiện theo phương thức đóng vai đúng phân quyền (nhân viên kinh doanh, trưởng nhóm kinh doanh và quản trị viên) trên cỡ mẫu đóng băng nhỏ (n = 1 đến n = 3). Vì vậy, kết quả 6/6 tiêu chí và nhận định thời gian làm quen ≤ 15 phút (NFR-01) mang ý nghĩa xác minh chuẩn chức năng ở mức nguyên mẫu, không thay thế kiểm định mức dịch vụ thống kê hay khảo sát người dùng ngoài nhóm trên thực địa.

### 5.4.2. Khả năng tái lập cấu hình và thử nghiệm khai báo hóa

Cấu trúc triển khai phân tách rõ hai lớp: toàn bộ mô hình dữ liệu (lịch sử bản ghi rủi ro, nhật ký giao dịch bất biến và bảng định mức gói), 15 trường mở rộng, giao diện hai trang, logic tác vụ dọn kho và cơ chế đẩy sự kiện ra ngoài được tái lập 100% từ mã nguồn phân hệ tùy chỉnh; trong khi cấu hình nghiệp vụ thiết lập qua giao diện (5 giai đoạn, 8 lý do từ chối, 4 sản phẩm, 2 bảng giá, 3 mẫu hợp đồng, 9 quy tắc tự động hóa và 6 mẫu thư) nằm trong cơ sở dữ liệu. Do đó, bản sao lưu chốt (kích thước 11.180.296 byte, có mã kiểm tra toàn vẹn SHA-256) là thành phần bắt buộc của sản phẩm bàn giao và đã được kiểm chứng khôi phục thực tế sang cơ sở dữ liệu tạm, đạt lại trọn vẹn 50/50 phép kiểm áp dụng.

Nhóm cũng đã thử nghiệm xuất toàn bộ 53 bản ghi cấu hình trên 13 bảng dữ liệu sang tệp khai báo XML để dựng lại hoàn toàn từ mã nguồn. Tuy nhiên, dù bộ kiểm chứng theo định danh báo đạt 56/56, kiểm tra dữ liệu thật phát hiện ba lỗi ngữ nghĩa nghiêm trọng: bốn giai đoạn ghi đè định danh gốc bị bỏ qua do cờ khóa cập nhật (giữ nguyên tên tiếng Anh); hệ số quy đổi đơn vị tính Tháng bị xuất thành 1,0 (hiểu sai 1 tháng bằng 1 ngày); và các mẫu thư thiếu tiêu đề. Vì rủi ro ghi đè ngược khi nâng cấp, tệp khai báo XML được rút khỏi bản bàn giao và chuyển thành hướng phát triển kèm yêu cầu kiểm chứng theo giá trị thực.

## 5.5. Đánh giá chi phí – lợi ích và khả năng áp dụng thực tiễn

### 5.5.1. Phân tầng độ tin cậy số liệu và cơ cấu chi phí vận hành

Mục này trình bày mô hình phân tích khả thi kinh tế (không phải báo cáo tài chính thực nghiệm). Mọi số liệu được gắn nhãn theo ba mức tin cậy: \[ST\] cho đơn giá bán ba gói thuê bao đã cấu hình trong Odoo; \[TT\] cho mặt bằng giá niêm yết hạ tầng đám mây và bản quyền Odoo Enterprise; và \[GD\] cho tỷ trọng chọn gói (60/30/10), biến phí lượt chạy, điểm hòa vốn và tỷ lệ lợi ích/chi phí (BCR). Tuân thủ nguyên tắc hai chủ thể, chi phí – lợi ích của nhà cung cấp và của nhà bán hàng được tính tách biệt, không cộng gộp.

Chi phí cố định hạ tầng hằng tháng cho phương án tự vận hành ước tính 2.700.000 đồng \[TT\] (gồm máy chủ ảo SupplyForge AI 4 vCPU/8 GB RAM: 1,2 triệu; máy chủ ảo Odoo 2 vCPU/4 GB RAM: 0,6 triệu; lưu trữ đối tượng sao lưu: 0,25 triệu; tên miền/SSL/gửi thư: 0,25 triệu; giám sát hạ tầng: 0,4 triệu). Phương án thuê ngoài vận hành bổ sung 7.500.000 đ/tháng nhân sự bán thời gian \[GD\], nâng tổng định phí lên 10.200.000 đ/tháng (mô hình chưa vốn hóa chi phí thu hút khách hàng và công sức tiền bán hàng của bước kiểm tra dữ liệu miễn phí; phân rã biến phí, biên lợi nhuận gộp và điểm hòa vốn tại Bảng 5.2).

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

Xét riêng chi phí bản quyền phần mềm và thiết lập phân hệ ERP trong 36 tháng cho 5 người dùng nội bộ (tách biệt chi phí máy chủ ảo đã tính ở trên): phương án Odoo Enterprise gói tùy chỉnh (\~24,90 USD/người dùng/tháng × 5 người dùng × 36 tháng, bắt buộc để cài phân hệ tự phát triển) tiêu tốn khoảng 112.000.000 đồng \[TT\]; trong khi phương án Odoo 18 Community kết hợp 4 phân hệ OCA chỉ tốn khoảng 2.750.000 đồng chi phí cài đặt ban đầu — tiết kiệm khoảng 109.250.000 đồng (97,5%).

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

Để chuyển đổi mô hình dự báo thành bằng chứng thực nghiệm khi triển khai thí điểm 90 ngày, khóa luận thiết kế khung đánh giá gồm bốn chỉ số đo trực tiếp: (1) Tỉ lệ vốn thu hồi (doanh thu xả hàng / giá vốn tồn), (2) Thời gian từ cảnh báo đến hết tồn, (3) Mức giảm giá thực tế so với giá niêm yết, và (4) Tồn kho dư \> 90 ngày sau xử lý. Công thức quy đổi tiết kiệm mỗi mã hàng là: Giá vốn × \[(1 − tỉ lệ thu hồi cũ) − (1 − tỉ lệ thu hồi mới)\] + chi phí lưu kho tiết kiệm được. Bốn hạn chế phương pháp cần lưu ý khi triển khai thí điểm là: chưa có khách hàng thật, cỡ mẫu nhỏ (phải so sánh trước–sau), hiệu ứng học tập theo thời gian, và chưa tách riêng được đóng góp của lời giải thích SHAP so với bản thân cảnh báo (cần thử nghiệm đối chứng có/không có giải thích ở nghiên cứu tiếp theo).

Về khả năng áp dụng thực tiễn cho nhà bán hàng SME Việt Nam, giải pháp xử lý đồng thời bốn rào cản chính: (i) hỗ trợ song song luồng nhập tệp CSV 3 trường bắt buộc cho nhóm chưa có ERP; (ii) chỉ yêu cầu tài khoản dịch vụ chỉ đọc 6 nhóm dữ liệu tối thiểu để giảm lo ngại lộ dữ liệu; (iii) tiết kiệm 97,5% chi phí bản quyền nhờ Odoo Community và OCA; và (iv) áp dụng mô hình bán hàng có hỗ trợ kèm kiểm tra dữ liệu đầu vào miễn phí để khắc phục dữ liệu bẩn hoặc thiếu giá vốn.

## 5.6. Thảo luận tổng hợp — Mười bài học kỹ thuật từ triển khai tích hợp ERP

Bên cạnh thảo luận về giới hạn mô hình và hiệu năng tải ở Mục 5.2–5.3, quá trình triển khai thực tế phân hệ Odoo 18 ERP (gồm 6 bài học giai đoạn lõi và 4 bài học mở rộng giai đoạn 1–4) rút ra mười bài học kỹ thuật gắn với sự cố có thật và phép kiểm khắc phục tương ứng (Bảng 5.4). Bốn phát hiện có giá trị tham khảo cao nhất gồm: (1) cấu hình đúng cú pháp không đồng nghĩa đúng nghiệp vụ (cờ thành công để rỗng làm báo cáo bằng 0 mà không báo lỗi); (2) ẩn nút giao diện không phải biện pháp kiểm soát (chỉ chặn ở tầng dữ liệu mới phủ kín kéo thả và giao diện lập trình); (3) công cụ kiểm chứng thiếu nhánh "Chưa kết luận được" sẽ báo đạt giả trên tập rỗng; và (4) các cơ chế đặc thù tầng quản lý dữ liệu của Odoo 18 dễ gây lỗi ngầm (bộ nhớ đệm số thực bằng 0 để lại giá trị rỗng, hạn chế gán thuộc tính động và lưu đệm tham số hệ thống, mất nhật ký khi lỗi 500 hoàn tác, và đẩy sự kiện sau khi giao dịch được chốt lưu).

**Bảng 5.4. Tổng hợp mười bài học kỹ thuật rút ra từ triển khai tích hợp Odoo 18 ERP**

  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  **\#**            **Bài học kỹ thuật**                        **Sự cố gốc phát hiện thực tế**                                                                                                             **Cơ chế / Phép kiểm khắc phục**
  ----------------- ------------------------------------------- ------------------------------------------------------------------------------------------------------------------------------------------- --------------------------------------------------------------------------------------------------
  1                 Cú pháp đúng ≠ nghiệp vụ đúng               Cờ đánh dấu thành công để rỗng thay vì giá trị sai khiến báo cáo chuyển đổi bằng 0.                                                         Phép kiểm C3: cấm giá trị rỗng ở cột điều kiện lọc.

  2                 Ẩn nút ≠ kiểm soát                          Bốn lần ẩn nút giao diện thất bại; thao tác kéo thả và gọi API vẫn vượt qua được.                                                           Chặn ở tầng dữ liệu (15 → 17 → 19); đặt chỉ đọc ở tầng giao diện.

  3                 API đạt ≠ giao diện đúng                    7/7 kiểm thử API đạt nhưng số SKU rủi ro rất cao không được ghi vào hồ sơ cơ hội.                                                             Phép kiểm D7: đối chiếu chéo trực tiếp bản ghi rủi ro với cơ hội.

  4                 Ghi một phần ≠ thành công                   Hiển thị mâu thuẫn 8,00% nằm cạnh 0 mã hàng mà không phát sinh cảnh báo lỗi.                                                                Dùng danh sách trường đồng bộ cố định đủ 5/5 trường kèm phép kiểm D7.

  5                 Kiểm thử đạt ≠ có kiểm thử                  Lỗi truy vấn làm bảng kết quả rỗng nhưng điều kiện không có lỗi vẫn báo "ĐẠT".                                                              Bổ sung nhánh "Chưa kết luận được" khi số phép chạy bị thiếu.

  6                 Tồn tại ≠ đúng nội dung                     56/56 bản ghi XML đạt định danh nhưng sai 3 ngữ nghĩa; C4/C9 đạt nhưng ẩn lỗi mã hóa tiếng Việt, lỗi thẻ HTML và quyền quản trị.              Kiểm theo giá trị thực, kiểm lại cấu trúc sau ghi, kiểm Mailpit & 11/11 ca hoàn tác.

  7                 Bộ nhớ đệm số 0 ≠ đã ghi cơ sở dữ liệu      12/40 bản ghi 0% bị lưu rỗng trong PostgreSQL do cơ chế đệm mặc định của nền tảng.                                                          Tính toán ngay khi tạo bản ghi hàng loạt kèm phép kiểm D14.

  8                 Giới hạn thuộc tính động & đệm tham số      Gán thuộc tính động gây lỗi máy chủ 500; cập nhật thẳng bằng SQL không làm mới bộ nhớ đệm.                                                  Trả kết quả trực tiếp từ hàm; đổi tham số qua giao diện quản trị chuẩn.

  9                 Ghi nhật ký chung kết nối mất khi hoàn tác  Ngoại lệ HTTP 500 hoàn tác giao dịch làm xóa sạch luôn dòng nhật ký lỗi.                                                                     Tách riêng kết nối ghi nhật ký độc lập kèm mã yêu cầu duy nhất.

  10                Đẩy sự kiện trong giao dịch gây lệch        Nguy cơ phát thông báo kích hoạt gói của một giao dịch sau đó bị hủy.                                                                       Đẩy sau khi chốt giao dịch, thử lại trễ tăng dần (tách hàng đợi khi tải cao).
  ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

# PHẦN 4. NỘI DUNG ĐÓNG GÓP CHO CHƯƠNG 6 --- KẾT LUẬN VÀ HƯỚNG PHÁT TRIỂN

## 6.1 – 6.3. Kết quả đạt được và đóng góp nổi bật của phân hệ Nghiệp vụ & ERP

- **Về phân tích nghiệp vụ và chuẩn hóa dữ liệu:** Hoàn thành phân tích hiện trạng theo khung 3 trục (độ trễ – độ phân giải – khả năng giải thích), mô hình hóa quy trình hiện tại và mục tiêu (BPMN 2.0), đặc tả yêu cầu SF-EP-001 và bộ tài liệu ánh xạ dữ liệu đa nguồn 4 thành phần SF-DM-001 (phát hiện 3 điểm cần đồng bộ mã nguồn G1–G3).

- **Về hệ thống ERP và tích hợp:** Cấu hình và phát triển hoàn chỉnh phân hệ quản trị dịch vụ trên Odoo 18 Community cùng 4 phân hệ thuê bao OCA: quy trình 5 giai đoạn, 15 trường mở rộng, 9 quy tắc tự động hóa (kiểm soát kép 15 → 17 → 19 không có cửa sau cho quản trị viên), 6 mẫu thư kiểm chứng thực tế qua Mailpit, tác vụ dọn kho chống nhiễu 3 lớp, đồng bộ đối tác 3 lớp, nhật ký giao dịch bất biến 2 lớp và cơ chế đẩy sự kiện quyền lợi sang nền tảng AI.

- **Về phương pháp kiểm chứng và đánh giá khả thi:** Xây dựng bộ kiểm chứng tự động 55 phép có cơ chế tự phát hiện "chưa kết luận được" (50/50 phép kiểm áp dụng đạt trên cơ sở dữ liệu SupplyForceAI, 51/51 đạt trên cơ sở dữ liệu kiểm thử), 66 ca kiểm thử hành vi giai đoạn 1–4, 11/11 ca kiểm soát kép trên cơ sở dữ liệu chính qua điểm lưu tạm và hoàn tác, kiểm chứng khôi phục thực tế bản sao lưu (kèm mã kiểm tra toàn vẹn SHA-256), và xây dựng mô hình chi phí – lợi ích tách bạch hai chủ thể (tiết kiệm 97,5% bản quyền ERP trong 3 năm \[TT\], điểm hòa vốn 4/12 khách \[GD\]).

## 6.4. Hạn chế còn tồn đọng của phân hệ ERP & Tích hợp

- Chưa kết nối trực tiếp hai hệ thống trên môi trường vận hành thật: phía Odoo đã hoàn thiện giao diện tiếp nhận và đầu đẩy sự kiện (kiểm chứng qua máy chủ giả lập), nhưng đầu nhận quyền lợi và bộ đếm giới hạn tần suất HTTP 429 trên Redis phía nền tảng AI vẫn ở trạng thái \[ĐX\].

- Ba quy tắc kiểm soát 15/17/19 hiện chốt chặt cổng phê duyệt (*Đã duyệt*), chưa bổ sung cơ chế khóa chuyển trạng thái tuần tự ngăn thao tác kéo nhảy trực tiếp sang *Đang hoạt động*.

- Luồng đẩy sự kiện sau khi chốt giao dịch hiện thực thi đồng bộ trên tiến trình xử lý HTTP, có thể giữ tiến trình tối đa khoảng 21 giây nếu máy chủ đích treo ở tải đồng thời cao.

- Cấu hình nghiệp vụ nằm trong cơ sở dữ liệu (cần bản sao lưu để tái lập); kiểm thử chấp nhận mới thực hiện đóng vai nội bộ trên cỡ mẫu đóng băng nhỏ; và các chỉ số kinh tế (Mục 5.5) ở mức mô hình giả định \[GD\], chưa đo trên chiến dịch xả hàng 90 ngày thực tế.

## 6.5. Hướng phát triển tiếp theo

- Hoàn thiện bộ đếm Redis và lớp giới hạn tần suất HTTP 429 phía nền tảng AI để tiếp nhận trực tiếp sự kiện từ Odoo, khép kín luồng quản trị hạn mức hai chiều; đồng thời thống nhất quy tắc xử lý đơn hoàn có số lượng âm và khắc phục lỗi G1 ở bộ ánh xạ dữ liệu.

- Tách luồng đẩy sự kiện ra khỏi tiến trình HTTP sang hàng đợi bất đồng bộ để chống nghẽn khi tải đồng thời tăng cao.

- Bổ sung cơ chế khóa chuyển trạng thái tuần tự cho giai đoạn *Đang hoạt động* và hoàn thiện công cụ khai báo hóa cấu hình đi kèm kiểm chứng theo giá trị nghiệp vụ để tái lập hoàn toàn từ mã nguồn.

- Triển khai thí điểm tối thiểu một chu kỳ 90 ngày với 3–5 nhà bán hàng SME thực tế (có nhóm đối chứng) để đo lường dữ liệu vận hành thật thay thế các tham số giả định \[GD\].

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
  UAT-01            Odoo              Cơ hội xuất hiện đúng trong pipeline                                                     Ở giai đoạn Mới, đủ 5 trường ERP, sinh nhắc ERP-Q1 sau 24h (EV-30, 31).

  UAT-02            Odoo              Chuyển sang giai đoạn Kiểm tra                                                           Lưu được dù trống trường; \[C1\] tự ghi x_audit_by (EV-31, 34).

  UAT-03            Odoo              Trưởng nhóm duyệt sang Đã duyệt                                                          Đủ 3 trường, lưu được, sinh việc ERP-Q3 cho vận hành (EV-34).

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
