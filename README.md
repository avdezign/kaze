# 風 KAZE — Blade of the Autumn Bridge

A hand-printed Ukiyo-e ink-wash samurai parry & iaijutsu action game built in a single self-contained HTML5 file — with a **standalone native macOS app** (`632 KB`, Apple Silicon `arm64`, 100% offline).

### Download Standalone macOS App
👉 **[Download KAZE-macOS-v1.0.0.zip](https://github.com/avdezign/kaze/releases/download/v1.0.0/KAZE-macOS-v1.0.0.zip)**

> Unzip and drag `KAZE.app` into `/Applications` (or double-click to play immediately).  
> If macOS shows an unidentified developer notice on first launch, right-click `KAZE.app` → **Open**, or run `xattr -cr KAZE.app`.

---

## Controls

| Action | Keyboard / Mouse |
| --- | --- |
| **Move** | `A / D` or `← / →` |
| **3-Hit Katana Combo** | `Left Click` or `J` |
| **Iaijutsu Flash Draw (居合)** | **Hold `Left Click` / `J`** until the hilt glints gold → release |
| **Perfect Deflect & Arrow Reflection (弾 / 返)** | `Right Click` or `K` (`S` / `↓`) |
| **Shadow Step (Dash)** | `Space` or `Shift` |
| **Toggle Sound** | `M` (or `⌘M` in macOS app) |
| **Full Screen (macOS app)** | `⌃⌘F` |

---

## Highlights

- **Pure-Code Ukiyo-e Art Direction**: Procedural *washi* rice-paper grain, pre-baked Hiroshige multi-leaf Japanese maple canopies reacting to your sword wake, craggy misty alpine ridges & Mount Fuji silhouette, arched lacquered bridge trestles, shimmering river reflections, and gliding cranes.
- **High-Skill Parry & Iaijutsu Combat**: 220ms perfect deflect window with hitstop, stark woodblock clash flashes, kanji bursts (`弾`, `破`, `斬`, `返`, `居合`), mid-air arrow reflection at 2.1× speed, Verlet-physics flowing scarf & haori cape, and needle-tapered Sumi-e calligraphy slash ribbons.
- **3 Atmospheric Acts**: *Act I · Crimson Dusk*, *Act II · Silver Tempest* (rainstorm & sheet lightning), and *Act III · Blood Eclipse* (boss duel against **Kurogane, The Iron Shogun**).
- **Procedural Japanese Web Audio Score**: Synthesized *In-Sen* pentatonic koto, breathy shakuhachi flute, taiko war drums, and physical-modeling steel clangs — zero external audio files.

---

## Play in Browser or Rebuild macOS App

- **Browser**: Open `kaze.html` directly in any modern browser.
- **Rebuild `KAZE.app` from source** (requires macOS Command Line Tools):
  ```bash
  ./macos-app/build.sh
  ```
