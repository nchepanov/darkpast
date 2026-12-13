# darkpast — multi-lane traffic simulation

Traffic simulation in Pascal. Written in 2009.

A Delphi 7 desktop app that models cars on a multi-lane ring road. Each driver
is aggressive, average or cautious, and has their own desired speed, reaction
time and lane-change logic. It shows live charts of driver satisfaction and speed
by lane, and has a "Research" mode that sweeps one parameter (lanes, track
length, traffic density, road friction, reaction time) and plots the result.
The user interface and comments were originally in Russian and were translated
to English during the 2026 revival.

![The simulation running natively on macOS](docs/screenshot-macos.jpg)

---

> [!NOTE]
> **The 2026 revival was done by AI.** The migration commit (the changes to the
> sources, the build scripts, `docs/` and this README) was written by
> [Claude](https://www.anthropic.com/claude), an AI model by Anthropic, working
> in Claude Code at the repository owner's request. The owner reviewed and
> published it. The simulation itself is the original 2009 human-written work.

## Why it was revived

This project went untouched for almost 15 years. It could no longer be built:
it needs Delphi 7 (discontinued, Windows-only) and TeeChart (a commercial
charting library), and the only runnable artifact was a 32-bit Windows `.exe`.

The goal was to make it **buildable and runnable today with free, cross-platform
tools**, while keeping the original program and its simulation logic intact.

## What changed

The project was migrated in place from Delphi 7 to
[Free Pascal + Lazarus](https://www.lazarus-ide.org/), a free, open-source,
Delphi-compatible IDE and GUI library that runs on macOS, Linux and Windows.
The original version is preserved under the tag
[`v2009-original`](../../tree/v2009-original), so the migration commit's diff
shows every change:

- `Unit*.pas`: VCL → LCL and TeeChart → TAChart (the free charting package bundled
  with Lazarus). Drawing now goes to an off-screen buffer shown in `OnPaint`,
  because macOS doesn't allow drawing on a window outside its paint event.
  There are also small layout fixes for macOS fonts and dark mode.
  **The simulation code is unchanged.** All Russian comments, labels and messages
  were translated to English. That's why many lines in the diff only change text.
- `Unit*.dfm` → `Unit*.lfm`: forms converted to Lazarus format and translated
  to English; the charts were rebuilt for TAChart.
- `Project1.dpr` → `Project1.lpr` plus `Project1.lpi`: the Lazarus project.
  `,` stays the decimal separator, as on the original Russian Windows.
- Removed: Delphi-only and compiled files (`Project1.exe`, `*.dcu`, `*.ddp`,
  `Project1.dof`, `Project1.res`, `trafic-simulation/Project1.cfg`). They're
  still available in the tag.

It was built and tested on macOS 14 (Apple Silicon). Linux and Windows builds
should work with the same sources, using `--ws=gtk2`/`qt5` or `win32`, but
weren't tested.

## Build and run (macOS)

```sh
brew install fpc
git clone --depth 1 -b lazarus_4_8 https://gitlab.com/freepascal.org/lazarus/lazarus.git ~/.local/src/lazarus-4.8
make -C ~/.local/src/lazarus-4.8 lazbuild
./build.sh
open traffic.app
```

On other systems, open `Project1.lpi` in the Lazarus IDE, or run
`lazbuild Project1.lpi`.
