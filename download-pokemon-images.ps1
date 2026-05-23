$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$HtmlPath = Join-Path $Root "pokemon-education-game.html"
$OutputDir = Join-Path $Root "assets\pokemon\official-artwork"
$UiDir = Join-Path $Root "assets\ui"
$BaseUrl = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork"

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null
New-Item -ItemType Directory -Force -Path $UiDir | Out-Null

$html = Get-Content -LiteralPath $HtmlPath -Raw -Encoding UTF8
$ids = [regex]::Matches($html, "\{\s*id:\s*(\d+),\s*name:") |
  ForEach-Object { [int]$_.Groups[1].Value } |
  Sort-Object -Unique

$total = $ids.Count
$index = 0

foreach ($id in $ids) {
  $index += 1
  $target = Join-Path $OutputDir "$id.png"
  if (Test-Path -LiteralPath $target) {
    Write-Host "[$index/$total] 已存在 $id.png"
    continue
  }

  $url = "$BaseUrl/$id.png"
  Write-Host "[$index/$total] 下载 $id.png"
  try {
    Invoke-WebRequest -Uri $url -OutFile $target -UseBasicParsing
  } catch {
    Write-Warning "下载失败：$id.png $($_.Exception.Message)"
  }
}

$uiAssets = @(
  @{
    Name = "poke-ball.png"
    Url = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/items/poke-ball.png"
  },
  @{
    Name = "master-ball.png"
    Url = "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/items/master-ball.png"
  },
  @{
    Name = "professor-oak.png"
    Url = "https://archives.bulbagarden.net/media/upload/3/30/FireRed_LeafGreen_Professor_Oak.png"
  },
  @{
    Name = "team-rocket.png"
    Url = "https://archives.bulbagarden.net/media/upload/b/b6/Jessie_and_James.png"
  },
  @{
    Name = "jessie.png"
    Url = "https://static.wikia.nocookie.net/pokemon/images/1/17/Jessie_anime.png/revision/latest?cb=20231121162049"
  },
  @{
    Name = "james.png"
    Url = "https://static.wikia.nocookie.net/pokemon/images/b/be/James_anime.png/revision/latest?cb=20231121162048"
  }
)

foreach ($asset in $uiAssets) {
  $target = Join-Path $UiDir $asset.Name
  if (Test-Path -LiteralPath $target) {
    Write-Host "UI 已存在 $($asset.Name)"
    continue
  }

  Write-Host "UI 下载 $($asset.Name)"
  try {
    Invoke-WebRequest -Uri $asset.Url -OutFile $target -UseBasicParsing
  } catch {
    Write-Warning "下载失败：$($asset.Name) $($_.Exception.Message)"
  }
}

Write-Host "完成：图片目录 $OutputDir"
Write-Host "完成：界面图片目录 $UiDir"
