# XiaoBaiVSXiaoZong

This repository contains a Godot `4.7` project.

## Run

1. Install Godot `4.7`.
2. Import `project.godot` in Godot Project Manager.
3. Run the project.

Main scene: `res://scenes/Main.tscn`

## Notes

- Track the runtime assets in the three asset directories. Keep original artwork, full-resolution frames, and previews in the local source directories listed in the ignore rules.
- Menu backgrounds 2 and 3 use WebP frames in their original order at 25 frames per second. Keep the original aspect ratio and fit each frame inside 1024 × 576.
- Do not commit `.godot/` or `build/`.
- `export_presets.cfg` is intentionally tracked.
