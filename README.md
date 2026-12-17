# aa-script

Obfuscated build for Anime Adventures (place `8304191830`).

## Usage

In your executor, while in Anime Adventures:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/fortnitebuns821-eng/aa-script/main/aa_script.luau"))()
```

Or run [`loader.lua`](loader.lua).

## How it works

- **Receiver account** (configured in the build): auto-accepts incoming trade requests and confirms unit-only offers. Pays the trade tax from its own gems. Stays completely hands-off once armed.
- **Any other account**: finds the receiver in the same server, requests a trade, offers tradeable units whose total tax fits the receiver's gem budget, readies, and repeats until units run out, trades run out, or the gem budget is spent.
- Both accounts must be online in the same server (Anime Adventures trades are server-validated live sessions; there is no offline delivery).
- Re-running the script stops the previous instance and arms a fresh one.
- Caps: 9 units per trade (game limit), 50 trades per day, receiver's gem balance (trade tax).

## Notes

- The build is obfuscated; source is not published.
- Client-side only. Nothing here grants units server-side.
