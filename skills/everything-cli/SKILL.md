---
name: everything-cli
description: Search local files and folders through the Windows Everything index. Use this when you need fast path lookup, recent-file discovery, or machine-readable local search results.
metadata: {"clawdbot":{"requires":{"bins":["powershell"],"paths":["C:\\Program Files (x86)\\Everything\\Everything.exe"]}}}
---

# Everything CLI

This skill gives the agent a stable CLI on top of voidtools Everything.

The wrapper handles three things that raw `Everything.exe` does not handle well by itself:

1. Ensures `Everything.exe` is installed and running.
2. Downloads the official `es.exe` search CLI on first use.
3. Returns JSON by default so the agent can consume results directly.

## Entry Points

- `ev`
- `.\bin\everything-cli.cmd`

Both wrappers call:

- `skills/everything-cli/scripts/everything-cli.ps1`

## Quick Reference

| Command | Purpose |
|---------|---------|
| `ev ensure` | Bootstrap `es.exe` and verify Everything is available |
| `ev search --query "foo"` | Search indexed files/folders |
| `ev recent --days 3 --path "C:\Users\izayo\Downloads"` | Find recently modified items |
| `ev count --query "ext:pdf invoice"` | Count matches only |
| `ev raw -sort path -n 10 foo` | Pass advanced args directly to `es.exe` |

## Recommended Usage

### Search for files

```powershell
ev search --query "invoice ext:pdf" --scope files --limit 10
```

### Search inside one subtree

```powershell
ev search --query "project plan" --path "C:\Users\izayo\Documents"
```

### Find recently changed files

```powershell
ev recent --days 7 --scope files --limit 20
```

### Count before fetching

```powershell
ev count --query "ext:md TODO"
```

### Return plain paths only

```powershell
ev search --query "docker-compose" --format paths
```

## Output Shape

`search` and `recent` return JSON by default:

```json
{
  "query": "file: ext:pdf invoice",
  "count": 42,
  "offset": 0,
  "limit": 10,
  "scope": "files",
  "sort": "date-modified",
  "descending": true,
  "path": null,
  "results": [
    {
      "path": "C:\\Users\\izayo\\Documents\\invoice-2026.pdf",
      "name": "invoice-2026.pdf",
      "parent": "C:\\Users\\izayo\\Documents",
      "isDirectory": false,
      "sizeBytes": 128433,
      "dateModified": "2026-03-16T20:11:54",
      "attributes": "A"
    }
  ]
}
```

## Notes

- `--path` is recursive because the wrapper uses Everything path matching.
- Empty global queries are blocked unless you add `--allow-empty`.
- `raw` is the escape hatch when you need a native `es.exe` flag the wrapper does not expose yet. Call it as `ev raw -csv ...`, not `raw -- ...`.
- The downloaded `es.exe` lives under `skills/everything-cli/vendor/`.
