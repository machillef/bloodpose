#!/bin/bash
# Test Bloodpose without a browser, or with --browser build it and use it in Chrome.
# B3D_STUDIO_BUNDLE names an extracted package to test instead of this build.
set -euo pipefail
cd "$(dirname "$0")"
export BLOOD_NO_VERDICT_CACHE=1
if [[ ${1:-} != --browser ]]; then exec blood test studio/ stage/ --skip-tag program "$@"; fi
shift
bundle=${B3D_STUDIO_BUNDLE:-}
if [[ -z $bundle ]]; then ./build.sh; fi
skip=(--skip-tag f3d)
if [[ -n $bundle || -d studio/ui/node_modules/f3d ]]; then skip=(); else echo "F3D is not installed, its tests are left out."; fi
# Each test has its own browser, and software WebGL uses every core.
export BLOOD_JOBS=${BLOOD_JOBS:-2}
exec blood test studio/ --tag program --timeout 300 "${skip[@]}" "$@"
