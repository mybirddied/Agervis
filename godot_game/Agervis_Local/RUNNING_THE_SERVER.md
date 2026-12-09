# Running the Agervis Main Server

## The short version

The Godot game itself IS the server. It has a built-in dedicated-server mode
using Godot's native networking (ENet/UDP) - no separate Node.js/Electron
server is needed or used.

To start it:

1. Double-click `start_main_server.bat` in this folder.
2. A status window opens showing your local address and the public
   playit.gg address. Leave it open while people are playing.
3. Close the window (or Ctrl+C in the console) to stop the server.

That's it. `start_main_server.bat` also starts the playit.gg tunnel
automatically if it's installed, so the server becomes reachable from
outside your network.

If you need to run the server with no window at all (e.g. unattended in
the background), use `start_main_server_headless.bat` instead - same
behavior, but headless.

## Why there's no "admin dashboard" right now

A previous session attempted to build a separate Electron + Node.js
"admin dashboard" app to manage the server (the `src/`, `electron/`, and
`server/` folders at the repo root, plus `ELECTRON_SETUP.md` and
`ADMIN_DASHBOARD_OVERVIEW.md`). That effort produced two different,
incomplete, disconnected server implementations - neither of which the
actual game talks to. The game has always used its own built-in server
mode instead.

That Electron project is left in the repo but is not used to run the
game's server. If you want an admin dashboard in the future, it would
need to either finish that Electron app and actually wire it to the real
Godot server (over its own protocol), or be built as an in-game admin
screen within Godot itself. Neither has been done. For now, the batch
files above are the supported way to run the server.

## Technical details

- Server mode is triggered by the `--main-server` command-line flag,
  handled in `scripts/main.gd` `_ready()`.
- Networking is native Godot `ENetMultiplayerPeer` (UDP), set up in
  `scripts/private_session.gd` via `host_main_server()`.
- Default local port: `24860` (UDP). Configurable with `--port=NNNN`.
- Public tunnel: playit.gg, configured separately via the playit.exe/
  playitd Windows service already installed on this machine. The public
  address `governors-refute.tun.ply.gg:10813` is hardcoded in
  `scripts/build10_content.gd` (`Build10.MAIN_SERVER_HOST` /
  `Build10.MAIN_SERVER_PORT`) - if the playit.gg tunnel address ever
  changes, update it there.
- No Windows "dedicated server" export preset exists yet
  (`export_presets.cfg` currently only has an Android preset). The batch
  files above run the server straight from the Godot editor executable
  with `--path .`, which works fine for local hosting and doesn't require
  an export.
