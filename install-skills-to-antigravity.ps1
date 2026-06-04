<#
.SYNOPSIS
    Install skills from cloned claude-skills repo into Antigravity skills folder.

.DESCRIPTION
    Maps each source domain folder to the correct Antigravity category subfolder,
    then copies each skill's folder (containing SKILL.md) into the right place.
    Skips non-skill files (.zip, .md docs, etc.) and folders without a SKILL.md.

.USAGE
    # Dry run (preview only, no files copied):
    .\install-skills-to-antigravity.ps1 -DryRun

    # Install for real:
    .\install-skills-to-antigravity.ps1

    # Force overwrite existing skills:
    .\install-skills-to-antigravity.ps1 -Force
#>

param(
    [switch]$DryRun,
    [switch]$Force,
    [switch]$Verbose
)

# ─── CONFIG ───────────────────────────────────────────────────────────────────
$RepoRoot   = "D:\Claude Skills\claude-skills"
$TargetRoot = "C:\Users\Aabdul Aaly\.gemini\antigravity\skills"

# Map: source top-level folder → Antigravity category subfolder
$DomainMap = @{
    "engineering-team" = "engineering"       # Core engineering (32 skills)
    "engineering"      = "engineering"       # POWERFUL tier (40 skills) — same category
    "marketing-skill"  = "marketing"         # Marketing (44 skills)
    "product-team"     = "product-management"# Product (13 skills)
    "project-management"= "project-management" # PM (9 skills)
    "c-level-advisor"  = "leadership"        # C-Level Advisory (28 skills)
    "business-growth"  = "sales"             # Business & Growth (5 skills)
    "finance"          = "sales"             # Finance (3 skills)
    "ra-qm-team"       = "legal"             # Regulatory & QM (14 skills)
}

# Source subfolders that contain the actual skills (not the domain root itself)
# For most domains the skills are directly in <domain>/
# For marketing-skill and engineering-team/engineering they're in <domain>/skills/
$SkillsSubdir = @{
    "marketing-skill"  = "skills"            # marketing-skill/skills/<skill-name>/
    "engineering"      = "skills"            # engineering/skills/<skill-name>/
    "engineering-team" = "skills"            # engineering-team/skills/<skill-name>/
}

# ─── HELPERS ──────────────────────────────────────────────────────────────────
$Green  = [char]27 + "[92m"
$Yellow = [char]27 + "[93m"
$Red    = [char]27 + "[91m"
$Cyan   = [char]27 + "[96m"
$Reset  = [char]27 + "[0m"

function Write-Ok   { param($msg) Write-Host "${Green}[OK]${Reset}   $msg" }
function Write-Skip { param($msg) Write-Host "${Yellow}[SKIP]${Reset} $msg" }
function Write-Err  { param($msg) Write-Host "${Red}[ERR]${Reset}  $msg" }
function Write-Info { param($msg) Write-Host "${Cyan}[INFO]${Reset} $msg" }

# ─── MAIN ─────────────────────────────────────────────────────────────────────
Write-Info "Source repo : $RepoRoot"
Write-Info "Target root : $TargetRoot"
if ($DryRun) { Write-Host "${Yellow}--- DRY RUN MODE — no files will be copied ---${Reset}" }
Write-Host ""

$TotalCopied  = 0
$TotalSkipped = 0
$TotalErrors  = 0

foreach ($domain in $DomainMap.Keys) {
    $sourceDomainDir = Join-Path $RepoRoot $domain
    $targetCategory  = $DomainMap[$domain]
    $targetCatDir    = Join-Path $TargetRoot $targetCategory

    if (-not (Test-Path $sourceDomainDir)) {
        Write-Skip "Domain folder not found: $domain"
        continue
    }

    # Determine where the actual skill folders are
    if ($SkillsSubdir.ContainsKey($domain)) {
        $skillsDir = Join-Path $sourceDomainDir $SkillsSubdir[$domain]
    } else {
        $skillsDir = $sourceDomainDir
    }

    if (-not (Test-Path $skillsDir)) {
        Write-Skip "Skills subdir not found: $skillsDir"
        continue
    }

    Write-Info "Processing [$domain] → [$targetCategory]"

    # Get all direct child directories that contain a SKILL.md
    $skillFolders = Get-ChildItem -Path $skillsDir -Directory | Where-Object {
        Test-Path (Join-Path $_.FullName "SKILL.md")
    }

    if ($skillFolders.Count -eq 0) {
        Write-Skip "  No skill folders with SKILL.md found in $skillsDir"
        continue
    }

    foreach ($skillFolder in $skillFolders) {
        $skillName   = $skillFolder.Name
        $destination = Join-Path $targetCatDir $skillName

        if (Test-Path $destination) {
            if (-not $Force) {
                Write-Skip "  $skillName (already exists — use -Force to overwrite)"
                $TotalSkipped++
                continue
            } else {
                if (-not $DryRun) { Remove-Item -Recurse -Force $destination }
                Write-Info "  $skillName (overwriting)"
            }
        }

        if ($DryRun) {
            Write-Ok "  [DRY] Would copy: $skillName → $targetCategory\"
        } else {
            try {
                New-Item -ItemType Directory -Path $targetCatDir -Force | Out-Null
                Copy-Item -Recurse -Path $skillFolder.FullName -Destination $destination
                Write-Ok "  $skillName → $targetCategory\"
                $TotalCopied++
            } catch {
                Write-Err "  Failed to copy ${skillName}: $_"
                $TotalErrors++
            }
        }
    }
}

Write-Host ""
Write-Host "═══════════════════════════════════════"
Write-Host " Copied : ${Green}$TotalCopied${Reset}"
Write-Host " Skipped: ${Yellow}$TotalSkipped${Reset}"
Write-Host " Errors : ${Red}$TotalErrors${Reset}"
Write-Host "═══════════════════════════════════════"

if ($DryRun) {
    Write-Host "${Yellow}Dry run complete. Run without -DryRun to apply changes.${Reset}"
} else {
    Write-Host "${Green}Done! Skills installed to: $TargetRoot${Reset}"
}
