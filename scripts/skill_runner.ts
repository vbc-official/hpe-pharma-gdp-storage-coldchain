import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
