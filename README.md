# GDT-110 Rendering Prototype
**Week 4 Assignment — Geometric Transformations in Godot Engine 4**
**Student:** Levi
**Engine:** Godot Engine 4.6.2

---

## GitHub Repository

https://github.com/JoeJeep/gdt110-rendering

## Video Demo

[Insert Loom link here after recording]

---

## Project Overview

This project demonstrates geometric transformations as a core rendering concept in Godot Engine 4. A 3D scene is built using five unique primitive shapes, each demonstrating a different transformation technique. A texture is applied to the cube, directional lighting with shadows is enabled, and Godot's built-in profiler is used to monitor rendering performance in real time.

---

## Transformations Demonstrated

| Shape | Transformation | Description |
|---|---|---|
| Cube | Rotation (Y axis) | Continuous spin around the vertical axis |
| Cylinder | Rotation (X axis) | Continuous spin around the horizontal axis |
| Sphere | Translation (Y axis) | Bounces up and down using a sine wave |
| Pyramid | Translation (X/Z orbit) | Orbits around the center of the scene |
| Torus | Scaling (uniform) | Pulses in and out using a sine wave |

---

## How to Run

### Requirements

- Godot Engine 4.x (download free at https://godotengine.org)
- No additional installs needed — Godot is a single executable file

### Steps

1. Download or clone this repository to your computer
2. Open Godot Engine
3. In the Project Manager, click **Import**
4. Navigate to the folder where you saved this project
5. Select the `project.godot` file and click **Open**
6. Click **Import & Edit**
7. Once the editor loads, press **F5** to run the project

---

## Scene Structure

```
World (Node3D)          -- root node, script attached here
├── Cube                -- BoxMesh, textured, rotates on Y axis
├── Sphere              -- SphereMesh, translates up and down
├── Cylinder            -- CylinderMesh, rotates on X axis
├── Pyramid             -- PrismMesh, orbits around center
├── Torus               -- TorusMesh, scales in and out
├── Floor               -- PlaneMesh, ground plane
├── Camera3D            -- positioned to view all shapes
└── DirectionalLight3D  -- shadows enabled
```

---

## GDScript Overview

The main script (`World.gd`) runs all transformations inside the `_process(delta)` function which executes every frame. Delta time is used to keep movement frame-rate independent — the same speed regardless of whether the game runs at 30 FPS or 480 FPS.

```gdscript
# Rotation example
cube.rotate_y(delta * 1.5)

# Translation example (sine wave bounce)
sphere_time += delta
sphere.position.y = sin(sphere_time * 2.0) * 2.0

# Scaling example (pulse)
var pulse = 1.0 + sin(torus_time * 3.0) * 0.3
torus.scale = Vector3(pulse, pulse, pulse)
```

---

## Profiling and Optimization

Godot's built-in Profiler (Debugger panel at the bottom of the editor) was used to monitor CPU and GPU frame times during the scene. The profiler shows that all five transformations run well within a single frame budget at 60 FPS with minimal GPU overhead, demonstrating that geometric transformations in Godot are efficient operations handled by the engine's Transform3D system.

Optimization techniques present in the scene:
- Delta time used on all transformations for frame-rate independence
- Directional light used instead of multiple point lights to keep draw calls low
- Primitive meshes kept at default polygon counts to minimize vertex processing

---

## References

Godot Engine Documentation. (2024). Transform3D. https://docs.godotengine.org/en/stable/classes/class_transform3d.html

Godot Engine Documentation. (2024). Node3D. https://docs.godotengine.org/en/stable/classes/class_node3d.html

Godot Engine Documentation. (2024). Debugger panel. https://docs.godotengine.org/en/stable/tutorials/scripting/debug/overview_of_debugging_tools.html
