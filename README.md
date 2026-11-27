# Herdr layouts

Layouts for the [Herdr](https://herdr.dev) desktop app. Not official.

## Board V

![Board V](board-v/preview.png)

Spaces on the left and, under them, a vertical agent board in folding sections (Pinned, Needs you, Working, Done,
Idle, Snoozed, Settled). Each row shows the branch, a `worktree` tag, cost, tokens, context and the time in its
state. The tab bar shows how long each agent has been working and what it costs. Pin, settle, snooze, drag pins to
reorder, filter by account, search, and drive the whole board from the keyboard.

### Add it

Ask your Herdr agent, with this one message:

```text
Read ~/.config/herdr-app/AGENTS.md, then add this layout: https://github.com/savaf/herdr-layouts/tree/main/board-v
```

Or from the gallery: `herdr.dev/layouts/savaf/board-v` (it appears there within the hour of the repo being tagged).

### By hand

```sh
git clone --depth 1 https://github.com/savaf/herdr-layouts /tmp/herdr-layouts
cd /tmp/herdr-layouts/board-v
H=~/.config/herdr-app
mkdir -p "$H/layouts" "$H/mods"
cp layouts/board-v.json layouts/board-v.svg "$H/layouts/"
cp -r mods/board mods/tabs-stats "$H/mods/"
```

Then merge `keys.json` into `~/.config/herdr-app/keys.json` (it binds `ctrl-shift-a` to give the keyboard to the
board; skip it if you already use that key) and run `herdr-app do layout.switch --name board-v`.

Cost, tokens and plan limits are optional: they come from Claude Code's statusline, and
`board-v/extras/statusline-snippet.sh` shows what to paste into your statusLine script. Without it everything else
works.

If a name is taken in your setup (`board-v`, `board`, `tabs-stats`), rename the new one in the layout file and the
mods' folders. Herdr's own layouts and mods are never overwritten.

### The brief

[`board-v/RECIPE.md`](board-v/RECIPE.md) describes the layout well enough to rebuild it from an empty folder:
what you see, how it behaves, what it is built from, what to watch out for and how to know it works.

### Notes

- Not tested with real input in the build this came from: the keyboard, dragging pins, snooze waking on time, the
  reason shown on blocked rows, and a window restart for the working time. The RECIPE lists the details.
- `mods/tabs-stats` is a clone of Herdr's `tabs` mod (version 0.1.18); it will not follow updates of the original.
- MIT license (see `LICENSE`).
