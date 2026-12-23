#!/bin/sh
# Render a Vega-Lite spec to SVG with the house style.
# Usage: render.sh chart.vl.json [chart.svg]
set -eu
spec=$1
out=${2:-${spec%.vl.json}.svg}
style="$(cd "$(dirname "$0")" && pwd)/style.json"

# vl2svg's -c only reaches Vega, not Vega-Lite, so merge the style into the spec's own config.
node -e '
const fs = require("fs");
const [specPath, stylePath] = process.argv.slice(1);
const spec = JSON.parse(fs.readFileSync(specPath, "utf8"));
const style = JSON.parse(fs.readFileSync(stylePath, "utf8"));
spec.config = { ...style, ...spec.config };
process.stdout.write(JSON.stringify(spec));
' "$spec" "$style" |
  npx -y -p vega@6.4.0 -p vega-lite@6.5.0 -p vega-cli@6.4.0 \
    vl2svg -b "$(dirname "$spec")/" > "$out" 2> "$out.log"

# Vega-Lite only warns when it drops part of a spec, so treat its warnings as errors.
if grep '^WARN' "$out.log" >&2; then rm -f "$out" "$out.log"; exit 1; fi
rm -f "$out.log"
