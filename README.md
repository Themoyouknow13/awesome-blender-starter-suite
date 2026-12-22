# Awesome Blender Starter Suite

> A free-first jump-off kit for **Blender**: game-ready art, animation & rigging, CC0 mega-assets, and hybrid pipelines to **Godot**, **Unity**, and **ComfyUI** (AI video / ControlNet drives).

**Who this is for:** beginners who want a strong default setup, and intermediates who want a curated free stack without paid addon bloat.

This list is [CC0](LICENSE). Individual addons and asset packs keep their own licenses — always verify before shipping commercially.

## Contents

- [Quick Start](#quick-start)
- [Suggested folder structure](#suggested-folder-structure)
- [Core Addons (15–20 top free)](#core-addons-1520-top-free)
- [Game Dev Tools](#game-dev-tools)
- [Animation & Rigging](#animation--rigging)
- [Modeling](#modeling)
- [Free Assets Mega-List](#free-assets-mega-list)
- [Pipelines](#pipelines)
  - [Blender → Godot](#blender--godot)
  - [Blender → Unity](#blender--unity)
  - [Blender → ComfyUI](#blender--comfyui)
- [Scripts](#scripts)
- [Resources](#resources)
- [Contributing](#contributing)

---

## Quick Start

### 1) Install Blender

| Step | Action |
|------|--------|
| 1 | Download latest stable Blender from [blender.org/download](https://www.blender.org/download/) |
| 2 | Install (Windows / macOS / Linux) |
| 3 | Optional: enable **Preferences → System → Cycles Render Devices** (CUDA / OptiX / HIP / Metal) |

### 2) Bootstrap asset folders

From this repo (PowerShell on Windows):

```powershell
cd awesome-blender-starter-suite
.\download_assets.ps1
# Optional: open all pack websites
.\download_assets.ps1 -OpenManualLinks
```

If you cloned elsewhere, `cd` into that clone folder first (the one that contains `download_assets.ps1`).

The script creates `assets/` folders, grabs a sample CC0 HDRI when the URL works, and writes `assets/DOWNLOAD_LINKS.md` for manual packs (Kenney, Quaternius, Poly Haven, etc.).

### 3) Install addons (pattern)

Most free addons install the same way:

1. Download ZIP from GitHub **Releases** (or Code → Download ZIP).
2. Blender → **Edit → Preferences → Add-ons → Install…** → select ZIP.
3. Enable the checkbox.
4. Save Preferences.

Extensions Platform (Blender 4.2+): **Edit → Preferences → Get Extensions** for some official/community listings.

### 4) Your first useful hour

1. Import a Kenney / Quaternius kit into a new scene.
2. Apply an ambientCG / Poly Haven material.
3. Export a `.glb` for Godot **or** FBX for Unity **or** a depth/OpenPose playblast for ComfyUI.
4. Keep working files in `blend/`; keep engine-ready copies in `assets/exports/`.

---

## Suggested folder structure

```text
awesome-blender-starter-suite/     # this repo (docs + scripts)
assets/                            # created by download_assets.ps1
  models/
  textures/
  hdris/
  kits/
    kenney/
    quaternius/
    kaykit/
  exports/
    gltf/
    fbx/
    openpose/
    depth/
  refs/
  scripts/
  DOWNLOAD_LINKS.md

# Recommended per-project layout (your games / films)
my_project/
  blend/                 # .blend sources (versioned carefully)
  refs/
  assets_src/            # raw CC0 downloads
  exports/
    godot/
    unity/
    comfy/
  docs/                  # shot list, style notes
```

**Rules of thumb**

- Never commit multi-GB texture packs into git without LFS (prefer links + local `assets/`).
- Export **optimized** copies; keep pristine originals.
- Name exports clearly: `hero_char_lod0.glb`, `shot01_depth_####.exr`.

---

## Core Addons (15–20 top free)

| # | Addon | What it does | Link | License | Install notes |
|---|-------|--------------|------|---------|---------------|
| 1 | **Blender Kit** (free library tier) | Asset browser materials/models | [blenderkit.com](https://www.blenderkit.com/) | Mixed free/paid | Install from site; verify each asset license |
| 2 | **MachineTools / MESHmachine-class workflow** | Hard-surface helpers (community free tools vary) | Search GitHub `blender hard ops free` carefully | Varies | Prefer MIT/GPL free tools; Hard Ops itself is paid |
| 3 | **Bool Tool** | Built-in boolean workflow helpers | Bundled with Blender | GPL | Enable in Preferences → Add-ons → “Bool Tool” |
| 4 | **Node Wrangler** | Essential shader node shortcuts | Bundled with Blender | GPL | Enable “Node Wrangler”; Ctrl+Shift+Click preview |
| 5 | **LoopTools** | Curve/loop modeling helpers | Bundled / Extensions | GPL | Enable “LoopTools” |
| 6 | **F2** | Quad fill from edges | Bundled | GPL | Enable “F2” |
| 7 | **Copy Attributes Menu** | Copy modifiers/settings between objects | Bundled | GPL | Enable “Copy Attributes Menu” |
| 8 | **Rigify** | Production character rig generator | Bundled | GPL | Enable “Rigify”; generate from metarig |
| 9 | **Pose Library / Asset Browser poses** | Reusable poses | Built-in Asset Browser | GPL | Mark poses as assets |
| 10 | **Auto-Rig Pro alternatives (free)** | Use **Rigify** + **VRM** / **Ready Player Me** pipelines | [Rigify docs](https://docs.blender.org/manual/en/latest/addons/rigging/rigify/index.html) | GPL | Paid Auto-Rig Pro not required for starters |
| 11 | **glTF 2.0 exporter** | Best interchange for Godot / many engines | Bundled | Apache/GPL stack | Enable “glTF 2.0 format” |
| 12 | **FBX format** | Unity-friendly export | Bundled | GPL | Enable “FBX format” |
| 13 | **UVPackmaster-free alternatives** | UV packing — use built-in Pack Islands + average scale | Built-in UV editor | GPL | Paid UVPackmaster optional later |
| 14 | **TexTools** | UV / texture baking utilities | [github.com/SavMartin/TexTools-Blender](https://github.com/SavMartin/TexTools-Blender) | GPL-3.0 | Install ZIP → enable |
| 15 | **Bake Wrangler / SimpleBake (community)** | Baking QoL | Search GitHub `Blender SimpleBake` | Varies | Or use Cycles bake manually at first |
| 16 | **Instant Meshes bridge / remesh** | Retopo-friendly remesh | [instant-meshes](https://github.com/wjakob/instant-meshes) + import OBJ | BSD | External app; import back to Blender |
| 17 | **Mesh: 3D Print Toolbox** | Mesh checks (non-manifold, etc.) | Bundled | GPL | Useful beyond 3D print — mesh hygiene |
| 18 | **Animation: AnimAll / community** | Animate mesh elements | Search Extensions “AnimAll” | GPL | Optional for facial/cloth tweaks |
| 19 | **VRM Add-on** | VRM character import/export (anime/game avatars) | [github.com/saturday06/VRM-Addon-for-Blender](https://github.com/saturday06/VRM-Addon-for-Blender) | MIT | Great for stylized character pipelines |
| 20 | **Stop Motion OBJ / image sequence helpers** | Sequence import for ref / AI frames | Search Extensions / GitHub | Varies | Handy for ComfyUI frame bring-back |

### Extra high-value free picks

| Addon | Link | Why |
|-------|------|-----|
| **BlenderBIM / Bonsai** (optional) | [bonsaibim.org](https://bonsaibim.org/) | Arch/scene blockouts |
| **MeasureIt** | Bundled | Dimension overlays for game scale |
| **Collection Manager** | Bundled / Extensions | Scene organization |
| **A.N.T. Landscape** | Bundled | Quick terrain blockouts |

---

## Game Dev Tools

| Tool / practice | Description | Link | Notes |
|-----------------|-------------|------|-------|
| Apply scale / freeze transforms | Prevent weird physics/export scales | Blender `Ctrl+A` | Do this before every engine export |
| Lodify / Decimate LOD chain | Build LOD0–LOD2 | [Decimate modifier](https://docs.blender.org/manual/en/latest/modeling/modifiers/generate/decimate.html) | Export separate meshes or LODs |
| Material slots hygiene | One material per slot, packed OR external | Blender | Engines hate mystery duplicate mats |
| Triangle budget sheets | Track polycounts per asset class | Your `docs/` | Characters vs props vs tiles |
| Godot glTF import docs | Engine-side settings | [Godot 3D import](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/index.html) | Prefer `.glb` |
| Unity FBX import | Engine-side settings | [Unity–Blender](https://docs.unity3d.com/Manual/HOWTO-ImportObjectFromBlender.html) | Forward −Z / scale 1 |
| Collider proxies | Convex hull / box children | Manual | Model simple collision meshes |
| Lightmap UV (UV2) | Second UV for baked lighting | Blender UV editor | Unity / Godot lightmaps |
| Sprite / billboard bake | Ortho camera → PNG sheets | Blender | Fake-3D / impostor prep |
| Batch rename | `Ctrl+F2` batch rename | Built-in | Engine-friendly names |

---

## Animation & Rigging

| Item | Description | Link | Notes |
|------|-------------|------|-------|
| Rigify | Generate full FK/IK rigs | [Rigify manual](https://docs.blender.org/manual/en/latest/addons/rigging/rigify/index.html) | Start with Human metarig |
| Graph Editor + NLA | Polish curves; reuse action strips | Built-in | Export actions clearly named |
| Mixamo (FBX) | Free mocap/characters (check Adobe terms) | [mixamo.com](https://www.mixamo.com/) | Retarget carefully; not CC0 |
| Rokoko / Free mocap apps | Phone mocap options vary | Search current free tiers | Prefer your own capture for IP safety |
| Shape keys | Facial / stylized deformation | Built-in | Export support varies by engine |
| Inverse Kinematics constraints | Foot planting, hands | Built-in | Bake to FK for simpler export when needed |
| Action baking | Bake visual keyframes for export | Pose → Animation → Bake Action | Stabilizes game engine import |
| Foot contact / root motion | Separate root bone for locomotion | Rig design | Critical for Godot/Unity characters |

---

## Modeling

| Item | Description | Link | Notes |
|------|-------------|------|-------|
| Hard-surface kitbashing | Build from Quaternius/Kenney blocks | CC0 kits below | Fast greybox → polish |
| Sculpt → Remesh → Retopo | Organic pipeline | Built-in sculpt + Instant Meshes | Don’t export multimillion sculpt to games |
| PBR texturing | Principled BSDF + baked maps | Node Wrangler | Bake AO/curvature/normal for engines |
| Material Maker (external) | FOSS Substance-like materials | [Material Maker](https://github.com/RodZill4/material-maker) | Export PNG maps into Blender |
| ArmorPaint (external) | FOSS 3D painting | [armorpaint.org](https://armorpaint.org/) | Paint → maps → Principled |
| MeshLab (external) | Cleanup / simplify | [meshlab.net](https://www.meshlab.net/) | Heavy mesh surgery |
| Scale reference | 1 Blender unit ≈ 1 meter | Scene properties | Match Godot/Unity |

---

## Free Assets Mega-List

Prioritize **CC0** for commercial freedom. Still read each pack page.

| Source | What you get | Link | License | Best use |
|--------|--------------|------|---------|----------|
| **Poly Haven** | HDRIs, PBR textures, models | [polyhaven.com](https://polyhaven.com/) | CC0 | Lighting + materials + props |
| **Poly Haven HDRIs** | Environment lighting | [polyhaven.com/hdris](https://polyhaven.com/hdris) | CC0 | World shader |
| **Poly Haven Textures** | Seamless PBR sets | [polyhaven.com/textures](https://polyhaven.com/textures) | CC0 | Tileables |
| **Poly Haven Models** | Props / scans | [polyhaven.com/models](https://polyhaven.com/models) | CC0 | Background hero props |
| **ambientCG** | PBR materials | [ambientcg.com](https://ambientcg.com/) | CC0 | Fast material library |
| **Seamless Texture CC0 Pack** | 38 tileable 1024px WebP albedo textures + 2x2 seam preview | [seamlesstexture.com/cc0-seamless-texture-pack](https://seamlesstexture.com/cc0-seamless-texture-pack) | CC0-1.0 (this pack) | Quick tileable albedo maps; save to `assets/textures/` with pack Blender UV scale presets |
| **Kenney.nl** | Game kits, UI, audio, nature, platformer | [kenney.nl/assets](https://kenney.nl/assets) | CC0 | Prototyping king |
| **Quaternius** | Low-poly characters, creatures, environments | [quaternius.com](https://quaternius.com/) | CC0 | Stylized games / animatics |
| **KayKit** | High-quality free dungeon / character kits | [kaylousberg.com](https://kaylousberg.com/) | Free packs — check terms | Blockouts & stylized scenes |
| **OpenGameArt** | Mixed 2D/3D (filter CC0) | [opengameart.org](https://opengameart.org/) | Mixed — filter CC0 | Odds & ends |
| **itch.io CC0** | Community free packs | [itch.io CC0 tag](https://itch.io/game-assets/free/tag-cc0) | CC0 (verify) | Variety |
| **Sketchfab (CC filter)** | Downloadable CC models | [sketchfab.com](https://sketchfab.com/) | CC0/CC-BY/etc. | Prefer CC0; attribute CC-BY |
| **Freesound CC0** | SFX for animatics | [freesound.org](https://freesound.org/) | Filter CC0 | Edit timing in Blender VSE |
| **Game-icons.net** | Icons for UI mockups | [game-icons.net](https://game-icons.net/) | CC-BY | Attribution required |
| **3D models — Scan the World / cultural** | Museum scans (check license) | Various museum portals | Often CC | Verify commercial use |

### Mega-list quick grab (PowerShell)

```powershell
.\download_assets.ps1 -OpenManualLinks
```

This opens the major pack sites so you can download ZIPs into `assets/kits/…`.

---

## Pipelines

### Blender → Godot

| Step | Detail |
|------|--------|
| 1 | Apply transforms (`Ctrl+A` → All Transforms) |
| 2 | Prefer **File → Export → glTF 2.0 (.glb)** |
| 3 | Enable: apply modifiers, export materials as placeholders or with textures |
| 4 | Import `.glb` into Godot; tune import settings (scale, tangents) |
| 5 | Docs: [Godot importing 3D scenes](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/index.html) |

**Tips:** Keep +Y up; meters; separate collision meshes; avoid huge unknown node graphs in materials — bake to textures when unsure.

### Blender → Unity

| Step | Detail |
|------|--------|
| 1 | Apply transforms; unit scale 1.0 |
| 2 | **Export FBX** (Selected Objects) **or** glTF via [glTFast](https://github.com/atteneder/glTFast) |
| 3 | FBX: enable Apply Transform if your pipeline needs it; embed textures carefully |
| 4 | Unity Import: materials → Converted / Extract; generate lightmap UVs if needed |
| 5 | Docs: [Unity import from Blender](https://docs.unity3d.com/Manual/HOWTO-ImportObjectFromBlender.html) |

**Tips:** Root bone / avatar humanoid mapping for characters; bake animations when retargeting fights you.

### Blender → ComfyUI

Use Blender as a **motion / camera / depth director**, then generate stylized frames/video in ComfyUI.

| Pass | How | ComfyUI use |
|------|-----|-------------|
| **RGB playblast** | EEVEE viewport animation → PNG/FFmpeg | Style reference / I2V first frame |
| **Depth** | View Layer → Depth / Mist → EXR/PNG sequence | ControlNet Depth |
| **OpenPose / stick figures** | Export simplified armature view or use pose helpers | ControlNet OpenPose |
| **Canny / line** | Freestyle or grease-pencil line bake | Lineart ControlNet (anime) |
| **Camera move** | Animate camera; export matching frame range | LTX / Wan camera-consistent I2V |

**Practical recipe**

1. Block scene + camera move in Blender (low poly CC0 kits).  
2. Render depth (+ optional OpenPose) image sequence to `assets/exports/depth/`.  
3. In ComfyUI: load sequence via VideoHelperSuite → ControlNet → anime/cinematic checkpoint.  
4. Optional: bring AI frames back to Blender VSE for edit / FFmpeg.

See also: sibling suites  
- [awesome-indie-game-suite](https://github.com/Themoyouknow13/awesome-indie-game-suite)  
- [awesome-comfyui-video-suite](https://github.com/Themoyouknow13/awesome-comfyui-video-suite)

---

## Scripts

| Script | Purpose |
|--------|---------|
| [`download_assets.ps1`](download_assets.ps1) | Create folder tree, sample HDRI download, write/open CC0 pack links |

### Tiny Blender console helpers (paste in Blender’s Python Console)

**Select all mesh objects and apply scale:**

```python
import bpy
for obj in bpy.context.scene.objects:
    if obj.type == 'MESH':
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        obj.select_set(False)
```

**Export selected to GLB** (set path first):

```python
import bpy
bpy.ops.export_scene.gltf(
    filepath=r"C:\\path\\to\\assets\\exports\\gltf\\export.glb",
    use_selection=True,
    export_format='GLB'
)
```

---

## Resources

| Resource | Link | Notes |
|----------|------|-------|
| Blender Manual | [docs.blender.org](https://docs.blender.org/) | Canonical |
| Blender Guru (Donut & beyond) | [blenderguru.com](https://www.blenderguru.com/) | Beginner path |
| CG Cookie freebies / YouTube | Search “CG Cookie Blender” | Fundamentals |
| Grant Abbitt (YouTube) | Search YouTube | Friendly modeling |
| Default Cube / community news | Search current channels | Addon awareness |
| glTF Tutorials (Khronos) | [glTF-Tutorials](https://github.com/KhronosGroup/glTF-Tutorials) | Interchange literacy |
| Godot 3D import | [Godot docs](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/index.html) | Engine side |
| Unity Blender workflow | [Unity Manual](https://docs.unity3d.com/Manual/HOWTO-ImportObjectFromBlender.html) | Engine side |
| ComfyUI | [Comfy-Org/ComfyUI](https://github.com/Comfy-Org/ComfyUI) | AI video hybrid |
| Poly Haven docs / licenses | [polyhaven.com/license](https://polyhaven.com/license) | CC0 clarity |
| ambientCG license | [ambientcg.com/license](https://ambientcg.com/) | CC0 |

---

## Contributing

PRs welcome — see [CONTRIBUTING.md](CONTRIBUTING.md).

**Goal:** stay free-first, CC0-friendly, game-dev capable, and hybrid-AI ready — a Blender suite you can actually start using the same day.
