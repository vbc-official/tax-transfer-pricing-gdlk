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
  "id": "039",
  "slug": "tax-transfer-pricing-gdlk",
  "title": "Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)",
  "description": "Xác định chính xác các bên có quan hệ liên kết theo Nghị định 20/2025/NĐ-CP (sửa đổi NĐ 132/2020/NĐ-CP), tính toán trần chi phí lãi vay 30% EBITDA, chuyển tiếp lãi vay 5 năm và lập Phụ lục Giao dịch liên kết (GDLK) kèm 03/TNDN.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Cơ cấu sở hữu & điều hành",
      "detail": "Danh sách cổ đông/thành viên góp vốn >= 25%, người điều hành, kiểm soát và các công ty cùng tập đoàn."
    },
    {
      "field": "Bảng kê giao dịch phát sinh",
      "detail": "Doanh thu, chi phí mua bán hàng hóa, dịch vụ, tiền bản quyền, lãi vay phát sinh với từng bên liên kết."
    },
    {
      "field": "Hợp đồng vay & chi phí lãi vay",
      "detail": "Tổng chi phí lãi vay phát sinh (gồm vay ngân hàng và vay bên liên kết) và lãi tiền gửi, lãi cho vay trong năm."
    },
    {
      "field": "Báo cáo KQKD & Khấu hao",
      "detail": "Lợi nhuận thuần từ hoạt động kinh doanh, chi phí lãi vay thuần và chi phí khấu hao TSCĐ để tính EBITDA."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định lại danh sách các bên có quan hệ liên kết theo NĐ 20/2025",
      "actions": [
        "Rà soát các trường hợp sở hữu vốn >= 25%, điều hành, kiểm soát hoặc vay vốn >= 25% vốn góp chủ sở hữu và > 50% tổng giá trị nợ trung dài hạn.",
        "Loại trừ trường hợp vay vốn ngân hàng thương mại thông thường không thuộc diện điều hành/kiểm soát theo điểm sửa đổi mới của NĐ 20/2025/NĐ-CP."
      ]
    },
    {
      "stepTitle": "Kiểm tra điều kiện miễn kê khai hoặc miễn lập Hồ sơ xác định giá GDLK",
      "actions": [
        "Kiểm tra điều kiện miễn hoàn toàn kê khai tại Điều 19.1 (chỉ giao dịch với bên liên kết nộp thuế TNDN tại VN, cùng thuế suất và không bên nào hưởng ưu đãi).",
        "Kiểm tra điều kiện miễn lập Hồ sơ xác định giá (Local File/Master File) tại Điều 19.2 nhưng vẫn phải nộp Phụ lục I (mẫu mới theo NĐ 20/2025)."
      ]
    },
    {
      "stepTitle": "Tính toán giới hạn chi phí lãi vay thuần 30% EBITDA",
      "actions": [
        "Tính EBITDA = Lợi nhuận thuần từ HĐKD + Chi phí lãi vay thuần (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao.",
        "So sánh Chi phí lãi vay thuần với Trần 30% x EBITDA; phần vượt quá 30% đưa vào Chỉ tiêu B4 (chi phí không được trừ) trên 03/TNDN."
      ]
    },
    {
      "stepTitle": "Theo dõi chuyển tiếp chi phí lãi vay không được trừ trong 5 năm",
      "actions": [
        "Theo dõi phần chi phí lãi vay bị khống chế các năm trước chưa chuyển hết để chuyển sang năm nay nếu Chi phí lãi vay thuần < 30% EBITDA.",
        "Áp dụng quy định chuyển tiếp tối đa 05 năm liên tục kể từ năm tiếp sau năm phát sinh."
      ]
    },
    {
      "stepTitle": "Hoàn thiện Phụ lục GDLK nộp kèm 03/TNDN",
      "actions": [
        "Điền đầy đủ Phụ lục I (Thông tin quan hệ liên kết & giao dịch liên kết theo mẫu cập nhật NĐ 20/2025) và các Phụ lục II, III, IV nếu không thuộc diện miễn.",
        "Đối chiếu khớp số liệu trên Phụ lục GDLK với BCTC thuyết minh các bên liên quan và Chỉ tiêu B4 trên 03/TNDN."
      ]
    }
  ],
  "rules": [
    "EBITDA (theo NĐ 132/2020) = Lợi nhuận thuần từ HĐKD + (Chi phí lãi vay - Lãi tiền gửi, lãi cho vay) + Chi phí khấu hao TSCĐ trong kỳ.",
    "Trần chi phí lãi vay thuần được trừ = 30% x EBITDA (nếu EBITDA <= 0 thì toàn bộ chi phí lãi vay thuần không được trừ và được chuyển sang 5 năm sau).",
    "Thời hạn chuyển tiếp chi phí lãi vay vượt trần 30% EBITDA: tối đa 05 năm liên tục."
  ],
  "pitfalls": [
    "Doanh nghiệp chỉ vay ngân hàng nhưng vẫn tự động áp trần 30% EBITDA dù không còn quan hệ liên kết nào khác sau khi NĐ 20/2025 có hiệu lực.",
    "Tính sai EBITDA do quên trừ 'Lãi tiền gửi, lãi cho vay' khỏi chi phí lãi vay hoặc lấy Lợi nhuận trước thuế (có gồm thu nhập khác/chi phí khác) thay vì Lợi nhuận thuần từ HĐKD.",
    "Quên nộp Phụ lục I GDLK dù thuộc diện miễn lập Hồ sơ xác định giá, dẫn đến bị phạt hành chính hoặc ấn định thuế."
  ],
  "checklist": [
    "Báo cáo rà soát quan hệ liên kết chuẩn Nghị định 20/2025/NĐ-CP.",
    "Bảng tính EBITDA, trần 30% lãi vay và bảng theo dõi lãi vay chuyển tiếp 5 năm.",
    "Phụ lục I GDLK (và Phụ lục II, III, IV hoặc Hồ sơ xác định giá nếu vượt ngưỡng miễn).",
    "Đối chiếu khớp số liệu lãi vay bị loại giữa Phụ lục GDLK và Chỉ tiêu B4 trên 03/TNDN."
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
