# The Incredible Hulk (1982) – Fire TV viewer

A remote-friendly (D-pad) viewer for all 13 episodes of the 1982 NBC *Incredible Hulk* cartoon.

- **Watch in a browser / Silk:** https://juicedagod.github.io/hulk-1982/
- **Fire TV app (APK):** https://juicedagod.github.io/hulk-1982/hulk.apk  
  (mirror: https://github.com/JuiceDaGod/hulk-1982/releases/latest/download/HulkTV.apk)

## Remote controls
- Arrows move between episodes, **OK** plays.
- Up from the top row goes to **Search**; OK opens an on-screen keyboard (title or episode number).
- While playing: Left/Right skip back 10s / ahead 30s, OK pauses, press OK again on the control bar for Restart, Next episode, Quality (HD/SD) or Back.
- **Back** returns to the episode grid. The app remembers where you stopped and marks watched episodes.
- When an episode ends, the next one starts in 10 seconds.

## Video sources
Episodes stream from the Internet Archive:
- 720p: https://archive.org/details/incredible-hulk-1982-cartoon-series
- Smaller backup copy (auto fallback / "Quality: SD"): https://archive.org/details/the-incredible-hulk-1982

Full episode list with links: `episodes.json` / `episodes.csv`.

## Files
- `site/template.html` – the app (episode data gets inlined into `index.html` on the gh-pages branch).
- `apk-src/` – the Android TV WebView wrapper source (loads the site fullscreen, falls back to a bundled copy offline).
- `HulkTV.apk.b64` – the built APK (base64); the workflow publishes it as `hulk.apk` and a release asset.
