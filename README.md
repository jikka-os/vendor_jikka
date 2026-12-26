# vendor_jikka (JikkaOS)

JikkaOS customization layer built on top of Resurrected Remix 17.0 (Android 17 / LineageOS 24.0):

- **Red & Black AMOLED styling:** Dark Mode enabled on first boot + crimson red (`#E02437`) accent + custom 1080x2400 red-on-black `bootanimation.zip`
- **PikaOS Wallpapers:** `Wallpaper_PikaOS_Parrot_8K.png` default boot wallpaper + all 29 PikaOS wallpapers in `JikkaWallpapers`
- **Bundled Apps:** MKM v1.11, ApexCore v1.5, DeviceInsight v1.0.1, BSG GCam (`MGC_9.4.103_V43_snap`), and lean GMS (`gms_pico.mk`)

## Fetch BSG GCam before building
`BSGGCam.apk` (301 MB) is excluded from git due to GitHub's 100 MB file limit. Run:
```bash
./vendor/jikka/apps/fetch_gcam.sh
```
