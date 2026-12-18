# Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Kho độc lập:** `vbc-official/tax-transfer-pricing-gdlk` | **Giấy phép:** MIT

Xác định chính xác các bên có quan hệ liên kết theo Nghị định 20/2025/NĐ-CP (sửa đổi NĐ 132/2020/NĐ-CP), tính toán trần chi phí lãi vay 30% EBITDA, chuyển tiếp lãi vay 5 năm và lập Phụ lục Giao dịch liên kết (GDLK) kèm 03/TNDN.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp có phát sinh giao dịch mua bán, vay mượn, chuyển giao dịch vụ với công ty mẹ, công ty con, công ty cùng chủ sở hữu hoặc cá nhân điều hành.
- Doanh nghiệp có khoản vay ngân hàng hoặc vay bên liên kết lớn, cần kiểm tra có còn bị khống chế trần lãi vay 30% EBITDA theo NĐ 20/2025/NĐ-CP hay không.
- Cuối năm cần lập Phụ lục I, II, III, IV về Giao dịch liên kết nộp cùng Tờ khai quyết toán 03/TNDN.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `tax-transfer-pricing-gdlk` để thực hiện: Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị định 20/2025/NĐ-CP (có hiệu lực từ 27/03/2025, áp dụng cho kỳ tính thuế TNDN từ 2024 trở đi) sửa đổi, bổ sung Nghị định 132/2020/NĐ-CP.
- Quy định mới về trường hợp ngân hàng/tổ chức tín dụng cho vay không bị coi là bên liên kết khi không trực tiếp/gián tiếp tham gia điều hành, kiểm soát.
- Quy định miễn lập Hồ sơ xác định giá GDLK (Local File/Master File) khi doanh thu < 50 tỷ và tổng giá trị GDLK < 30 tỷ (hoặc các ngưỡng miễn theo Điều 19 NĐ 132).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Cơ cấu sở hữu & điều hành** | Danh sách cổ đông/thành viên góp vốn >= 25%, người điều hành, kiểm soát và các công ty cùng tập đoàn. |
| **Bảng kê giao dịch phát sinh** | Doanh thu, chi phí mua bán hàng hóa, dịch vụ, tiền bản quyền, lãi vay phát sinh với từng bên liên kết. |
| **Hợp đồng vay & chi phí lãi vay** | Tổng chi phí lãi vay phát sinh (gồm vay ngân hàng và vay bên liên kết) và lãi tiền gửi, lãi cho vay trong năm. |
| **Báo cáo KQKD & Khấu hao** | Lợi nhuận thuần từ hoạt động kinh doanh, chi phí lãi vay thuần và chi phí khấu hao TSCĐ để tính EBITDA. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Cơ cấu sở hữu & điều hành": "<Danh sách cổ đông/thành viên góp vốn >= 25%, ngư>",
  "Bảng kê giao dịch phát sinh": "<Doanh thu, chi phí mua bán hàng hóa, dịch vụ, ti>",
  "Hợp đồng vay & chi phí lãi vay": "<Tổng chi phí lãi vay phát sinh (gồm vay ngân hàn>",
  "Báo cáo KQKD & Khấu hao": "<Lợi nhuận thuần từ hoạt động kinh doanh, chi phí>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định lại danh sách các bên có quan hệ liên kết theo NĐ 20/2025
  - Rà soát các trường hợp sở hữu vốn >= 25%, điều hành, kiểm soát hoặc vay vốn >= 25% vốn góp chủ sở hữu và > 50% tổng giá trị nợ trung dài hạn.
  - Loại trừ trường hợp vay vốn ngân hàng thương mại thông thường không thuộc diện điều hành/kiểm soát theo điểm sửa đổi mới của NĐ 20/2025/NĐ-CP.

### Bước 2: Kiểm tra điều kiện miễn kê khai hoặc miễn lập Hồ sơ xác định giá GDLK
  - Kiểm tra điều kiện miễn hoàn toàn kê khai tại Điều 19.1 (chỉ giao dịch với bên liên kết nộp thuế TNDN tại VN, cùng thuế suất và không bên nào hưởng ưu đãi).
  - Kiểm tra điều kiện miễn lập Hồ sơ xác định giá (Local File/Master File) tại Điều 19.2 nhưng vẫn phải nộp Phụ lục I (mẫu mới theo NĐ 20/2025).

### Bước 3: Tính toán giới hạn chi phí lãi vay thuần 30% EBITDA
  - Tính EBITDA = Lợi nhuận thuần từ HĐKD + Chi phí lãi vay thuần (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao.
  - So sánh Chi phí lãi vay thuần với Trần 30% x EBITDA; phần vượt quá 30% đưa vào Chỉ tiêu B4 (chi phí không được trừ) trên 03/TNDN.

### Bước 4: Theo dõi chuyển tiếp chi phí lãi vay không được trừ trong 5 năm
  - Theo dõi phần chi phí lãi vay bị khống chế các năm trước chưa chuyển hết để chuyển sang năm nay nếu Chi phí lãi vay thuần < 30% EBITDA.
  - Áp dụng quy định chuyển tiếp tối đa 05 năm liên tục kể từ năm tiếp sau năm phát sinh.

### Bước 5: Hoàn thiện Phụ lục GDLK nộp kèm 03/TNDN
  - Điền đầy đủ Phụ lục I (Thông tin quan hệ liên kết & giao dịch liên kết theo mẫu cập nhật NĐ 20/2025) và các Phụ lục II, III, IV nếu không thuộc diện miễn.
  - Đối chiếu khớp số liệu trên Phụ lục GDLK với BCTC thuyết minh các bên liên quan và Chỉ tiêu B4 trên 03/TNDN.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- EBITDA (theo NĐ 132/2020) = Lợi nhuận thuần từ HĐKD + (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao TSCĐ trong kỳ.
- Trần chi phí lãi vay thuần được trừ = 30% x EBITDA (nếu EBITDA <= 0 thì toàn bộ chi phí lãi vay thuần không được trừ và được chuyển sang 5 năm sau).
- Thời hạn chuyển tiếp chi phí lãi vay vượt trần 30% EBITDA: tối đa 05 năm liên tục.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Doanh nghiệp chỉ vay ngân hàng nhưng vẫn tự động áp trần 30% EBITDA dù không còn quan hệ liên kết nào khác sau khi NĐ 20/2025 có hiệu lực.
- [!] Tính sai EBITDA do quên trừ 'Lãi tiền gửi, lãi cho vay' khỏi chi phí lãi vay hoặc lấy Lợi nhuận trước thuế (có gồm thu nhập khác/chi phí khác) thay vì Lợi nhuận thuần từ HĐKD.
- [!] Quên nộp Phụ lục I GDLK dù thuộc diện miễn lập Hồ sơ xác định giá, dẫn đến bị phạt hành chính hoặc ấn định thuế.

### Checklist đầu ra bắt buộc
- [ ] Báo cáo rà soát quan hệ liên kết chuẩn Nghị định 20/2025/NĐ-CP.
- [ ] Bảng tính EBITDA, trần 30% lãi vay và bảng theo dõi lãi vay chuyển tiếp 5 năm.
- [ ] Phụ lục I GDLK (và Phụ lục II, III, IV hoặc Hồ sơ xác định giá nếu vượt ngưỡng miễn).
- [ ] Đối chiếu khớp số liệu lãi vay bị loại giữa Phụ lục GDLK và Chỉ tiêu B4 trên 03/TNDN.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/tax-transfer-pricing-gdlk.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\tax-transfer-pricing-gdlk` (Windows) hoặc `~/.gemini/config/plugins/tax-transfer-pricing-gdlk` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/tax-transfer-pricing-gdlk/` vào `.agents/skills/tax-transfer-pricing-gdlk` hoặc `.claude/skills/tax-transfer-pricing-gdlk`.

### Cấu trúc tệp trong Repository
```text
tax-transfer-pricing-gdlk/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/tax-transfer-pricing-gdlk/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
