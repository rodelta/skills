# Skills

RoRelta agent skills. Built on, and designed to sit beside, [mattpocock/skills](https://github.com/mattpocock/skills).

## Install

```bash
# these skills
vpx skills add rodelta/skills

# the upstream skills they depend on
vpx skills add mattpocock/skills
```

One skill only: `vpx skills add rodelta/skills --skill garden`.

## User-invoked

- **[reimagine](./skills/reimagine/SKILL.md)**: Rethinks a part of the codebase from first principles, compatibility broken, into a proposal. Needs `codebase-design`.
- **[outline](./skills/outline/SKILL.md)**: Maps or visualizes the edges of an issue across its relevant dimensions, internals filtered out.
- **[task](./skills/task/SKILL.md)**: Writes a TASK.md, a self-contained plan a fresh agent can implement cold.

## Model-invoked

- **[garden](./skills/garden/SKILL.md)**: Picks and makes the one change that most improves the codebase long term, autonomously, up to a ready PR. With an arg, proposes options in that area first. Needs `code-review`, `pr`.
- **[brief](./skills/brief/SKILL.md)**: High-level summary of the work and the code decisions behind it for users and agents.
- **[refine](./skills/refine/SKILL.md)**: Iteratively removes indirection and simplifies, one finding at a time, until nothing is left to take away.

### Visuals

- **[diagram](./skills/diagram/SKILL.md)**: Clean diagrams as D2 source compiled to a committed SVG. Needs `d2`.
- **[plot](./skills/plot/SKILL.md)**: Clean data charts as a Vega-Lite spec compiled to a committed SVG. Needs `node`, `resvg`.

## Dev

```bash
scripts/link-skills.sh     # symlink skills here into ~/.claude/skills and ~/.agents/skills
scripts/sync-upstream.sh   # local reference copy of mattpocock/skills in upstream/
```
