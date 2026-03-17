# agent-everything.exe

Version `1.0.0`

Fast local file search for Windows agents, built on top of voidtools Everything.

This repo packages a stable agent-facing CLI plus an OpenClaw skill so agents can find indexed local files with minimal overhead and machine-readable output.

## What It Provides

- `bin/ev.cmd` as the short entry point
- `bin/everything-cli.cmd` as the explicit entry point
- `skills/everything-cli/scripts/everything-cli.ps1` as the main implementation
- `skills/everything-cli/vendor/es.exe` so first use does not need a download

## Requirements

- Windows
- `Everything.exe` installed
- Default install path supported out of the box:
  - `C:\Program Files\Everything\Everything.exe`
  - `C:\Program Files (x86)\Everything\Everything.exe`

## Commands

```powershell
ev ensure
ev search --query "invoice ext:pdf" --limit 10
ev recent --days 3 --path "C:\Users\izayo\Downloads"
ev count --query "ext:md TODO"
ev raw -sort path -n 10 foo
```

## OpenClaw Integration

Add the repo bin directory to `PATH`:

```powershell
D:\GitHub\agent-everything.exe\bin
```

Add the repo skills directory to `openclaw.json`:

```json
{
  "skills": {
    "load": {
      "extraDirs": [
        "D:\\GitHub\\agent-everything.exe\\skills"
      ]
    }
  }
}
```

## Notes

- `search` and `recent` return JSON by default.
- `count` can return either a bare integer or JSON with `--json`.
- `raw` passes arguments straight through to `es.exe`.
- Empty global searches are blocked unless `--allow-empty` is set.
