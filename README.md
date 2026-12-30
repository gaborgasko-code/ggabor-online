# ggabor.online

The bare domain https://ggabor.online, served by GitHub Pages from this repository.

| Path | Content |
|---|---|
| `/` | Forwards to `/theteaparty/` |
| `/theteaparty/` | Landing page of the game The Tea Party: Break with the Crown (hand-written, self-contained) |
| `/landfall/`, `/landfall/play/` | The old addresses (the game was called Landfall until 13 Nov 2026): they only forward |
| `/theteaparty/play/` | The game itself: a Godot web export |
| `/dam/` | DAM, the browser taxi game with three cities in one menu (Miskolc, Budapest, Madrid): `index.html` and `cities/`, built with `npm run build:public` in the game's folder, without the owner's private places; `/dam/licences.txt` = OSM, elevation, Babylon.js, earcut notices |
| `/Driving-around-madrid/` | DAM - Driving Around Madrid, the browser taxi game on Madrid's streets inside the M-30 (one self-contained file built with `npm run release` in the game's folder; its menu carries the footnote "AI-generated, for illustration purposes only"); `/Driving-around-madrid/licences.txt` = OSM, elevation, Babylon.js, earcut notices. The path is case-sensitive |
| `/portfolio/media/` | Demo videos linked from Gabor's cover letter (one short clip per project) |
| `/theteaparty/licences.txt` | Godot Engine (MIT), Fraunces and Space Grotesk (OFL) licences |

Subdomains (`cv`, `planificador`, `cuidapp`, `pattogatott-kukorica`) live in their own repositories.

To update the game, replace the files in `theteaparty/play/` with a new web export and push.
