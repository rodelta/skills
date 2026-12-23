---
name: diagram
description: Draw a clean diagram as D2 source compiled to a committed SVG. Use when a flow, decision, architecture, or sequence reads better as a picture, or when the user asks for a diagram.
---

A diagram is a `.d2` source and its compiled `.svg`, committed side by side and embedded with `![alt](name.svg)`. The SVG renders the same on GitHub, in HTML, and in IDEs.

Needs `d2` (`brew install d2`).

## Steps

1. **One idea.** State what the diagram shows in one sentence; that sentence is the alt text. Past 9 boxes, split into two diagrams.
2. **Style.** Copy [`style.d2`](style.d2) into the diagram's folder if it is not there yet.
3. **Source.** Start every file with these three lines, then write the diagram following the rules below:

   ```d2
   ...@style
   **.class: node
   (** -> **)[*].class: edge
   ```

4. **Compile.** `d2 --layout=tala --pad=10 name.d2 name.svg`
5. **Check.** `d2 --layout=tala --pad=10 name.d2 /tmp/name.png`, then read the PNG. Fix and recompile until it reads at a glance: no crossing edges, no detached or oversized boxes, every label beside its own edge.
6. **Embed** the SVG and commit both files.

## Rules

- **Facts in boxes.** A box carries its name and, on a second line, its one fact: `"Committed .svg\nrenders everywhere"`. Label an edge only when the edge itself is the information: a choice, a call, a condition. Labels run 1–3 words.
- **Fan-out of 3 or fewer** edges per box. A box feeding more targets is a list: put the targets in a group instead.
- **Groups for the secondary.** Ruled-out options, notes, and context go in a `group` with no edges, placed under the main flow:

  ```d2
  rejected: Rejected {
    class: group
    near: bottom-center
    grid-columns: 2
    grid-gap: 16
    a: "Option A\nwhy not" {class: muted}
  }
  ```

- **Classes.** Every box defaults to `node`. Mark the one box the reader should look at first as `key`; mark secondary boxes `muted`.
- **Direction.** `right` (from the style) for flows; set `direction: down` for deep hierarchies. For call order, use `shape: sequence_diagram` on a container.

## Gotchas

- Globs (`**`) only apply in the file that declares them, which is why each diagram repeats the two glob lines rather than inheriting them from `style.d2`.
- `stroke-width` takes whole numbers only.
