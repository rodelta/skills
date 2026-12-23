---
name: task
description: "Write a TASK.md: a self-contained plan a fresh agent can implement cold."
argument-hint: "task. Default: the next step of this session's work."
disable-model-invocation: true
---

Turn what we know into a TASK.md that a fresh agent can implement cold: no access to this session, no one to ask.
Everything it needs is in the file or behind a path the file names. Everything else stays out.

**Scope** is the argument. Without one, plan the next step of this session's work.
Write it to `TASK.md` at the repo root unless the user names a path.

## Steps

1. **Understand.** Settle the goal, the decisions, and the path. Explore the code and launch info agents until you can name every file the work touches and why. Ask the user about decisions that are theirs to make; never leave them to the implementer.
2. **Write** the TASK.md in the format below.
3. **Cold-read.** Dispatch a subagent with only the TASK.md path and the instruction to not implement, but do an analysis of the task and list every question, ambiguity, or guess it would face implementing it. Fold the answers into the file.
4. **Refine.** An explicit pass for structure and clarity: cut what the implementer would not miss, sharpen what it could misread.

## TASK.md

**<Goal: one sentence, the outcome and why it matters>**

# Done

Checkable completion criteria: commands that pass, behaviour observable, files that exist. The implementer stops when all hold.

# Context

The minimum to act correctly: current state, decisions taken with their why, options ruled out with their why. Point to files and docs by path instead of restating them.

# Plan

Ordered steps, each ending on its own check. Name the files touched. Mark what is uncertain and how to resolve it.

# Constraints

Boundaries: what must stay unchanged, conventions to follow, commands for the commit gate, when to stop and ask.

---

Short and concrete. Paths, names, and commands over prose. No session history, only its conclusions.
