---
name: plot
description: Plot a clean data chart as a Vega-Lite spec compiled to a committed SVG. Use when numbers read better as a chart (bars, lines, points), or when the user asks for a chart or plot.
---

A chart is a `.vl.json` Vega-Lite spec and its compiled `.svg`, committed side by side and embedded with `![alt](name.svg)`. The SVG renders the same on GitHub, in HTML, and in IDEs.

Needs `node` (packages are fetched by `npx` at pinned versions) and `resvg` (`brew install resvg`).

## Steps

1. **One message.** State what the chart shows in one sentence. Its short form is the title; the sentence is the alt text.
2. **Spec.** Write `name.vl.json` with data inline under `data.values`, following the rules below. Leave styling out: [`render.sh`](render.sh) merges the house style ([`style.json`](style.json)) into the spec's `config`.
3. **Render.** `<this skill>/render.sh name.vl.json` writes `name.svg` beside it.
4. **Check.** `resvg --width 1000 name.svg /tmp/name.png`, then read the PNG. Fix and re-render until it reads at a glance: no clipped or colliding labels, the highlighted mark obvious, the title matching the message.
5. **Embed** the SVG and commit both files.

## Rules

- **Form follows the job.** Comparing amounts: horizontal bars, sorted. Change over time: lines with points. Relation between two measures: points. A single number is a sentence, not a chart.
- **Highlight, don't rainbow.** One series is plain marks in the default blue. To make one mark the point, encode a boolean field with `"scale": {"domain": [true, false], "range": "highlight"}`: blue for it, grey for the rest.
- **Series colours** come from the categorical range in fixed order; pin it with `scale.domain` so an entity keeps its colour across charts. Past 8 series, fold the tail into "Other" or split the chart.
- **Values in text.** Label bar ends with a `text` layer (`"align": "left", "dx": 6`); several palette colours fall under 3:1 contrast on white, so the number carries what colour cannot.
- **One y-axis.** Two measures of different scale make two charts.
- **Recessive frame.** Style supplies grid on the value axis only, no domain lines or ticks; set `"title": null` on any axis whose labels speak for themselves.

## Gotchas

- `vl2svg -c` applies Vega config, not Vega-Lite config, which is why `render.sh` merges the style into the spec instead.
- The merge is shallow: a key the spec sets in its own `config` (say `axis`) replaces that whole key from the style.
