# sessions

Persistent terminal sessions that just work. Never lose a terminal again.

Every terminal you open auto-persists via tmux. SSH in from anywhere and pick up where you left off — see all your open terminals, preview what's running, and jump into any one.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/ammarmahmood/sessions/main/install.sh | bash
```

Or clone and install manually:

```bash
git clone https://github.com/ammarmahmood/sessions.git
cd sessions
chmod +x install.sh && ./install.sh
```

**Requires:** `tmux` (`brew install tmux` on macOS)

## Setup

After installing, enable auto-persistent terminals:

```bash
sessions setup
```

This adds a hook to your `.zshrc` or `.bashrc` so every new terminal window automatically gets a persistent session. Close a terminal tab — the session is cleaned up. SSH in and attach — the session stays alive.

## Usage

```
sessions              List all sessions with preview
sessions <number>     Attach to session by number
sessions new [name]   Create a new session
sessions peek <n>     Preview last 50 lines without attaching
sessions kill <n>     Kill a session
sessions killall      Kill all sessions
sessions json         Output as JSON (for app integrations)
```

## Example

You have 5 terminals open on your Mac at home. You leave for the gym. From your phone, you SSH in:

```
$ sessions

Active Terminal Sessions
────────────────────────────────────────────────────

  [1] term1  ○ detached
      ~/projects/api  |  node  |  Mar 27 14:30
      ┌──────────────────────────────────────
      │ Server running on port 3000
      └──────────────────────────────────────

  [2] term2  ○ detached
      ~/projects/app  |  claude  |  Mar 27 15:12
      ┌──────────────────────────────────────
      │ Claude > Ready for input...
      └──────────────────────────────────────

  [3] term3  ○ detached
      ~  |  zsh  |  Mar 27 16:45

$ sessions 2    # jump into the Claude session
```

## How it works

- Uses tmux under the hood, but you never interact with tmux directly
- GUI terminals (Terminal.app, iTerm2) auto-create sessions on open
- Closing a terminal tab destroys the session (clean)
- Attaching via `sessions <n>` marks the session as persistent (survives detach)
- `sessions json` outputs machine-readable data for app integrations like [issh](https://github.com/ammarmahmood/issh)

## Uninstall

```bash
sessions uninstall   # remove shell hook
./uninstall.sh       # remove binary
```

## License

MIT
