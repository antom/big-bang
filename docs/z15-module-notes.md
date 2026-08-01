# Big Bang - z15 Module Notes

- The `z15` module is loaded as part of the game's bootstrapping process (`rmload <BigBang$Dir>.z15` - line 3 of `!Run`)
- The module sets up a user defined mode `112` using `Service_ModeExtension`.
- This is then used by 'Mini Mode' to half the game's visible screen width - effectively 160.
- 'Mini Mode' functionality involves toggling into Mode `112` (enabled) and back to Mode `13` (disabled) when the `M` key is pressed.

## Observations

| Mode | Colours | Display (WxH) | Border (WxH) | Total (WxH) |
|------|---------|---------------|--------------|-------------|
| 13   | 256     | 320x256       | 48x16        | 416x288     |
| 112  | 256     | 160x256       | 0x16         | 160x288     |

- Based on the in-game sprites after decompression, the game is using Mode 13 by default.
- When toggling between the two modes in Arclator with the "Fixed (standard monitor)" border size, the height is maintained and the width changes.
- Mode 112 appears to 'cut off' part of the left-hand side of the screen.
- When used on the desktop in Arculator, the cursor can be seen 'inside' the border. Need to confirm this behaviour on real hardware.
- Mode 112 is capable of display 40x16 cols/rows on-screen, but this is offset by about 39-40cols when using `PRINT` in BASIC due to the left border issue.
- Behaviour needs confirming on hardware.
