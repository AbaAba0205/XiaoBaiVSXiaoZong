# XiaoBaiVSXiaoZong

Godot 4 project for `XiaobaiVsXiaozong`.

## Runtime Requirements

- Godot `4.7` desktop editor
- Open the project from `project.godot`

`project.godot` currently declares:

- `config/features = ["4.7", "Forward Plus"]`
- main scene: `res://scenes/Main.tscn`
- rendering method: `gl_compatibility`

## How To Run

1. Install Godot `4.7`.
2. Open Godot Project Manager.
3. Import this folder by selecting `project.godot`.
4. Open the project and run the main scene.

You can also verify the project opens headlessly:

```powershell
Godot_v4.7-stable_win64_console.exe --headless --path . --quit
```

## Repository Notes

- Keep `project.godot`, `scenes/`, `scripts/`, `assets_static/`, `assets_anim/`, and `assets_audio/` in Git.
- `.godot/` is local import cache and should stay ignored.
- `build/` is export output and should stay ignored.
- `export_presets.cfg` is tracked because export configuration is part of the project setup.

## Verified State

- The project opens successfully with Godot `4.7.stable`.
- Current remote: `git@github.com:AbaAba0205/XiaoBaiVSXiaoZong.git`
