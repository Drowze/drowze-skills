---
name: implementation-plan-execute
description: Execute a self-contained implementation plan from /tmp/PLAN.md (or a specified path) in a fresh session with explicit approval gating, disjoint parallel subagents, and targeted verification.
---

Execute the implementation plan at `/tmp/PLAN.md` (unless a different path is provided in the prompt or `$ARGUMENTS`).

### Phase 1: Read & Validate
1. Read the plan file completely before making any repository edits. If it is missing or empty, stop and report that.
2. Check **Open Questions** and **Risks & Stop Conditions**. If any unresolved blocker prevents safe execution, stop and ask the user using the `question` tool before touching any files.
3. Briefly summarize the plan (goal, number of waves/steps, files touched, and targeted verification commands) — do NOT re-explain the entire file.

### Phase 2: Execution Mode
- If the user explicitly passed an execution mode in their prompt (e.g., `auto`, `autonomous`, `manual`, `step-by-step`), follow it immediately.
- Otherwise, use the `question` tool to ask whether to:
  1. **Auto-execute** all waves end-to-end (stopping only on a Stop Condition or verification failure)
  2. **Manual approval** before each wave/step

### Phase 3: Execute
1. Follow the **Execution Graph** order (`depends_on`).
2. **Parallelization:** Only spawn parallel subagents when the plan explicitly marks steps as parallelizable with disjoint file ownership. Never let two subagents edit the same file concurrently.
3. **Verification & Test Policy:**
   - Run only the targeted tests, linters, and typechecks specified in the plan for each step/wave.
   - Do NOT run suites listed under **SKIP** (such as full E2E runs) unless the user explicitly asks.
   - If a targeted check fails, fix it within the scope of the current step if the root cause is clear; otherwise halt and report the failure instead of expanding scope or improvising around the plan.
4. **Stop Conditions:** Immediately pause and ask the user if you hit a listed stop condition, unexpected repository state, or a required change outside the plan's **In-Scope** files.

### Phase 4: Final Receipt
When finished (or halted), output a concise report containing:
- `git status --short` (and changed files grouped by step/wave)
- Exact targeted verification commands run and pass/fail results
- Any skipped test suites (briefly noting why)
- Any deviations from the plan or remaining follow-ups

$ARGUMENTS
