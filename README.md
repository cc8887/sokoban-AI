<div align="center">

  <img src="https://raw.githubusercontent.com/Zurkon/repo-assets/main/sokoban/sokoban.png" />

A Dead Simple Sokoban game built with [`Godot`](https://godotengine.org/)

</div>

## Description

Sokoban is a type of transport puzzle, in which the player pushes boxes or crates around in a warehouse, trying to get them to storage locations. 

Sokoban was created in 1981 by Hiroyuki Imabayashi, and published in 1982 by Thinking Rabbit, a software house based in Takarazuka, Japan

## Libraries and Resources

This project was made using:

- [`Godot Engine`](https://github.com/godotengine/godot) - Multi-platform 2D and 3D game engine.
- [`Sokoban Tileset`](https://dani-maccari.itch.io/sokoban-tileset) - Sokoban tiles from [`dani-maccari`](https://dani-maccari.itch.io).
- [`Pixel Art Pack`](https://o-lobster.itch.io/platformmetroidvania-pixel-art-asset-pack) - Player sprite from [`o-lobster`](https://o-lobster.itch.io).
- [`Stacked Pixel`](https://monkopus.itch.io/stacked-pixel) - Font from [`monkopus`](https://monkopus.itch.io).
- [`Sketchbook 2024-11-07`](https://tallbeard.itch.io/music-loop-bundle) - Music from [`tallbeard`](https://tallbeard.itch.io).
- [`Input Prompt Pixel 16x`](https://www.kenney.nl/assets/input-prompts-pixel-16) - Input Interface from [`kenney`](https://www.kenney.nl).
- [`Pattern Pack`](https://www.kenney.nl/assets/pattern-pack) - Background Pattern from [`kenney`](https://www.kenney.nl).
- [`Jacques Duthen's sokogen-990602`](http://sneezingtiger.com/sokoban/levelpics/sokogenImages.html) - Game Levels.

## Features

- **10 Classic Levels** - Challenging puzzles from the original Sokoban level collection
- **Smooth Animations** - Fluid movement using Tween animations
- **Multiple Input Support** - Keyboard (WASD/Arrow keys) and Gamepad controls
- **Adaptive Display** - Automatic camera zoom based on screen resolution
- **Pixel Perfect Graphics** - 320x180 viewport with integer scaling
- **Scene Transitions** - Beautiful diagonal and restart transition effects
- **Sound Design** - Background music and audio feedback
- **Level Progression** - Automatic advancement through levels with completion tracking

## Controls

### Keyboard
- **WASD** or **Arrow Keys** - Move player
- **R** - Reset current level

### Gamepad
- **D-Pad** - Move player
- **Button 3 (X/A)** - Reset current level

## Technical Details

### Architecture
- **Signal-driven Design** - Components communicate through Godot's signal system
- **Deferred Scene Loading** - Safe scene transitions using `call_deferred`
- **Physics-based Movement** - RayCast collision detection for precise movement
- **Type-safe Code** - GDScript type annotations and custom classes

### Display Settings
- **Viewport Resolution**: 320x180 (pixel art)
- **Window Resolution**: 1280x720 (4x integer scaling)
- **Rendering**: GL Compatibility mode
- **Texture Filtering**: Disabled for crisp pixel art

### Physics Layers
1. **Player** - Character movement
2. **Walls** - Static obstacles
3. **Boxes** - Pushable objects

## Project Structure

```
sokoban/
├── scenes/          # Game scenes and scripts
│   ├── gamecontroller.gd  # Main game controller
│   ├── player.gd         # Player character
│   ├── box.gd           # Pushable boxes
│   ├── level.gd         # Level management
│   ├── platform.gd      # Goal platforms
│   └── transition.gd    # Scene transitions
├── scripts/         # Global scripts and shaders
│   ├── global.gd        # Game state management
│   └── *.gdshader       # Visual effects
├── levels/          # Individual level scenes
├── sprites/         # Graphics assets
├── sound/           # Audio files
└── project.godot    # Godot project configuration
```

## How to Play

1. **Objective**: Push all boxes onto the goal platforms
2. **Rules**: 
   - You can only push boxes, not pull them
   - Only one box can be pushed at a time
   - Boxes cannot be pushed through walls or other boxes
3. **Strategy**: Plan your moves carefully - getting a box stuck in a corner means level restart!

## Installation & Running

1. Install [Godot Engine 4.5](https://godotengine.org/download/) or later
2. Clone or download this repository
3. Open `project.godot` in Godot
4. Press **F5** or click the **Play** button to start

## License

This project follows the license specified in the [LICENSE](LICENSE) file.
