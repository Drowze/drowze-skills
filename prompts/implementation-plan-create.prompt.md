---
description: Write a self-contained implementation plan to /tmp/PLAN.md for a fresh session
agent: plan
---

Write a self-contained implementation plan in raw Markdown to `/tmp/PLAN.md` (overwrite if it exists). Do NOT edit repository source files in this turn.

The next session will start with zero prior conversation history. Include only facts verified during your investigation—never guess or use placeholders.

Structure `/tmp/PLAN.md` with:
1. **Goal & Scope:** 2-4 sentence summary, explicit in-scope items, and explicit non-goals.
2. **Context & Ground Truth:** Key file paths, symbols/APIs, current behavior, constraints, and root cause/design rationale.
3. **Execution Graph:** Ordered waves/steps. Each step must list:
   - Exact files to create/modify (disjoint ownership when parallelizable)
   - Concrete changes & edge cases
   - Targeted verification command(s)
   - Dependencies (`depends_on`)
4. **Subagent Parallelization (only if genuinely beneficial):** Which steps can run concurrently, which subagent/role fits each, exact write-set isolation rules, and the final integration/merge check.
5. **Verification & Test Policy:** Exact targeted tests/linters/typechecks to run; explicitly list test suites to SKIP (e.g., full E2E, unrelated packages) and why.
6. **Risks & Stop Conditions:** Ambiguities, migrations, or destructive actions that must halt execution instead of improvising.

Do NOT embed an interactive "auto vs. manual approval" question inside `/tmp/PLAN.md`; put any unresolved blockers under **Open Questions** at the top.

$ARGUMENTS
