<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-pharma-gdp-storage-coldchain.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-pharma-gdp-storage-coldchain'
)

$ErrorActionPreference = 'Stop'
$SkillId = '360'
$SkillSlug = 'hpe-pharma-gdp-storage-coldchain'
$RepoUrl = 'https://github.com/vbc-official/hpe-pharma-gdp-storage-coldchain.git'

$RequiredInputs = @(
    @{ Field = 'Thông số mặt bằng & Thiết bị kho'; Detail = 'Diện tích kho, sơ đồ giá kệ, hệ thống điều hòa, kho lạnh (nếu có), máy phát điện dự phòng và thiết bị theo dõi nhiệt độ tự động.' },
    @{ Field = 'Danh mục thuốc phân phối'; Detail = 'Nhóm thuốc bảo quản điều kiện thường (<= 30 độ C), thuốc bảo quản mát (8-15 độ C) hay bảo quản lạnh (2-8 độ C).' },
    @{ Field = 'Hệ thống vận chuyển'; Detail = 'Xe tải lạnh, thùng lạnh/gel lạnh (Cold box), thiết bị ghi nhiệt độ hành trình (Data Logger) trong quá trình giao nhận.' },
    @{ Field = 'Nhân sự phụ trách kho & QA'; Detail = 'Chứng chỉ hành nghề dược của người phụ trách chuyên môn và phân công thủ kho, nhân viên kiểm soát chất lượng.' }
)
$Checklist = @(
    'Sơ đồ phân khu kho GDP chuẩn hóa và Đề cương/Báo cáo Đánh giá phân bố nhiệt độ (Temperature Mapping).',
    'Bộ SOP vận hành kho GDP/GSP đầy đủ (tối thiểu 12 quy trình từ nhập, bảo quản, FEFO, thu hồi đến xử lý sự cố nhiệt độ).',
    'Quy trình đóng gói và giám sát Dây chuyền lạnh (2-8 độ C) kèm biểu mẫu bàn giao Data Logger.',
    'Bảng kiểm tự thanh tra GDP theo Thông tư 03/2018/TT-BYT và kế hoạch hiệu chuẩn thiết bị hàng năm.'
)

$WorkflowSteps = @(
    @{ Step = 'Bố trí phân khu kho GDP và kiểm soát môi trường bảo quản'; Actions = @('Phân tách rõ ràng các khu vực: Tiếp nhận, Biệt trữ chờ kiểm nhập, Bảo quản đạt chuẩn, Hàng chờ xuất, Hàng trả về/Thu hồi/Biệt trữ hủy (có khóa/biển báo).', 'Thiết lập hệ thống kiểm soát côn trùng, mối mọt định kỳ và đảm bảo khoảng cách an toàn giữa hàng hóa với tường, sàn (pallet) và trần kho.') },
    @{ Step = 'Thực hiện Đánh giá phân bố nhiệt độ (Temperature Mapping)'; Actions = @('Đặt các đầu dò nhiệt ẩm kế tự ghi (Data Logger đã hiệu chuẩn) tại các vị trí trọng yếu (góc cao, góc thấp, gần cửa, gần dàn lạnh) liên tục trong tối thiểu 7 ngày vào mùa nóng/cao điểm.', 'Xác định điểm nóng nhất (Hot spot) và điểm lạnh nhất (Cold spot) để đặt cảm biến giám sát thường xuyên và lắp đặt hệ thống cảnh báo vượt ngưỡng qua SMS/Email.') },
    @{ Step = 'Kiểm soát Dây chuyền lạnh (Cold Chain 2-8 độ C)'; Actions = @('Thẩm định quy trình đóng gói thùng lạnh (Validation of Cold Box) với số lượng gel đá khô/gel nước phù hợp cho thời gian vận chuyển tối đa (ví dụ 24h hoặc 48h).', 'Gắn thiết bị ghi nhiệt độ liên tục (Data Logger) trong mỗi kiện hàng lạnh hoặc xe lạnh; kiểm tra biểu đồ nhiệt độ ngay khi bàn giao cho khách hàng.') },
    @{ Step = 'Chuẩn hóa bộ SOP GDP và hệ thống truy xuất nguồn gốc'; Actions = @('Ban hành bộ SOP GDP đầy đủ: Nhập hàng và kiểm tra cảm quan/hồ sơ lô, Nguyên tắc xuất kho FEFO/FIFO, Xử lý thuốc bị trả về/thu hồi, Bảo trì hiệu chuẩn thiết bị, Xử lý mất điện/sự cố nhiệt độ.', 'Đảm bảo phần mềm quản lý kho ghi nhận chính xác số lô, hạn dùng, xuất đúng theo FEFO và kết nối liên thông dữ liệu Dược quốc gia.') },
    @{ Step = 'Kiểm tra tính toàn vẹn dữ liệu và Tự thanh tra định kỳ'; Actions = @('Thực hiện sao lưu dữ liệu nhiệt độ tự động hàng tuần/tháng, lập báo cáo điều tra sai lệch (Deviation Report) mỗi khi nhiệt độ vượt ngưỡng cài đặt.', 'Tổ chức tự thanh tra (Self-Inspection) ít nhất 1 lần/năm và đào tạo lại SOP GDP cho toàn bộ nhân viên kho, tài xế giao hàng.') }
)
$Rules = @(
    'Ngưỡng nhiệt độ bảo quản chuẩn: Điều kiện thường (15 - 30 độ C, độ ẩm <= 75%); Bảo quản mát (8 - 15 độ C); Bảo quản lạnh (2 - 8 độ C, tuyệt đối không để đông băng với vắc xin/sinh phẩm).',
    'Nguyên tắc xuất kho bắt buộc: FEFO (First Expired, First Out - Hết hạn trước xuất trước) kết hợp FIFO cho cùng lô/hạn dùng.',
    'Quy tắc xử lý sự cố nhiệt độ (Temperature Excursion): Cô lập ngay lô thuốc bị ảnh hưởng vào khu biệt trữ -> Đánh giá thời gian và mức độ vượt ngưỡng -> Tham vấn nhà sản xuất về độ ổn định trước khi quyết định xuất bán hay hủy.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Vận hành kho bảo quản thuốc đạt chuẩn GDP và theo dõi dây chuyền lạnh'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
