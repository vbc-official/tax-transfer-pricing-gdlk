<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-transfer-pricing-gdlk.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-transfer-pricing-gdlk'
)

$ErrorActionPreference = 'Stop'
$SkillId = '039'
$SkillSlug = 'tax-transfer-pricing-gdlk'
$RepoUrl = 'https://github.com/vbc-official/tax-transfer-pricing-gdlk.git'

$RequiredInputs = @(
    @{ Field = 'Cơ cấu sở hữu & điều hành'; Detail = 'Danh sách cổ đông/thành viên góp vốn >= 25%, người điều hành, kiểm soát và các công ty cùng tập đoàn.' },
    @{ Field = 'Bảng kê giao dịch phát sinh'; Detail = 'Doanh thu, chi phí mua bán hàng hóa, dịch vụ, tiền bản quyền, lãi vay phát sinh với từng bên liên kết.' },
    @{ Field = 'Hợp đồng vay & chi phí lãi vay'; Detail = 'Tổng chi phí lãi vay phát sinh (gồm vay ngân hàng và vay bên liên kết) và lãi tiền gửi, lãi cho vay trong năm.' },
    @{ Field = 'Báo cáo KQKD & Khấu hao'; Detail = 'Lợi nhuận thuần từ hoạt động kinh doanh, chi phí lãi vay thuần và chi phí khấu hao TSCĐ để tính EBITDA.' }
)
$Checklist = @(
    'Báo cáo rà soát quan hệ liên kết chuẩn Nghị định 20/2025/NĐ-CP.',
    'Bảng tính EBITDA, trần 30% lãi vay và bảng theo dõi lãi vay chuyển tiếp 5 năm.',
    'Phụ lục I GDLK (và Phụ lục II, III, IV hoặc Hồ sơ xác định giá nếu vượt ngưỡng miễn).',
    'Đối chiếu khớp số liệu lãi vay bị loại giữa Phụ lục GDLK và Chỉ tiêu B4 trên 03/TNDN.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kiểm soát Giao dịch liên kết và giới hạn lãi vay EBITDA (NĐ 132 & NĐ 20/2025)'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
