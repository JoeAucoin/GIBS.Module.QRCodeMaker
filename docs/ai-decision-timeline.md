# AI Decision Timeline

## Purpose

This document captures **non-trivial AI-assisted decisions** so that:

- Mistakes are not rediscovered
- Framework invariants remain visible
- AI tools are guided by historical context

This is not a chat log.
This is a **governance artifact**.

---

## When to Add an Entry

Add an entry when:

- AI produced plausible but incorrect output
- A framework invariant was rediscovered
- A fix required multiple AI iterations
- The outcome should influence future AI behavior
- A refusal based on architectural or framework constraints
- A correction after multiple iterations
- Identification of an incorrect assumption

The AI MUST:

1. Propose a new entry for `docs/ai-decision-timeline.md`
2. Ask for confirmation before writing
3. Use the canonical entry format

Failure to do so is a governance violation.

Do NOT add entries for trivial fixes.

---

## Entry Format

### YYYY-MM-DD — Short Description

**Context**  
What was being built or fixed.

**Observed Failure**  
What went wrong (symptoms).

**Incorrect Assumption**  
What assumption (human or AI) proved false.

**Root Cause**  
The actual invariant or rule that was violated.

**Correct Pattern**  
The canonical approach that resolved the issue.

**Enforcement Update**  
What rule, instruction, or prompt was updated to prevent recurrence.

---

## Current Status

_No deviations recorded._

The absence of entries indicates full canonical compliance.

---

### 2026-12-03 — Module Deployment Copies Are an Approved Exception

**Context**  
The QRCodeMaker .NET 11 upgrade was performed with the Oqtane framework tree treated as read-only.

**Observed Failure**  
The module was not discovered when starting the site in Debug because module deployment had been disabled.

**Incorrect Assumption**  
Applying the framework read-only restriction to module deployment copies would preserve the normal Debug installation workflow.

**Root Cause**  
The module assemblies, QRCoder dependency, and static assets were not copied into the host runtime directories.

**Correct Pattern**  
The user explicitly approved module deployment copies as an exception. Debug builds of the Package project copy module DLLs, PDBs, QRCoder, and static assets into the host; Release builds copy the module package into the host's Packages directory. Framework source files remain read-only and framework projects remain excluded from solution builds. Deployment copies were verified against the Debug build outputs; site discovery still requires restarting the host.

**Enforcement Update**  
DeployToOqtane defaults to true in the module Package project. Use DeployToOqtane=false for local-only builds. This approved exception permits module deployment copies only, not framework source edits or framework project builds. The README documents the distinction.
