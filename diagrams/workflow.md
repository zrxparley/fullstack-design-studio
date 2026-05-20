# Fullstack Design Studio — Workflow

```mermaid
flowchart TD
    START([User Request: Build/Create/Develop]) --> CHECK{Dependencies\nInstalled?}

    CHECK -- Missing --> INSTALL[Run install-deps.sh\nInstall missing skills]
    INSTALL --> CHECK

    CHECK -- All OK --> ROUTE{Route to Phase}

    ROUTE -- New project, vague idea --> P1
    ROUTE -- Clear requirements, no PRD --> P2
    ROUTE -- Has PRD, no design --> P3
    ROUTE -- Has design, needs build --> P5
    ROUTE -- Bug / performance --> P6

    P1[Phase 1: DISCOVER\ngrill-me] --> |Requirements Summary| P2
    P2[Phase 2: PLAN\ngrill-with-docs + to-prd] --> |PRD + CONTEXT.md| Q1{Frontend\nproject?}

    Q1 -- Yes --> P3
    Q1 -- No --> P5

    P3[Phase 3: DESIGN\nui-ux-pro-max + frontend-design] --> |Design System| Q2{Skip\nprototype?}
    P4[Phase 4: PROTOTYPE\nprototype] --> |Validated Design| P5

    Q2 -- No --> P4
    Q2 -- Yes --> P5

    P5[Phase 5: BUILD\nto-issues → matt-tdd\n+ frontend-design guard] --> |Production Code\n+ Tests| P6
    P6[Phase 6: REFINED\ndiagnose + architecture\n+ zoom-out] --> DONE([Project Complete])

    style START fill:#4CAF50,color:#fff
    style DONE fill:#4CAF50,color:#fff
    style CHECK fill:#FF9800,color:#fff
    style INSTALL fill:#f44336,color:#fff
    style P1 fill:#2196F3,color:#fff
    style P2 fill:#2196F3,color:#fff
    style P3 fill:#9C27B0,color:#fff
    style P4 fill:#9C27B0,color:#fff
    style P5 fill:#FF5722,color:#fff
    style P6 fill:#607D8B,color:#fff
```

## Skill Usage Matrix

| Phase | Primary Skills | Supporting Skills |
|-------|---------------|-------------------|
| 0. Check | — | install-deps.sh |
| 1. Discover | grill-me | — |
| 2. Plan | grill-with-docs, to-prd | CONTEXT.md, ADRs |
| 3. Design | ui-ux-pro-max, frontend-design | search.py CLI |
| 4. Prototype | prototype | frontend-design |
| 5. Build | to-issues, matt-tdd | frontend-design (guard) |
| 6. Refined | diagnose, improve-codebase-architecture, zoom-out | — |

## Available Anytime

| Skill | Purpose |
|-------|---------|
| caveman | ~75% token savings |
| handoff | Agent continuity |
| triage | Issue state machine |
| git-guardrails | Git safety |
| setup-pre-commit | Code quality hooks |
