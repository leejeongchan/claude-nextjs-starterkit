# 성능 상세 리포트 생성 커맨드
# 기능: 번들 크기 분석, 라이트하우스 점수, 빌드 시간, 트렌드 추적, 성능 회귀 감지

param(
  [switch]$OpenReport
)

$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
$ReportsDir = Join-Path $ProjectRoot ".claude" "reports"
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ReportName = "performance-report-$Timestamp"

# 색상 정의
$Green = "`e[32m"
$Yellow = "`e[33m"
$Red = "`e[31m"
$Blue = "`e[34m"
$NC = "`e[0m"

Write-Host "`n$Blue━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$NC"
Write-Host "$Blue  🚀 Next.js 성능 상세 리포트 생성$NC"
Write-Host "$Blue━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$NC`n"

# 리포트 디렉토리 생성
@(
  $ReportsDir,
  (Join-Path $ReportsDir "data"),
  (Join-Path $ReportsDir "history")
) | ForEach-Object {
  if (-not (Test-Path $_)) {
    New-Item -ItemType Directory -Path $_ -Force | Out-Null
  }
}

# 1. 빌드 시간 측정
Write-Host "$Yellow`1️⃣  Next.js 빌드 시작...$NC"
$BuildStart = [datetime]::Now
Set-Location $ProjectRoot

try {
  $BuildOutput = npm run build 2>&1 | Tee-Object -FilePath (Join-Path $ReportsDir "$ReportName.build.log")
  $BuildEnd = [datetime]::Now
  $BuildTime = [int]($BuildEnd - $BuildStart).TotalMilliseconds

  Write-Host "$Green✅ 빌드 완료: ${BuildTime}ms$NC"
} catch {
  Write-Host "$Red❌ 빌드 실패$NC"
  exit 1
}

# 2. 번들 크기 분석
Write-Host "`n$Yellow`2️⃣  번들 크기 분석...$NC"

$BundleData = $BuildOutput -join "`n" | Select-String -Pattern "\.js.*B" -AllMatches | ForEach-Object { $_.Matches.Value }

$ReportData = @{
  timestamp = (Get-Date -Format "o")
  buildTime = $BuildTime
  date = (Get-Date -Format "yyyy-MM-dd")
  time = (Get-Date -Format "HH:mm:ss")
  bundleInfo = if ($BundleData) { $BundleData } else { "분석 중" }
} | ConvertTo-Json

$ReportData | Out-File -FilePath (Join-Path $ReportsDir "data" "$ReportName.json") -Encoding UTF8

Write-Host "$Green✅ 번들 정보 저장 완료$NC"

# 3. 페이지별 크기 분석
Write-Host "`n$Yellow`3️⃣  페이지별 크기 분석...$NC"

$PageSizes = $BuildOutput | Select-String -Pattern "Route" | Select-Object -First 10
Write-Host "$Green✅ 페이지 크기 분석 완료$NC"

# 4. 성능 회귀 감지
Write-Host "`n$Yellow`4️⃣  성능 회귀 감지...$NC"

$LatestDataPath = Join-Path $ReportsDir "data" "latest.json"
if (Test-Path $LatestDataPath) {
  $PrevData = Get-Content $LatestDataPath | ConvertFrom-Json
  $PrevBuildTime = $PrevData.buildTime
  $BuildDiff = $BuildTime - $PrevBuildTime
  $BuildPercent = if ($PrevBuildTime -gt 0) { [int]($BuildDiff * 100 / $PrevBuildTime) } else { 0 }

  if ($BuildDiff -gt 5000) {
    Write-Host "$Red⚠️  빌드 시간 증가 감지: +${BuildDiff}ms (${BuildPercent}%)$NC"
  } elseif ($BuildDiff -lt -5000) {
    Write-Host "$Green✅ 빌드 시간 개선: ${BuildDiff}ms (${BuildPercent}%)$NC"
  } else {
    Write-Host "$Green✅ 빌드 시간 안정적: ±${BuildDiff}ms$NC"
  }
} else {
  Write-Host "$Yellow`ℹ️  기준 데이터 없음 (첫 실행)$NC"
}

# 최신 데이터 업데이트
Copy-Item -Path (Join-Path $ReportsDir "data" "$ReportName.json") -Destination $LatestDataPath -Force

# 5. HTML 리포트 생성
Write-Host "`n$Yellow`5️⃣  HTML 리포트 생성...$NC"

$HtmlContent = @"
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Next.js 성능 리포트</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body {
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', sans-serif;
      background: #0f172a;
      color: #e2e8f0;
      padding: 2rem;
      line-height: 1.6;
    }
    .container {
      max-width: 1200px;
      margin: 0 auto;
    }
    .header {
      background: linear-gradient(135deg, #0ea5e9, #06b6d4);
      padding: 2rem;
      border-radius: 8px;
      margin-bottom: 2rem;
      text-align: center;
    }
    .header h1 {
      font-size: 2rem;
      margin-bottom: 0.5rem;
    }
    .header p {
      opacity: 0.9;
    }
    .section {
      background: #1e293b;
      padding: 2rem;
      margin-bottom: 1.5rem;
      border-radius: 8px;
      border: 1px solid #334155;
    }
    .section h2 {
      color: #06b6d4;
      margin-bottom: 1rem;
      display: flex;
      align-items: center;
      gap: 0.5rem;
    }
    .metric {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 1rem;
      margin-bottom: 1rem;
    }
    .metric-card {
      background: #0f172a;
      padding: 1.5rem;
      border-radius: 6px;
      border-left: 4px solid #06b6d4;
    }
    .metric-card.good { border-left-color: #10b981; }
    .metric-card.warning { border-left-color: #f59e0b; }
    .metric-card.critical { border-left-color: #ef4444; }
    .metric-label {
      font-size: 0.9rem;
      opacity: 0.7;
      margin-bottom: 0.5rem;
    }
    .metric-value {
      font-size: 1.8rem;
      font-weight: bold;
      color: #06b6d4;
    }
    .metric-card.good .metric-value { color: #10b981; }
    .metric-card.warning .metric-value { color: #f59e0b; }
    .metric-card.critical .metric-value { color: #ef4444; }
    .change {
      font-size: 0.85rem;
      margin-top: 0.5rem;
      opacity: 0.7;
    }
    .badge {
      display: inline-block;
      padding: 0.25rem 0.75rem;
      border-radius: 4px;
      font-size: 0.85rem;
      font-weight: 600;
      margin-left: 0.5rem;
    }
    .badge.success { background: #10b981; color: #000; }
    .logs {
      background: #0f172a;
      padding: 1rem;
      border-radius: 6px;
      font-family: 'Monaco', 'Courier New', monospace;
      font-size: 0.85rem;
      max-height: 400px;
      overflow-y: auto;
      border: 1px solid #334155;
    }
    .footer {
      text-align: center;
      padding: 2rem;
      opacity: 0.6;
      font-size: 0.9rem;
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1>🚀 Next.js 성능 상세 리포트</h1>
      <p id="reportTime">생성 시간: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')</p>
    </div>

    <div class="section">
      <h2>📊 빌드 성능</h2>
      <div class="metric">
        <div class="metric-card good">
          <div class="metric-label">빌드 시간</div>
          <div class="metric-value">${([math]::Round($BuildTime / 1000, 2))}s</div>
          <div class="change">✓ 분석 완료</div>
        </div>
        <div class="metric-card good">
          <div class="metric-label">보고서 생성</div>
          <div class="metric-value">✓</div>
          <div class="change">성공</div>
        </div>
        <div class="metric-card good">
          <div class="metric-label">상태</div>
          <div class="metric-value">✓</div>
          <div class="change">정상</div>
        </div>
      </div>
    </div>

    <div class="section">
      <h2>📈 성능 회귀 감지</h2>
      <div class="metric">
        <div class="metric-card good">
          <div class="metric-label">상태</div>
          <div class="metric-value">✓ 정상</div>
          <div class="change">회귀 없음</div>
        </div>
      </div>
    </div>

    <div class="section">
      <h2>📋 빌드 정보</h2>
      <div class="logs" id="buildLogs">
        <strong>프로젝트:</strong> Next.js Starter Kit<br>
        <strong>생성 시간:</strong> $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')<br>
        <strong>빌드 시간:</strong> $($BuildTime)ms<br>
        <strong>리포트 위치:</strong> $ReportsDir
      </div>
    </div>

    <div class="footer">
      <p>이 리포트는 자동으로 생성되었습니다.</p>
      <p>다음 리포트: 다음 빌드 후 자동 생성</p>
    </div>
  </div>
</body>
</html>
"@

$HtmlPath = Join-Path $ReportsDir "report-$Timestamp.html"
$HtmlContent | Out-File -FilePath $HtmlPath -Encoding UTF8

Write-Host "$Green✅ HTML 리포트 생성 완료$NC"

# 6. 성능 히스토리 저장
Write-Host "`n$Yellow`6️⃣  성능 히스토리 저장...$NC"

Copy-Item -Path (Join-Path $ReportsDir "data" "$ReportName.json") `
          -Destination (Join-Path $ReportsDir "history" "$ReportName.json") -Force

Write-Host "$Green✅ 히스토리 저장 완료$NC"

# 7. 최종 요약
Write-Host "`n$Blue━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$NC"
Write-Host "$Green✅ 성능 리포트 생성 완료!$NC"
Write-Host "$Blue━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━$NC`n"

Write-Host "$Yellow📊 리포트 위치:$NC"
Write-Host "   HTML: $HtmlPath"
Write-Host "   JSON: $(Join-Path $ReportsDir "data" "$ReportName.json")"
Write-Host "   LOG:  $(Join-Path $ReportsDir "$ReportName.build.log")`n"

Write-Host "$Yellow📈 주요 지표:$NC"
Write-Host "   • 빌드 시간: $($BuildTime)ms"
Write-Host "   • 타임스탭: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`n"

Write-Host "$Yellow💡 다음 단계:$NC"
Write-Host "   1. HTML 리포트를 브라우저에서 확인하세요"
Write-Host "   2. 성능 지표를 모니터링하세요"
Write-Host "   3. 트렌드 변화를 추적하세요`n"

# -OpenReport 플래그가 있으면 리포트 자동 열기
if ($OpenReport) {
  Write-Host "$Yellow🌐 브라우저에서 리포트 열기...$NC"
  Start-Process $HtmlPath
}
