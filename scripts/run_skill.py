#!/usr/bin/env python3
"""Python runner and input validator for hpe-pharma-gdp-storage-coldchain."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "360",
  "slug": "hpe-pharma-gdp-storage-coldchain",
  "title": "Vận hành kho bảo quản thuốc đạt chuẩn GDP và theo dõi dây chuyền lạnh",
  "description": "Thiết lập quy trình vận hành kho phân phối thuốc đạt chuẩn Thực hành tốt phân phối thuốc (GDP) và Thực hành tốt bảo quản thuốc (GSP), kiểm soát bản đồ nhiệt độ (Thermal Mapping) và dây chuyền lạnh (Cold Chain).",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông số mặt bằng & Thiết bị kho",
      "detail": "Diện tích kho, sơ đồ giá kệ, hệ thống điều hòa, kho lạnh (nếu có), máy phát điện dự phòng và thiết bị theo dõi nhiệt độ tự động."
    },
    {
      "field": "Danh mục thuốc phân phối",
      "detail": "Nhóm thuốc bảo quản điều kiện thường (<= 30 độ C), thuốc bảo quản mát (8-15 độ C) hay bảo quản lạnh (2-8 độ C)."
    },
    {
      "field": "Hệ thống vận chuyển",
      "detail": "Xe tải lạnh, thùng lạnh/gel lạnh (Cold box), thiết bị ghi nhiệt độ hành trình (Data Logger) trong quá trình giao nhận."
    },
    {
      "field": "Nhân sự phụ trách kho & QA",
      "detail": "Chứng chỉ hành nghề dược của người phụ trách chuyên môn và phân công thủ kho, nhân viên kiểm soát chất lượng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Bố trí phân khu kho GDP và kiểm soát môi trường bảo quản",
      "actions": [
        "Phân tách rõ ràng các khu vực: Tiếp nhận, Biệt trữ chờ kiểm nhập, Bảo quản đạt chuẩn, Hàng chờ xuất, Hàng trả về/Thu hồi/Biệt trữ hủy (có khóa/biển báo).",
        "Thiết lập hệ thống kiểm soát côn trùng, mối mọt định kỳ và đảm bảo khoảng cách an toàn giữa hàng hóa với tường, sàn (pallet) và trần kho."
      ]
    },
    {
      "stepTitle": "Thực hiện Đánh giá phân bố nhiệt độ (Temperature Mapping)",
      "actions": [
        "Đặt các đầu dò nhiệt ẩm kế tự ghi (Data Logger đã hiệu chuẩn) tại các vị trí trọng yếu (góc cao, góc thấp, gần cửa, gần dàn lạnh) liên tục trong tối thiểu 7 ngày vào mùa nóng/cao điểm.",
        "Xác định điểm nóng nhất (Hot spot) và điểm lạnh nhất (Cold spot) để đặt cảm biến giám sát thường xuyên và lắp đặt hệ thống cảnh báo vượt ngưỡng qua SMS/Email."
      ]
    },
    {
      "stepTitle": "Kiểm soát Dây chuyền lạnh (Cold Chain 2-8 độ C)",
      "actions": [
        "Thẩm định quy trình đóng gói thùng lạnh (Validation of Cold Box) với số lượng gel đá khô/gel nước phù hợp cho thời gian vận chuyển tối đa (ví dụ 24h hoặc 48h).",
        "Gắn thiết bị ghi nhiệt độ liên tục (Data Logger) trong mỗi kiện hàng lạnh hoặc xe lạnh; kiểm tra biểu đồ nhiệt độ ngay khi bàn giao cho khách hàng."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa bộ SOP GDP và hệ thống truy xuất nguồn gốc",
      "actions": [
        "Ban hành bộ SOP GDP đầy đủ: Nhập hàng và kiểm tra cảm quan/hồ sơ lô, Nguyên tắc xuất kho FEFO/FIFO, Xử lý thuốc bị trả về/thu hồi, Bảo trì hiệu chuẩn thiết bị, Xử lý mất điện/sự cố nhiệt độ.",
        "Đảm bảo phần mềm quản lý kho ghi nhận chính xác số lô, hạn dùng, xuất đúng theo FEFO và kết nối liên thông dữ liệu Dược quốc gia."
      ]
    },
    {
      "stepTitle": "Kiểm tra tính toàn vẹn dữ liệu và Tự thanh tra định kỳ",
      "actions": [
        "Thực hiện sao lưu dữ liệu nhiệt độ tự động hàng tuần/tháng, lập báo cáo điều tra sai lệch (Deviation Report) mỗi khi nhiệt độ vượt ngưỡng cài đặt.",
        "Tổ chức tự thanh tra (Self-Inspection) ít nhất 1 lần/năm và đào tạo lại SOP GDP cho toàn bộ nhân viên kho, tài xế giao hàng."
      ]
    }
  ],
  "rules": [
    "Ngưỡng nhiệt độ bảo quản chuẩn: Điều kiện thường (15 - 30 độ C, độ ẩm <= 75%); Bảo quản mát (8 - 15 độ C); Bảo quản lạnh (2 - 8 độ C, tuyệt đối không để đông băng với vắc xin/sinh phẩm).",
    "Nguyên tắc xuất kho bắt buộc: FEFO (First Expired, First Out - Hết hạn trước xuất trước) kết hợp FIFO cho cùng lô/hạn dùng.",
    "Quy tắc xử lý sự cố nhiệt độ (Temperature Excursion): Cô lập ngay lô thuốc bị ảnh hưởng vào khu biệt trữ -> Đánh giá thời gian và mức độ vượt ngưỡng -> Tham vấn nhà sản xuất về độ ổn định trước khi quyết định xuất bán hay hủy."
  ],
  "pitfalls": [
    "Đặt cảm biến nhiệt độ ở vị trí mát nhất (ngay trước cửa gió máy lạnh) thay vì đặt ở điểm nóng nhất (Hot spot) tìm được từ Temperature Mapping.",
    "Cho đá gel đông lạnh tiếp xúc trực tiếp với hộp vắc xin/insulin trong thùng vận chuyển gây đông băng làm hỏng hoạt chất.",
    "Không có hồ sơ thẩm định hiệu năng thùng lạnh (Cold Box Validation) hoặc thiếu máy phát điện dự phòng tự động cho kho lạnh."
  ],
  "checklist": [
    "Sơ đồ phân khu kho GDP chuẩn hóa và Đề cương/Báo cáo Đánh giá phân bố nhiệt độ (Temperature Mapping).",
    "Bộ SOP vận hành kho GDP/GSP đầy đủ (tối thiểu 12 quy trình từ nhập, bảo quản, FEFO, thu hồi đến xử lý sự cố nhiệt độ).",
    "Quy trình đóng gói và giám sát Dây chuyền lạnh (2-8 độ C) kèm biểu mẫu bàn giao Data Logger.",
    "Bảng kiểm tự thanh tra GDP theo Thông tư 03/2018/TT-BYT và kế hoạch hiệu chuẩn thiết bị hàng năm."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
