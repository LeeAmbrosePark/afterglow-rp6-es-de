# Afterglow RP6

A 16:9 [ES-DE](https://es-de.org/) theme for the Retroid Pocket 6. A pixel-art waterfront at dusk, mint selection bar, and large console and game lists designed for handheld screens.

![Illustrative system picker with sample data](preview.png)

The preview is a design mockup. ES-DE supplies the actual names, counts, fonts and controller prompts. The game view tries cover art, title screens, then screenshots. With no media, the skyline stays visible.

## Install on Android

1. Install ES-DE separately and finish its first-run setup. If your games are already in internal storage under ROMs, select that folder as the ROM directory. Keep the existing games in place.
2. [Download the theme ZIP](https://github.com/LeeAmbrosePark/afterglow-rp6-es-de/archive/refs/heads/main.zip). Extract it and rename the folder containing theme.xml to **afterglow-rp6-es-de**.
3. Put that folder inside **themes** in your ES-DE application data directory. Check that the path ends with `themes/afterglow-rp6-es-de/theme.xml` with no extra nested folder.
4. Restart ES-DE. Under **UI Settings → Theme**, select **Afterglow RP6**. Choose a different theme there to switch back.

The theme works across all systems ES-DE detects, including collections. Android emulator associations and RetroArch cores are configured separately. If a game does not launch, check ES-DE’s alternative emulator settings and the emulator’s folder permissions.

Only theme assets are included. No games, emulator binaries, firmware, keys or personal library data.

## Optional Windows installer for Retroid Pocket 6

Get the Android APK from [ES-DE on Patreon](https://www.patreon.com/cw/es_de/membership) and save it outside the repository. Only use the official APK. The script installs the file you supply and does not authenticate its publisher. ES-DE asks users to keep APKs and private download links out of public repositories.

With [Android platform tools](https://developer.android.com/tools/releases/platform-tools) available, enable USB debugging and authorize the PC on the RP6. From this extracted folder, run in PowerShell with your actual APK filename.

~~~powershell
.\Install-RP6.ps1 -Apk "$HOME\Downloads\ES-DE.apk" -Confirm
~~~

If adb is outside PATH, add -Adb followed by its full path in quotes. Use -WhatIf for a connection check. The script expects one USB-connected RP6, refuses to replace an existing app, and copies the theme to internal storage under ES-DE/themes. It replaces matching theme files in that folder. Finish first-run setup in ES-DE as described above. Turn USB debugging off when finished.
## Daijishō edition

[Download the wallpaper ZIP](https://github.com/LeeAmbrosePark/afterglow-rp6-es-de/raw/main/Afterglow-Daijisho.zip) or [browse the pack](daijisho). This edition works independently of ES-DE.

![Ten sunset colorways](daijisho/preview.jpg)

Extract the ZIP under Download on Android. In Daijishō, open Library, select a platform, tap its pencil, then choose **Wallpaper settings → Select**. Pick the matching PNG and tap **Save**. For example, use gc.png for GameCube and 3ds.png for Nintendo 3DS. Repeat for each system. In Settings → Appearance, choose Dark and enable Pure dark for an OLED background.

Each 1920 × 1080 wallpaper leaves the lower left clear for the game count and controls. The folder also includes a generic waterfront fallback and a Daijishō pack index. The in-app online catalogue is managed separately by the Daijishō project.
