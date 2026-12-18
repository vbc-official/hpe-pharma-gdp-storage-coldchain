---
name: hpe-pharma-gdp-storage-coldchain
description: >-
  Kích hoạt khi: Công ty bán buôn/phân phối dược phẩm chuẩn bị thẩm định đạt chuẩn GDP để được cấp Giấy chứng nhận đủ điều kiện kinh doanh dược. Thiết lập quy trình vận hành kho phân phối thuốc đạt chuẩn Thực hành tốt phân phối thuốc (GDP) và Thực hành tốt bảo quản thuốc (GSP), kiểm soát bản đồ nhiệt độ (Thermal Mapping) và dây chuyền lạnh (Cold Chain). Đầu ra: Sơ đồ phân khu kho GDP chuẩn hóa và Đề cương/Báo cáo Đánh giá phân bố nhiệt độ (Temperature Mapping).
---

# Vận hành kho bảo quản thuốc đạt chuẩn GDP và theo dõi dây chuyền lạnh

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Repository:** `vbc-official/hpe-pharma-gdp-storage-coldchain`

## 1. Khi nào kích hoạt
- Công ty bán buôn/phân phối dược phẩm chuẩn bị thẩm định đạt chuẩn GDP để được cấp Giấy chứng nhận đủ điều kiện kinh doanh dược.
- Kho dược phẩm bảo quản vắc xin, sinh phẩm, insulin yêu cầu kiểm soát nghiêm ngặt dây chuyền lạnh (2-8 độ C) và quy trình vận chuyển lạnh.
- Cần thực hiện đánh giá phân bố nhiệt độ kho (Temperature Mapping) định kỳ hoặc khi lắp đặt thêm giá kệ, máy lạnh mới.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Thông tư 03/2018/TT-BYT (sửa đổi bởi Thông tư 09/2020/TT-BYT) quy định về Thực hành tốt phân phối thuốc, nguyên liệu làm thuốc (GDP).
- Thông tư 36/2018/TT-BYT quy định về Thực hành tốt bảo quản thuốc, nguyên liệu làm thuốc (GSP).
- Hướng dẫn của WHO về quản lý dây chuyền lạnh và thẩm định phân bố nhiệt độ kho dược phẩm (Temperature Mapping).

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông số mặt bằng & Thiết bị kho** | Diện tích kho, sơ đồ giá kệ, hệ thống điều hòa, kho lạnh (nếu có), máy phát điện dự phòng và thiết bị theo dõi nhiệt độ tự động. |
| **Danh mục thuốc phân phối** | Nhóm thuốc bảo quản điều kiện thường (<= 30 độ C), thuốc bảo quản mát (8-15 độ C) hay bảo quản lạnh (2-8 độ C). |
| **Hệ thống vận chuyển** | Xe tải lạnh, thùng lạnh/gel lạnh (Cold box), thiết bị ghi nhiệt độ hành trình (Data Logger) trong quá trình giao nhận. |
| **Nhân sự phụ trách kho & QA** | Chứng chỉ hành nghề dược của người phụ trách chuyên môn và phân công thủ kho, nhân viên kiểm soát chất lượng. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Bố trí phân khu kho GDP và kiểm soát môi trường bảo quản
  - Phân tách rõ ràng các khu vực: Tiếp nhận, Biệt trữ chờ kiểm nhập, Bảo quản đạt chuẩn, Hàng chờ xuất, Hàng trả về/Thu hồi/Biệt trữ hủy (có khóa/biển báo).
  - Thiết lập hệ thống kiểm soát côn trùng, mối mọt định kỳ và đảm bảo khoảng cách an toàn giữa hàng hóa với tường, sàn (pallet) và trần kho.

### Bước 2: Thực hiện Đánh giá phân bố nhiệt độ (Temperature Mapping)
  - Đặt các đầu dò nhiệt ẩm kế tự ghi (Data Logger đã hiệu chuẩn) tại các vị trí trọng yếu (góc cao, góc thấp, gần cửa, gần dàn lạnh) liên tục trong tối thiểu 7 ngày vào mùa nóng/cao điểm.
  - Xác định điểm nóng nhất (Hot spot) và điểm lạnh nhất (Cold spot) để đặt cảm biến giám sát thường xuyên và lắp đặt hệ thống cảnh báo vượt ngưỡng qua SMS/Email.

### Bước 3: Kiểm soát Dây chuyền lạnh (Cold Chain 2-8 độ C)
  - Thẩm định quy trình đóng gói thùng lạnh (Validation of Cold Box) với số lượng gel đá khô/gel nước phù hợp cho thời gian vận chuyển tối đa (ví dụ 24h hoặc 48h).
  - Gắn thiết bị ghi nhiệt độ liên tục (Data Logger) trong mỗi kiện hàng lạnh hoặc xe lạnh; kiểm tra biểu đồ nhiệt độ ngay khi bàn giao cho khách hàng.

### Bước 4: Chuẩn hóa bộ SOP GDP và hệ thống truy xuất nguồn gốc
  - Ban hành bộ SOP GDP đầy đủ: Nhập hàng và kiểm tra cảm quan/hồ sơ lô, Nguyên tắc xuất kho FEFO/FIFO, Xử lý thuốc bị trả về/thu hồi, Bảo trì hiệu chuẩn thiết bị, Xử lý mất điện/sự cố nhiệt độ.
  - Đảm bảo phần mềm quản lý kho ghi nhận chính xác số lô, hạn dùng, xuất đúng theo FEFO và kết nối liên thông dữ liệu Dược quốc gia.

### Bước 5: Kiểm tra tính toàn vẹn dữ liệu và Tự thanh tra định kỳ
  - Thực hiện sao lưu dữ liệu nhiệt độ tự động hàng tuần/tháng, lập báo cáo điều tra sai lệch (Deviation Report) mỗi khi nhiệt độ vượt ngưỡng cài đặt.
  - Tổ chức tự thanh tra (Self-Inspection) ít nhất 1 lần/năm và đào tạo lại SOP GDP cho toàn bộ nhân viên kho, tài xế giao hàng.

## 5. Công thức & Quy tắc kiểm soát
- Ngưỡng nhiệt độ bảo quản chuẩn: Điều kiện thường (15 - 30 độ C, độ ẩm <= 75%); Bảo quản mát (8 - 15 độ C); Bảo quản lạnh (2 - 8 độ C, tuyệt đối không để đông băng với vắc xin/sinh phẩm).
- Nguyên tắc xuất kho bắt buộc: FEFO (First Expired, First Out - Hết hạn trước xuất trước) kết hợp FIFO cho cùng lô/hạn dùng.
- Quy tắc xử lý sự cố nhiệt độ (Temperature Excursion): Cô lập ngay lô thuốc bị ảnh hưởng vào khu biệt trữ -> Đánh giá thời gian và mức độ vượt ngưỡng -> Tham vấn nhà sản xuất về độ ổn định trước khi quyết định xuất bán hay hủy.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Đặt cảm biến nhiệt độ ở vị trí mát nhất (ngay trước cửa gió máy lạnh) thay vì đặt ở điểm nóng nhất (Hot spot) tìm được từ Temperature Mapping.
- [!] Cho đá gel đông lạnh tiếp xúc trực tiếp với hộp vắc xin/insulin trong thùng vận chuyển gây đông băng làm hỏng hoạt chất.
- [!] Không có hồ sơ thẩm định hiệu năng thùng lạnh (Cold Box Validation) hoặc thiếu máy phát điện dự phòng tự động cho kho lạnh.

### Checklist đầu ra bắt buộc
- [ ] Sơ đồ phân khu kho GDP chuẩn hóa và Đề cương/Báo cáo Đánh giá phân bố nhiệt độ (Temperature Mapping).
- [ ] Bộ SOP vận hành kho GDP/GSP đầy đủ (tối thiểu 12 quy trình từ nhập, bảo quản, FEFO, thu hồi đến xử lý sự cố nhiệt độ).
- [ ] Quy trình đóng gói và giám sát Dây chuyền lạnh (2-8 độ C) kèm biểu mẫu bàn giao Data Logger.
- [ ] Bảng kiểm tự thanh tra GDP theo Thông tư 03/2018/TT-BYT và kế hoạch hiệu chuẩn thiết bị hàng năm.
