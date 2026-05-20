#!/bin/bash
# install-deps.sh — Install dependencies for Fullstack Design Studio
# Usage: bash install-deps.sh [--matt-only] [--check]

set -e

SKILLS_DIR="$HOME/.workbuddy/skills"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# --- Parse flags ---
MATT_ONLY=false
CHECK_ONLY=false
for arg in "$@"; do
  case "$arg" in
    --matt-only)  MATT_ONLY=true ;;
    --check)      CHECK_ONLY=true ;;
  esac
done

# --- Helper functions ---
check_dep() {
  local name="$1" path="$2"
  if [ -f "$path" ]; then
    echo -e "  ${GREEN}✓${NC} $name"
    return 0
  else
    echo -e "  ${RED}✗${NC} $name"
    return 1
  fi
}

mkdir_safe() {
  mkdir -p "$1" 2>/dev/null
}

download() {
  local url="$1" dest="$2"
  curl -sL "$url" -o "$dest"
}

echo ""
echo "========================================="
echo "  Fullstack Design Studio — Dependency Installer"
echo "========================================="
echo ""

MISSING=0

# --- Check mode ---
if [ "$CHECK_ONLY" = true ]; then
  echo "Checking dependencies..."
  echo ""
  check_dep "ui-ux-pro-max"          "$SKILLS_DIR/ui-ux-pro-max/SKILL.md" || MISSING=$((MISSING + 1))
  check_dep "frontend-design"        "$SKILLS_DIR/frontend-design/SKILL.md" || MISSING=$((MISSING + 1))
  check_dep "Matt Pocock Skills"     "$SKILLS_DIR/grill-me/SKILL.md" || MISSING=$((MISSING + 1))
  echo ""
  if [ $MISSING -eq 0 ]; then
    echo -e "${GREEN}All dependencies installed!${NC}"
  else
    echo -e "${YELLOW}$MISSING dependency(ies) missing. Run without --check to install.${NC}"
  fi
  exit 0
fi

# --- Install ui-ux-pro-max ---
install_ui_ux() {
  echo -e "${YELLOW}Installing ui-ux-pro-max...${NC}"
  if [ -f "$SKILLS_DIR/ui-ux-pro-max/SKILL.md" ]; then
    echo -e "  ${GREEN}Already installed, skipping.${NC}"
    return
  fi

  # Try CLI method first
  if command -v npx &> /dev/null; then
    echo "  Using uipro-cli..."
    TMPDIR=$(mktemp -d)
    cd "$TMPDIR"
    NODE_OPTIONS="" npx uipro-cli init --ai codebuddy 2>/dev/null && \
      cp -r .codebuddy/skills/ui-ux-pro-max "$SKILLS_DIR/ui-ux-pro-max" && \
      rm -rf "$TMPDIR" "$PWD/.codebuddy" || {
      rm -rf "$TMPDIR" "$PWD/.codebuddy"
      echo "  CLI failed, falling back to direct download..."
      install_ui_ux_manual
      return
    }
    echo -e "  ${GREEN}✓ ui-ux-pro-max installed${NC}"
  else
    install_ui_ux_manual
  fi
}

install_ui_ux_manual() {
  mkdir_safe "$SKILLS_DIR/ui-ux-pro-max/scripts"
  mkdir_safe "$SKILLS_DIR/ui-ux-pro-max/data"

  # Download SKILL.md
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/SKILL.md" \
    "$SKILLS_DIR/ui-ux-pro-max/SKILL.md"

  # Download scripts
  for script in search.py core.py design_system.py __init__.py; do
    download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/scripts/$script" \
      "$SKILLS_DIR/ui-ux-pro-max/scripts/$script"
  done

  # Download data files
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/styles.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/styles.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/colors.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/colors.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/typography.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/typography.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/ux-guidelines.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/ux-guidelines.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/charts.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/charts.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/products.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/products.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/icons.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/icons.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/landing.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/landing.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/web-interface.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/web-interface.csv"
  download "https://raw.githubusercontent.com/nextlevelbuilder/ui-ux-pro-max-skill/main/src/ui-ux-pro-max/data/react-performance.csv" \
    "$SKILLS_DIR/ui-ux-pro-max/data/react-performance.csv"

  echo -e "  ${GREEN}✓ ui-ux-pro-max installed (manual)${NC}"
}

# --- Install frontend-design ---
install_frontend_design() {
  echo -e "${YELLOW}Installing frontend-design (Anthropic)...${NC}"
  if [ -f "$SKILLS_DIR/frontend-design/SKILL.md" ]; then
    echo -e "  ${GREEN}Already installed, skipping.${NC}"
    return
  fi
  mkdir_safe "$SKILLS_DIR/frontend-design"
  download "https://raw.githubusercontent.com/anthropics/claude-code/main/plugins/frontend-design/skills/frontend-design/SKILL.md" \
    "$SKILLS_DIR/frontend-design/SKILL.md"
  download "https://raw.githubusercontent.com/anthropics/claude-code/main/plugins/frontend-design/skills/frontend-design/LICENSE.txt" \
    "$SKILLS_DIR/frontend-design/LICENSE.txt"
  echo -e "  ${GREEN}✓ frontend-design installed${NC}"
}

# --- Install Matt Pocock Skills ---
install_matt_skills() {
  echo -e "${YELLOW}Installing Matt Pocock Skills...${NC}"
  BASE="https://raw.githubusercontent.com/mattpocock/skills/main/skills"
  local count=0

  declare -A SKILL_MAP=(
    ["diagnose"]="engineering/diagnose"
    ["grill-with-docs"]="engineering/grill-with-docs"
    ["improve-codebase-architecture"]="engineering/improve-codebase-architecture"
    ["prototype"]="engineering/prototype"
    ["matt-tdd"]="engineering/tdd"
    ["to-issues"]="engineering/to-issues"
    ["to-prd"]="engineering/to-prd"
    ["triage"]="engineering/triage"
    ["zoom-out"]="engineering/zoom-out"
    ["caveman"]="productivity/caveman"
    ["grill-me"]="productivity/grill-me"
    ["handoff"]="productivity/handoff"
    ["write-a-skill"]="productivity/write-a-skill"
    ["git-guardrails"]="misc/git-guardrails-claude-code"
    ["scaffold-exercises"]="misc/scaffold-exercises"
    ["setup-pre-commit"]="misc/setup-pre-commit"
  )

  for name in "${!SKILL_MAP[@]}"; do
    local src="${SKILL_MAP[$name]}"
    if [ -f "$SKILLS_DIR/$name/SKILL.md" ]; then
      echo -e "  ${GREEN}✓${NC} $name (already installed)"
    else
      mkdir_safe "$SKILLS_DIR/$name"
      download "$BASE/$src/SKILL.md" "$SKILLS_DIR/$name/SKILL.md"
      echo -e "  ${GREEN}✓${NC} $name (installed)"
      count=$((count + 1))
    fi
  done

  # Fix matt-tdd name field if needed
  if [ -f "$SKILLS_DIR/matt-tdd/SKILL.md" ]; then
    sed -i '' 's/^name: tdd$/name: matt-tdd/' "$SKILLS_DIR/matt-tdd/SKILL.md" 2>/dev/null || true
  fi

  echo -e "  ${GREEN}Matt Pocock Skills complete ($count new)${NC}"
}

# --- Main ---
echo "Checking existing installations..."
echo ""
check_dep "ui-ux-pro-max"          "$SKILLS_DIR/ui-ux-pro-max/SKILL.md"
check_dep "frontend-design"        "$SKILLS_DIR/frontend-design/SKILL.md"
check_dep "Matt Pocock Skills"     "$SKILLS_DIR/grill-me/SKILL.md"
echo ""

if [ "$MATT_ONLY" = true ]; then
  install_matt_skills
else
  install_ui_ux
  install_frontend_design
  install_matt_skills
fi

echo ""
echo "========================================="
echo -e "  ${GREEN}Installation complete!${NC}"
echo "========================================="
echo ""
echo "Verify: bash ~/.workbuddy/skills/fullstack-design-studio/install-deps.sh --check"
