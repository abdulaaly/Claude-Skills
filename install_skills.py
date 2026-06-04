"""
Install skills from cloned claude-skills repo into Antigravity skills folder.

Usage:
    python install_skills.py              # install all
    python install_skills.py --dry-run   # preview only
    python install_skills.py --force     # overwrite existing
"""

import argparse
import shutil
import pathlib
import sys

# ── CONFIG ────────────────────────────────────────────────────────────────────
REPO_ROOT   = pathlib.Path(r"D:\Claude Skills\claude-skills")
TARGET_ROOT = pathlib.Path(r"C:\Users\Aabdul Aaly\.gemini\antigravity\skills")

# Every domain has a skills/ subfolder containing the actual skill directories.
# Map: (domain folder, skills subfolder) → Antigravity category
DOMAIN_MAP = [
    ("engineering-team",  "skills",  "engineering"),
    ("engineering",       "skills",  "engineering"),
    ("marketing-skill",   "skills",  "marketing"),
    ("product-team",      "skills",  "product-management"),
    ("project-management","skills",  "project-management"),
    ("c-level-advisor",   "skills",  "leadership"),
    ("c-level-advisor/c-level-agents", "skills", "leadership"),  # nested
    ("business-growth",   "skills",  "sales"),
    ("finance",           "skills",  "sales"),
    ("ra-qm-team",        "skills",  "legal"),
]

# ── HELPERS ───────────────────────────────────────────────────────────────────
G = "\033[92m"; Y = "\033[93m"; R = "\033[91m"; C = "\033[96m"; X = "\033[0m"

def ok(m):   print(f"{G}[OK]{X}    {m}")
def skip(m): print(f"{Y}[SKIP]{X}  {m}")
def err(m):  print(f"{R}[ERR]{X}   {m}")
def info(m): print(f"{C}[INFO]{X}  {m}")

# ── MAIN ──────────────────────────────────────────────────────────────────────
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", "-n", action="store_true")
    ap.add_argument("--force",   "-f", action="store_true")
    args = ap.parse_args()

    info(f"Source : {REPO_ROOT}")
    info(f"Target : {TARGET_ROOT}")
    if args.dry_run:
        print(f"{Y}--- DRY RUN — no files will be copied ---{X}\n")

    copied = skipped = errors = 0

    for domain_path, sub, category in DOMAIN_MAP:
        skills_dir = REPO_ROOT / domain_path / sub
        target_cat = TARGET_ROOT / category

        if not skills_dir.exists():
            skip(f"Not found: {skills_dir.relative_to(REPO_ROOT)}")
            continue

        # Find all direct children that have a SKILL.md
        skill_folders = [
            d for d in skills_dir.iterdir()
            if d.is_dir() and (d / "SKILL.md").exists()
        ]

        if not skill_folders:
            skip(f"No skills in: {skills_dir.relative_to(REPO_ROOT)}")
            continue

        info(f"[{domain_path}] -> [{category}] ({len(skill_folders)} skills)")

        for sf in sorted(skill_folders):
            name = sf.name
            dest = target_cat / name

            if dest.exists():
                if not args.force:
                    skip(f"  {name} (exists, use --force to overwrite)")
                    skipped += 1
                    continue
                if not args.dry_run:
                    shutil.rmtree(dest)

            if args.dry_run:
                ok(f"  [DRY] {name} -> {category}/")
                copied += 1
            else:
                try:
                    target_cat.mkdir(parents=True, exist_ok=True)
                    shutil.copytree(sf, dest)
                    ok(f"  {name} → {category}/")
                    copied += 1
                except Exception as e:
                    err(f"  {name}: {e}")
                    errors += 1

    print(f"\n{'═'*45}")
    print(f" Copied : {G}{copied}{X}")
    print(f" Skipped: {Y}{skipped}{X}")
    print(f" Errors : {R}{errors}{X}")
    print(f"{'═'*45}")

    if args.dry_run:
        print(f"{Y}Dry run done. Run without --dry-run to apply.{X}")
    else:
        print(f"{G}Done! Skills at: {TARGET_ROOT}{X}")

if __name__ == "__main__":
    main()
