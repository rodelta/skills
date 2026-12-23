---
name: outline
description: "Map or visualize the edges of an issue across its relevant dimensions, internals filtered out."
argument-hint: "issue. Default: this session's topic."
disable-model-invocation: true
---

Outline the issue as a black box: map its edges, never its insides.
An edge is where the issue meets something else: who and what touches it, what crosses in and out, where it stops, what bounds it.
Internals and details are filtered out. If a line explains how something works inside, it is not an edge.

**Scope** is the argument. Without one, outline this session's topic.

## Steps

1. **Explore** until you can trace the full boundary: every actor, system, input, output, and limit that touches the issue. Launch info agents for wide sweeps.
2. **Pick the dimensions** that matter for this issue. Candidates:
   - **Actors**: people, services, agents that touch it.
   - **Interfaces**: APIs, files, events, commands where it is entered or left.
   - **Flows**: what crosses in and out, and in which direction.
   - **Scope**: what is in, what is out, the neighbours just past the line.
   - **Constraints**: limits imposed from outside: time, cost, compatibility, policy.
   - **Lifecycle**: where it starts and ends in time.
   - **Failure surface**: where it can break as seen from outside.
3. **Map** each picked dimension as a tight list or table. When a dimension reads better as a picture, draw it: call the Skill tool with "diagram" if it is available, else an ASCII diagram.
4. **Refine.** An explicit pass that strips every internal that slipped in, then restructures for human reading.

The outline fits in a single screen.
