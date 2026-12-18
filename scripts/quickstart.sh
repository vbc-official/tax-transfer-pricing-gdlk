#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="039"
SKILL_SLUG="tax-transfer-pricing-gdlk"
REPO_URL="https://github.com/vbc-official/tax-transfer-pricing-gdlk.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Cơ cấu sở hữu & điều hành" "Danh sách cổ đông/thành viên góp vốn >= 25%, người điều hành, kiểm soát và các công ty cùng tập đoàn."
  printf '  - %s: %s\n' "Bảng kê giao dịch phát sinh" "Doanh thu, chi phí mua bán hàng hóa, dịch vụ, tiền bản quyền, lãi vay phát sinh với từng bên liên kết."
  printf '  - %s: %s\n' "Hợp đồng vay & chi phí lãi vay" "Tổng chi phí lãi vay phát sinh (gồm vay ngân hàng và vay bên liên kết) và lãi tiền gửi, lãi cho vay trong năm."
  printf '  - %s: %s\n' "Báo cáo KQKD & Khấu hao" "Lợi nhuận thuần từ hoạt động kinh doanh, chi phí lãi vay thuần và chi phí khấu hao TSCĐ để tính EBITDA."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo rà soát quan hệ liên kết chuẩn Nghị định 20/2025/NĐ-CP."
  printf '%s\n' "2. [ ] Bảng tính EBITDA, trần 30% lãi vay và bảng theo dõi lãi vay chuyển tiếp 5 năm."
  printf '%s\n' "3. [ ] Phụ lục I GDLK (và Phụ lục II, III, IV hoặc Hồ sơ xác định giá nếu vượt ngưỡng miễn)."
  printf '%s\n' "4. [ ] Đối chiếu khớp số liệu lãi vay bị loại giữa Phụ lục GDLK và Chỉ tiêu B4 trên 03/TNDN."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác định lại danh sách các bên có quan hệ liên kết theo NĐ 20/2025"
  printf '   - %s\n' "Rà soát các trường hợp sở hữu vốn >= 25%, điều hành, kiểm soát hoặc vay vốn >= 25% vốn góp chủ sở hữu và > 50% tổng giá trị nợ trung dài hạn."
  printf '   - %s\n' "Loại trừ trường hợp vay vốn ngân hàng thương mại thông thường không thuộc diện điều hành/kiểm soát theo điểm sửa đổi mới của NĐ 20/2025/NĐ-CP."
  printf '%s\n' "2. Kiểm tra điều kiện miễn kê khai hoặc miễn lập Hồ sơ xác định giá GDLK"
  printf '   - %s\n' "Kiểm tra điều kiện miễn hoàn toàn kê khai tại Điều 19.1 (chỉ giao dịch với bên liên kết nộp thuế TNDN tại VN, cùng thuế suất và không bên nào hưởng ưu đãi)."
  printf '   - %s\n' "Kiểm tra điều kiện miễn lập Hồ sơ xác định giá (Local File/Master File) tại Điều 19.2 nhưng vẫn phải nộp Phụ lục I (mẫu mới theo NĐ 20/2025)."
  printf '%s\n' "3. Tính toán giới hạn chi phí lãi vay thuần 30% EBITDA"
  printf '   - %s\n' "Tính EBITDA = Lợi nhuận thuần từ HĐKD + Chi phí lãi vay thuần (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao."
  printf '   - %s\n' "So sánh Chi phí lãi vay thuần với Trần 30% x EBITDA; phần vượt quá 30% đưa vào Chỉ tiêu B4 (chi phí không được trừ) trên 03/TNDN."
  printf '%s\n' "4. Theo dõi chuyển tiếp chi phí lãi vay không được trừ trong 5 năm"
  printf '   - %s\n' "Theo dõi phần chi phí lãi vay bị khống chế các năm trước chưa chuyển hết để chuyển sang năm nay nếu Chi phí lãi vay thuần < 30% EBITDA."
  printf '   - %s\n' "Áp dụng quy định chuyển tiếp tối đa 05 năm liên tục kể từ năm tiếp sau năm phát sinh."
  printf '%s\n' "5. Hoàn thiện Phụ lục GDLK nộp kèm 03/TNDN"
  printf '   - %s\n' "Điền đầy đủ Phụ lục I (Thông tin quan hệ liên kết & giao dịch liên kết theo mẫu cập nhật NĐ 20/2025) và các Phụ lục II, III, IV nếu không thuộc diện miễn."
  printf '   - %s\n' "Đối chiếu khớp số liệu trên Phụ lục GDLK với BCTC thuyết minh các bên liên quan và Chỉ tiêu B4 trên 03/TNDN."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "EBITDA (theo NĐ 132/2020) = Lợi nhuận thuần từ HĐKD + (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao TSCĐ trong kỳ."
  printf '  * %s\n' "Trần chi phí lãi vay thuần được trừ = 30% x EBITDA (nếu EBITDA <= 0 thì toàn bộ chi phí lãi vay thuần không được trừ và được chuyển sang 5 năm sau)."
  printf '  * %s\n' "Thời hạn chuyển tiếp chi phí lãi vay vượt trần 30% EBITDA: tối đa 05 năm liên tục."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
