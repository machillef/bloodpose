#!/bin/bash
# Build the server and the page's WebAssembly into build/.
set -euo pipefail
cd "$(dirname "$0")"
blood pkg fetch >/dev/null
mkdir -p build
blood build b3d_studio.main -o build/bloodpose-server
blood build studio_web --target wasm32-unknown-unknown --emit cdylib -o build/studio.wasm
