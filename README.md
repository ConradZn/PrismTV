<p align="center">
  <img src="assets/icon-1024.png?v=10" width="112" height="112" alt="PrismTV icon" />
</p>

<h1 align="center">PrismTV</h1>

<p align="center">
  A standalone, lightweight <strong>Liquid Glass</strong> home launcher for <strong>Google TV &amp; Android TV</strong>.<br/>
  Built in pure Java &amp; Android Views for locked 60 fps D-pad navigation — even on 1 GB RAM TVs.
</p>

<p align="center">
  <a href="https://github.com/ConradZn/PrismTV/releases/latest"><strong>Download APK</strong></a> ·
  <a href="#install">Install</a> ·
  <a href="#1080p-trailers-optional">1080p Trailers</a> ·
  <a href="#build-from-source">Build</a>
</p>

![PrismTV Home with 1080p rotating trailer and Liquid Glass dock](docs/screenshots/v2-home.jpg)

![PrismTV live Prime Video 1080p trailer with auto-hidden top bar](docs/screenshots/v2-prime.jpg)

![PrismTV slide-out Liquid Glass menu bar](docs/screenshots/v2-menubar.jpg)

## Highlights

- **Standalone out of the box** — Install the APK and PrismTV starts directly in its full Liquid Glass 6-app dock layout. No scripts or ADB config pushing required.
- **Asynchronous Optical Liquid Glass** — Concentric 6-app dock (`R_dock = R_tile + padding`) with curved-bezel SDF refraction, subtle prismatic dispersion, and Fresnel specular rims refracting the live backdrop off the UI thread at **60 fps**.
- **Full HD 1080p Rotating Trailers (Optional)** — Enter your free **TMDB v3 API key** directly inside **PrismTV Settings** on your TV to enable auto-rotating 1080p trailers for **Netflix, Prime Video, Disney+, Apple TV+, Max, SkyShowtime / Paramount+, and YouTube**. Runs on hardware video decoders (`0.00%` dropped frames on Realtek RT2841), releases immediately when opening an app, and falls back to the built-in **Prism Glow** ambient backdrop when offline or when no API key is set.
- **Auto-Hiding Top Bar & Slide-Out Menu** — Clean top-right clock + circular profile pill fades away automatically during trailer playback and slides back in when browsing apps or pressing **Up** for **Wi-Fi · Inputs · Settings**. Click the clock pill to skip to the next trailer; hold **OK** on Settings (or the clock pill) for PrismTV Settings, Dock Edit, App Reorder, and Restart.
- **Zero-Glow Focus & Native TV Icons** — Focused tiles scale smoothly on the GPU (`1.085×`) with crisp rounded corners. Streaming apps keep their native Android TV banners while system utilities (Live TV, Media Center, Settings) get clean `5:3` cards.
- **Tiny & Private** — Under 600 KB APK, zero ads, zero analytics, zero telemetry. `INTERNET` is only used when you supply your own TMDB API key.

## Install

1. Download the latest `PrismTV-v*.apk` from **[Releases](https://github.com/ConradZn/PrismTV/releases/latest)**.
2. Sideload it onto your Google TV / Android TV (via USB, Downloader, Send Files to TV, or ADB):
   ```bash
   adb connect <TV_IP>
   adb install -r PrismTV-v1.0.0.apk
   ```
   Or use the included helper script:
   ```bash
   TV_HOST=192.168.1.50 SET_DEFAULT_HOME=1 ./install.sh PrismTV-v1.0.0.apk
   ```
3. Open **PrismTV**, press **Up → hold OK on Settings → Launcher settings → Choose default home** (or set it via `adb shell cmd package set-home-activity io.github.conradzn.prismtv/.MainActivity`).

## 1080p Trailers (Optional)

PrismTV works 100% offline out of the box with the built-in **Prism Glow** ambient backdrop. To enable rotating 1080p trailers:

1. Create a free TMDB v3 API key at [themoviedb.org/settings/api](https://www.themoviedb.org/settings/api).
2. On your TV, press **Up → hold OK on Settings → Launcher settings → TMDB API key** and paste your key (works great with the Google TV Remote app keyboard on your phone).
3. Optionally pick your **Trailer region** (defaults to your TV's country automatically).

*(Power users can still place an optional `config.json` and circular `avatar.jpg` in `/sdcard/Android/data/io.github.conradzn.prismtv/files/`.)*

## Build from Source

Requires JDK 17 and Android SDK 34:

```bash
./gradlew assembleRelease
```

The release APK is written to `app/build/outputs/apk/release/app-release.apk`.

## Requirements & Tested Devices

- **Android TV / Google TV 8.0+ (API 26 – 34+)**
- Tested on **TCL Android TV 9 (Realtek RT2841, `low_ram=true`)** — `1920×1080` hardware H.264 playback with `0.00%` dropped frames.

## License

MIT — see [LICENSE](LICENSE). Not affiliated with Apple, Google, Netflix, Amazon, or TMDB.
