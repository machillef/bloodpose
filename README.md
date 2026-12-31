# Bloodpose

A Linux studio to check local GLB models and animations, written in Blood.

An exported or generated model often looks right in one place, and you still want to see its clips, feet, materials and scale before it goes into a game. Bloodpose opens local GLB models and characters in a browser window without uploading files. The server listens only on 127.0.0.1.

## Install

Linux x86-64. No compiler needed.

```sh
curl -fsSLO https://github.com/machillef/bloodpose/releases/latest/download/bloodpose-linux-x86_64.tar.gz
tar xzf bloodpose-linux-x86_64.tar.gz
./bloodpose/bloodpose path/to/models
```

`./bloodpose/bloodpose --install-desktop` adds it to the application menu.

## Use

Browse the library by project, category, tag and rig, or search it. You can also drop files in.

- Clips play, pause and loop; you can scrub, change speed and step by 1/60 s.
- "In place" holds the actor on the spot; "Travel" moves it over the ground, which is where sliding feet show up.
- Save two moments as A and B, even from different models, and switch between them with the same framing and light.
- "Copy for Agent" copies your note, decision and exact view as Markdown and JSON to paste to a coding agent.
- A recorded game action with several participants plays on one timeline.
- The local server decodes meshopt (EXT and KHR) and Draco geometry offline. Originals stay untouched.
- The same file can switch between Blood 3D and F3D, with a depth view in F3D.

## Build from source

Needs [Blood](https://github.com/anomalyco/blood) 0.0.28, Git, Clang and LLD. It uses [Blood 3D](https://github.com/machillef/blood-3d) as a Git submodule, with a little JavaScript connecting the page to the browser.

```sh
git clone --recurse-submodules https://github.com/machillef/bloodpose
cd bloodpose
./bloodpose.sh path/to/models
```

## Limits

Bloodpose does not edit or save models. Use self-contained GLBs within the
[decoder limits](docs/studio.md#compressed-models). The Blood renderer has no
shape-key animation. Needs Linux x86-64 and a WebGL2 browser. Tested only in
Chromium-based browsers.

[docs/studio.md](docs/studio.md) explains how a Blood 3D game records an action. F3D and its parts keep their own licenses (see [CREDITS.md](CREDITS.md)). License: MIT ([LICENSE](LICENSE)). Personal project; external PRs and issues are closed.
