#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="360"
SKILL_SLUG="hpe-pharma-gdp-storage-coldchain"
REPO_URL="https://github.com/vbc-official/hpe-pharma-gdp-storage-coldchain.git"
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
  printf '  - %s: %s\n' "Thông số mặt bằng & Thiết bị kho" "Diện tích kho, sơ đồ giá kệ, hệ thống điều hòa, kho lạnh (nếu có), máy phát điện dự phòng và thiết bị theo dõi nhiệt độ tự động."
  printf '  - %s: %s\n' "Danh mục thuốc phân phối" "Nhóm thuốc bảo quản điều kiện thường (<= 30 độ C), thuốc bảo quản mát (8-15 độ C) hay bảo quản lạnh (2-8 độ C)."
  printf '  - %s: %s\n' "Hệ thống vận chuyển" "Xe tải lạnh, thùng lạnh/gel lạnh (Cold box), thiết bị ghi nhiệt độ hành trình (Data Logger) trong quá trình giao nhận."
  printf '  - %s: %s\n' "Nhân sự phụ trách kho & QA" "Chứng chỉ hành nghề dược của người phụ trách chuyên môn và phân công thủ kho, nhân viên kiểm soát chất lượng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Sơ đồ phân khu kho GDP chuẩn hóa và Đề cương/Báo cáo Đánh giá phân bố nhiệt độ (Temperature Mapping)."
  printf '%s\n' "2. [ ] Bộ SOP vận hành kho GDP/GSP đầy đủ (tối thiểu 12 quy trình từ nhập, bảo quản, FEFO, thu hồi đến xử lý sự cố nhiệt độ)."
  printf '%s\n' "3. [ ] Quy trình đóng gói và giám sát Dây chuyền lạnh (2-8 độ C) kèm biểu mẫu bàn giao Data Logger."
  printf '%s\n' "4. [ ] Bảng kiểm tự thanh tra GDP theo Thông tư 03/2018/TT-BYT và kế hoạch hiệu chuẩn thiết bị hàng năm."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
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
