# Shooting Range

A first-person shooting range simulator built with pure HTML, CSS, and JavaScript — no dependencies, just open in your browser and play.

## How to Play

- **Aim** with your mouse
- **Click** to shoot
- **Press R** to reload (6-round magazine)
- Survive 5 rounds of increasing difficulty, 45 seconds each

## Target Types

| Target | Points | Description |
|--------|--------|-------------|
| Red circles | 10 pts | Standard target |
| Blue circles | 20 pts | Moving target, drifts horizontally |
| Gold circles | 50 pts | Bonus target, appears briefly |
| White with X | -30 pts | Penalty — resets your combo! |

## Combo System

Consecutive hits multiply your score:
- 3 hits → ×2
- 6 hits → ×3
- 9 hits → ×4
- 12 hits → ×5

A miss or shooting a penalty target resets the combo.

## Features

- Perspective-rendered 3D shooting range
- Web Audio API synthesized sound effects (gunshots, hits, reloads)
- Particle effects, screen shake, muzzle flash
- Progressive difficulty across 5 rounds
- Clean geometric visual style

## Run Locally

Clone the repo and open `shooting-range.html` in any modern browser:

```bash
git clone https://github.com/YOUR_USERNAME/shooting-range.git
cd shooting-range
open shooting-range.html
```

Or just double-click the HTML file.
