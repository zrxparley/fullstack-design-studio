---
name: fullstack-design-studio
description: Orchestrates ui-ux-pro-max + frontend-design + Matt Pocock engineering skills into a unified 6-phase development workflow. Use when the user wants to build, create, develop, or design a frontend or fullstack project.
---

# Fullstack Design Studio

A unified development workflow that orchestrates three best-in-class skill sets:

| Skill Set | Source | Role |
|-----------|--------|------|
| **ui-ux-pro-max** | nextlevelbuilder | Design system search engine (67 styles, 161 palettes, 57 fonts, 99 UX rules) |
| **frontend-design** | Anthropic | Aesthetic quality guidelines (typography, color, motion, spatial composition) |
| **Matt Pocock Skills** | mattpocock/skills | Engineering workflow (grill → PRD → prototype → TDD → diagnose → architect) |

> **Routing policy**: Before loading any skill, check `~/.workbuddy/skills/SKILLS_INDEX.md` — the single source of truth for all 172 skills across 10 categories. This skill is the DEFAULT entry point for build/create/develop requests; the index tells you which skills exist and what they do.

---

## 0. Dependency Check (REQUIRED — Run First)

Before any work begins, verify all three skill sets are installed. Check these paths:

```bash
# Check each dependency
ls ~/.workbuddy/skills/ui-ux-pro-max/SKILL.md       # Design system engine
ls ~/.workbuddy/skills/frontend-design/SKILL.md      # Aesthetic guidelines
ls ~/.workbuddy/skills/grill-me/SKILL.md             # Matt Pocock engineering skills
```

**If any dependency is missing**, stop and inform the user:

```
⚠️ Missing dependencies for Fullstack Design Studio:

  [ ] ui-ux-pro-max — Design system search engine
  [ ] frontend-design — Anthropic aesthetic guidelines
  [x] Matt Pocock Skills — Engineering workflow (grill-me, TDD, etc.)

To install all missing dependencies, run:

  bash ~/.workbuddy/skills/fullstack-design-studio/install-deps.sh

Or install individually:
  # ui-ux-pro-max
  NODE_OPTIONS="" npx uipro-cli init --ai codebuddy
  cp -r .codebuddy/skills/ui-ux-pro-max ~/.workbuddy/skills/

  # frontend-design
  mkdir -p ~/.workbuddy/skills/frontend-design
  curl -sL https://raw.githubusercontent.com/anthropics/claude-code/main/plugins/frontend-design/skills/frontend-design/SKILL.md \
    -o ~/.workbuddy/skills/frontend-design/SKILL.md

  # Matt Pocock Skills (16 skills)
  bash ~/.workbuddy/skills/fullstack-design-studio/install-deps.sh --matt-only
```

After installation is confirmed, proceed to Phase 1.

---

## Phase Routing

Assess the user's request and the current conversation context to determine the starting phase:

| Condition | Start Phase |
|-----------|-------------|
| New project, vague idea | Phase 1 |
| Clear requirements, no PRD | Phase 2 |
| Has PRD, no design | Phase 3 |
| Has design, needs implementation | Phase 5 |
| Bug / performance issue | Phase 6 |
| User explicitly requests a phase | That phase |

Present the routing decision to the user and ask for confirmation before proceeding.

---

## Phase 1: DISCOVER — Understand Requirements

**Goal**: Extract clear, actionable requirements from the user.

**Sub-skill**: `grill-me` at `~/.workbuddy/skills/grill-me/SKILL.md`

**Process**:
1. Load and follow the `grill-me` skill instructions
2. Interview the user relentlessly about:
   - **Product type**: SaaS, e-commerce, portfolio, dashboard, landing page, mobile app, etc.
   - **Target audience**: Who uses this? What are their goals?
   - **Core features**: What must exist vs. nice-to-have?
   - **Style keywords**: minimal, playful, professional, elegant, dark mode, etc.
   - **Technical constraints**: Framework (React/Vue/HTML+Tailwind), performance, accessibility
   - **Differentiation**: What makes this unforgettable?
3. Extract keywords for the design system search (Phase 3)

**Output**: Requirements summary with extracted design keywords.

**Skip when**: User already has clear, documented requirements in the conversation.

---

## Phase 2: PLAN — Create PRD & Shared Language

**Goal**: Convert requirements into a structured PRD and establish shared domain vocabulary.

**Sub-skills**:
- `grill-with-docs` at `~/.workbuddy/skills/grill-with-docs/SKILL.md`
- `to-prd` at `~/.workbuddy/skills/to-prd/SKILL.md`

**Process**:
1. Load and follow `grill-with-docs` skill instructions
2. Challenge requirements against the codebase (if it exists)
3. Sharpen terminology — propose precise canonical terms for fuzzy language
4. Build/update `CONTEXT.md` with domain glossary
5. Create ADRs for hard-to-reverse, surprising, trade-off decisions
6. Load and follow `to-prd` skill instructions
7. Explore the codebase to understand current state
8. Sketch out major modules, looking for deep module extraction opportunities
9. Generate PRD with: Problem Statement, Solution, User Stories, Implementation Decisions, Testing Decisions, Out of Scope

**Output**: PRD document + CONTEXT.md (domain glossary) + ADRs

**Skip when**: User provides an existing PRD or says "skip planning".

---

## Phase 3: DESIGN — Generate Design System

**Goal**: Create a complete, data-driven design system with bold aesthetic direction.

> **Non-frontend projects**: Skip this phase entirely. Go directly to Phase 5.

**Sub-skills**:
- `ui-ux-pro-max` at `~/.workbuddy/skills/ui-ux-pro-max/SKILL.md`
- `frontend-design` at `~/.workbuddy/skills/frontend-design/SKILL.md`

**Process**:

### Step 3a: Design System Generation (ui-ux-pro-max)

Run the BM25 search engine to generate data-driven recommendations:

```bash
# Generate full design system
python3 ~/.workbuddy/skills/ui-ux-pro-max/scripts/search.py \
  "<product-type> <style-keywords>" \
  --design-system \
  -p "<Project Name>"
```

This searches across all domains and returns:
- **Style recommendation** (from 67 UI styles)
- **Color palette** (from 161 palettes)
- **Font pairings** (from 57 combinations)
- **UX guidelines** (from 99 rules)
- **Tech stack guidelines** (from 15 stacks)

For targeted searches:
```bash
# Style-specific search
python3 ~/.workbuddy/skills/ui-ux-pro-max/scripts/search.py "glassmorphism" --domain style

# Typography search
python3 ~/.workbuddy/skills/ui-ux-pro-max/scripts/search.py "elegant serif" --domain typography

# Tech stack-specific guidelines
python3 ~/.workbuddy/skills/ui-ux-pro-max/scripts/search.py "form validation" --stack react
```

### Step 3b: Aesthetic Direction (frontend-design)

Load and apply `frontend-design` skill guidelines:

1. **Design Thinking**: Before coding, commit to a BOLD aesthetic direction:
   - Choose an extreme tone: brutalist, maximalist, retro-futuristic, organic, luxury, playful, editorial, art deco, soft/pastel, industrial, etc.
   - Define differentiation: What makes this UNFORGETTABLE?
2. **Typography**: Pair a distinctive display font with a refined body font. NEVER use Inter, Roboto, Arial, Space Grotesk.
3. **Color & Theme**: Dominant colors with sharp accents. Use CSS variables. NEVER use purple gradients on white.
4. **Motion**: High-impact orchestrated page loads with staggered reveals. CSS-only for HTML, Motion library for React.
5. **Spatial Composition**: Asymmetry, overlap, diagonal flow, grid-breaking. Generous negative space OR controlled density.
6. **Backgrounds**: Gradient meshes, noise textures, geometric patterns, layered transparencies, grain overlays.

### Step 3c: Synthesize

Combine the data-driven recommendations (3a) with the aesthetic direction (3b) into a unified design system document covering:
- Design philosophy and tone
- Color system (primary, secondary, accent, semantic)
- Typography scale (display, heading, body, caption)
- Component patterns
- Motion and animation guidelines
- Anti-patterns to avoid

**Output**: Complete design system document.

**Skip when**: User has an existing design system, or the project is non-frontend.

---

## Phase 4: PROTOTYPE — Rapid Validation

**Goal**: Build a throwaway prototype to validate the design direction before full implementation.

**Sub-skill**: `prototype` at `~/.workbuddy/skills/prototype/SKILL.md`

**Process**:
1. Load and follow `prototype` skill instructions
2. Determine the question to answer:
   - **"What should this look like?"** → UI branch: Generate several radically different UI variations switchable via URL params
   - **"Does this logic feel right?"** → Logic branch: Build a tiny interactive terminal app
3. Apply the design system from Phase 3 to the prototype
4. Enforce `frontend-design` aesthetic guidelines in the prototype code
5. One command to run. No persistence. No polish.

**Output**: Runnable prototype + decision capture (what worked, what didn't).

**Skip when**: User says "skip prototype" or requirements are simple enough to implement directly.

---

## Phase 5: BUILD — TDD Implementation

**Goal**: Implement the production system using test-driven development with vertical slices.

**Sub-skills**:
- `to-issues` at `~/.workbuddy/skills/to-issues/SKILL.md`
- `matt-tdd` at `~/.workbuddy/skills/matt-tdd/SKILL.md`
- `frontend-design` at `~/.workbuddy/skills/frontend-design/SKILL.md` (continuous aesthetic guard)

**Process**:

### Step 5a: Break into Vertical Slices

Load `to-issues` skill. Break the PRD into tracer-bullet issues:
- Each slice is a thin vertical cut through ALL layers (schema → API → UI → tests)
- Mark slices as HITL (needs human) or AFK (can run autonomously)
- Prefer many thin slices over few thick ones

### Step 5b: TDD Per Slice

For each slice, load `matt-tdd` skill and follow the vertical TDD loop:

```
Planning → Confirm interface changes + which behaviors to test
Tracer Bullet → RED: one test → GREEN: minimal code to pass
Incremental Loop → RED→GREEN for each remaining behavior
Refactor → Extract deep modules, apply SOLID, run tests after each step
```

**Critical rules**:
- NEVER horizontal slice (all tests then all code)
- One test at a time, only enough code to pass
- Tests describe behavior through public interfaces, not implementation
- Never refactor while RED

### Step 5c: Aesthetic Guard (frontend-design)

Throughout implementation, continuously apply `frontend-design` guidelines:
- Check that font choices match the design system (no generic fonts)
- Verify color usage follows the dominant+accent pattern
- Ensure motion is intentional, not scattered
- Flag any emerging "AI slop" patterns and correct immediately
- Match implementation complexity to aesthetic vision (maximalist = elaborate code; minimalist = precise restraint)

**Output**: Production-grade code + comprehensive test suite.

---

## Phase 6: REFINED — Debug, Optimize, Review

**Goal**: Ensure code quality through structured debugging, architecture optimization, and holistic review.

**Sub-skills**:
- `diagnose` at `~/.workbuddy/skills/diagnose/SKILL.md`
- `improve-codebase-architecture` at `~/.workbuddy/skills/improve-codebase-architecture/SKILL.md`
- `zoom-out` at `~/.workbuddy/skills/zoom-out/SKILL.md`

**Process**:

### Step 6a: Debug (if needed)

If bugs or performance issues exist, load `diagnose` skill and follow the disciplined loop:
1. Build a feedback loop (failing test, curl script, headless browser, etc.)
2. Reproduce the exact user-described failure
3. Generate 3-5 ranked, falsifiable hypotheses
4. Instrument one variable at a time
5. Fix + regression test
6. Cleanup + post-mortem

### Step 6b: Architecture Review

Load `improve-codebase-architecture` skill:
- Find deepening opportunities informed by CONTEXT.md and ADRs
- Identify shallow modules that should be deepened
- Flag tangled dependencies and coupling issues

### Step 6c: Holistic Review

Load `zoom-out` skill:
- Review the entire system from a high-level perspective
- Verify architectural decisions are consistent
- Check that the codebase tells a coherent story

**Output**: Optimized, debug-free, architecturally sound codebase.

---

## Utility Skills (Available Anytime)

These supporting skills can be invoked at any phase:

| Skill | Path | When to Use |
|-------|------|-------------|
| `caveman` | `~/.workbuddy/skills/caveman/` | Ultra-compressed communication mode (~75% token savings) |
| `handoff` | `~/.workbuddy/skills/handoff/` | Compact conversation into handoff document for agent continuity |
| `triage` | `~/.workbuddy/skills/triage/` | Triage issues through state machine roles |
| `git-guardrails` | `~/.workbuddy/skills/git-guardrails/` | Block dangerous git commands |
| `setup-pre-commit` | `~/.workbuddy/skills/setup-pre-commit/` | Set up Husky + lint-staged + Prettier |

---

## Quick Reference: Sub-Skill Paths

```
~/.workbuddy/skills/
├── fullstack-design-studio/     ← This skill (orchestrator)
├── ui-ux-pro-max/               ← Design system engine
│   ├── SKILL.md
│   ├── scripts/search.py        ← BM25 search CLI
│   └── data/                    ← CSV databases
├── frontend-design/             ← Aesthetic guidelines
│   └── SKILL.md
├── grill-me/                    ← Requirements interview
├── grill-with-docs/             ← Requirements + domain language + ADRs
├── to-prd/                      ← PRD generation
├── to-issues/                   ← PRD → vertical slice issues
├── prototype/                   ← Throwaway prototype
├── matt-tdd/                    ← TDD red-green-refactor
├── diagnose/                    ← Structured debugging
├── improve-codebase-architecture/ ← Architecture optimization
├── zoom-out/                    ← Holistic review
├── caveman/                     ← Token compression
├── handoff/                     ← Conversation handoff
├── triage/                      ← Issue triage
├── git-guardrails/              ← Git safety
└── setup-pre-commit/            ← Pre-commit hooks
```
