<#
.SYNOPSIS
  Creates a beginner-friendly asset folder tree and downloads or opens top CC0 packs.

.DESCRIPTION
  awesome-blender-starter-suite helper.
  - Creates recommended folders under .\assets (or -Root)
  - Downloads packs that expose stable direct ZIP URLs when possible
  - Opens browser pages for packs that require manual download (Kenney, Quaternius, etc.)
  Always verify licenses on the source page before commercial shipping.

.EXAMPLE
  .\download_assets.ps1
  .\download_assets.ps1 -Root "D:\art\blender_assets" -OpenManualLinks
#>

[CmdletBinding()]
param(
    [string]$Root = (Join-Path $PSScriptRoot "assets"),
    [switch]$OpenManualLinks,
    [switch]$SkipDownload
)

$ErrorActionPreference = "Stop"

function Ensure-Dir([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path | Out-Null
        Write-Host "Created: $Path"
    }
}

function Get-File([string]$Url, [string]$OutFile) {
    Write-Host "Downloading:`n  $Url`n-> $OutFile"
    Invoke-WebRequest -Uri $Url -OutFile $OutFile -UseBasicParsing
}

Write-Host "=== Awesome Blender Starter Suite — asset bootstrap ==="
Write-Host "Root: $Root"

$dirs = @(
    "$Root\models",
    "$Root\textures",
    "$Root\hdris",
    "$Root\kits\kenney",
    "$Root\kits\quaternius",
    "$Root\kits\kaykit",
    "$Root\exports\gltf",
    "$Root\exports\fbx",
    "$Root\exports\openpose",
    "$Root\exports\depth",
    "$Root\refs",
    "$Root\scripts"
)

foreach ($d in $dirs) { Ensure-Dir $d }

# Packs with reasonably stable direct downloads (may change — check source if 404)
$directDownloads = @(
    @{
        Name   = "Poly Haven sample — Studio Small 09 HDRI (1k)"
        Url    = "https://dl.polyhaven.org/file/ph-assets/HDRIs/hdr/1k/studio_small_09_1k.hdr"
        Out    = Join-Path $Root "hdris\studio_small_09_1k.hdr"
        Note   = "CC0 — more at https://polyhaven.com/hdris"
    }
)

if (-not $SkipDownload) {
    foreach ($item in $directDownloads) {
        try {
            if (Test-Path -LiteralPath $item.Out) {
                Write-Host "Exists, skip: $($item.Out)"
            }
            else {
                Get-File -Url $item.Url -OutFile $item.Out
                Write-Host "OK: $($item.Name) — $($item.Note)"
            }
        }
        catch {
            Write-Warning "Failed: $($item.Name). Open the source site manually. $_"
        }
    }
}

$manualLinks = @(
    @{ Name = "Poly Haven (HDRIs, textures, models — CC0)"; Url = "https://polyhaven.com/" },
    @{ Name = "ambientCG (PBR materials — CC0)"; Url = "https://ambientcg.com/" },
    @{ Name = "Kenney Assets (CC0 game kits)"; Url = "https://kenney.nl/assets" },
    @{ Name = "Quaternius (CC0 low-poly)"; Url = "https://quaternius.com/" },
    @{ Name = "KayKit free packs"; Url = "https://kaylousberg.com/" },
    @{ Name = "OpenGameArt (filter CC0)"; Url = "https://opengameart.org/" },
    @{ Name = "itch.io CC0 assets"; Url = "https://itch.io/game-assets/free/tag-cc0" },
    @{ Name = "CC0 Textures / Poly Haven textures"; Url = "https://polyhaven.com/textures" }
)

$linksFile = Join-Path $Root "DOWNLOAD_LINKS.md"
$md = @("# Manual download links", "", "Created by download_assets.ps1", "")
foreach ($l in $manualLinks) {
    $md += "- [$($l.Name)]($($l.Url))"
}
$md += ""
$md += "## Suggested next steps"
$md += "1. Drop ZIPs into the matching ``kits/`` or ``textures/`` folders."
$md += "2. Prefer glTF/GLB exports for Godot + Unity + ComfyUI ref pipelines."
$md += "3. Keep originals; export optimized copies into ``exports/``."
$md -join "`n" | Set-Content -Path $linksFile -Encoding UTF8
Write-Host "Wrote: $linksFile"

if ($OpenManualLinks) {
    foreach ($l in $manualLinks) {
        Start-Process $l.Url
    }
}

Write-Host ""
Write-Host "Done. Folder tree ready. Open DOWNLOAD_LINKS.md for pack pages."
Write-Host "Tip: re-run with -OpenManualLinks to open all pack sites in your browser."
