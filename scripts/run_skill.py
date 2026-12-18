#!/usr/bin/env python3
"""Python runner and input validator for tax-transfer-pricing-gdlk."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
