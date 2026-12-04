# Doodle Jump — Java Edition

![Java](https://img.shields.io/badge/Java-8%2B-orange) ![GUI](https://img.shields.io/badge/GUI-Swing-blue) ![Project](https://img.shields.io/badge/Project-OOP-green)

An educational desktop recreation of Doodle Jump, developed in Java to demonstrate object-oriented programming, event-driven GUI development and basic 2D game physics.

## Features

- Automatic jumping and gravity-based movement
- Keyboard-controlled horizontal movement and screen wrapping
- Randomly generated reusable and breakable platforms
- Rectangle-based collision detection and vertical scrolling
- Live scoring, pause/resume and restart through the main menu
- Custom character sprites and backgrounds

## Technologies

| Technology | Purpose |
|---|---|
| Java | Game logic and object-oriented design |
| Swing | Desktop window, panels, buttons and timer |
| AWT / Java 2D | Graphics, keyboard events and collision rectangles |
| ImageIO / BufferedImage | Image loading and rendering |
| Java Collections | Dynamic platform lists and score storage |
| Java I/O | Standalone high-score persistence component |

## Quick start

Install a JDK (8 or later) and use a desktop environment with graphical display support. No external Java libraries are required. Run commands from the repository root so assets resolve correctly.

```sh
mkdir build
javac -d build src/*.java
java -cp build DoodleJumpGame
```

Alternatively, run `run_game.bat` on Windows or `sh run_game.sh` on Linux/macOS.

## Controls

| Input | Action |
|---|---|
| New Game button | Start or restart |
| A / Left arrow | Move left |
| D / Right arrow | Move right |
| P / Esc | Pause or resume |
| Game Rules button | Toggle instructions |
| Quit Game button | Exit |

Jumping is automatic when landing on an available platform. Falling below the screen returns the player to the main menu.

## Object-oriented programming

| Principle | Implementation |
|---|---|
| Encapsulation | Private velocities in `Doodler`, private state in `GameEngine`, controlled access via methods |
| Abstraction | `GameObject` declares abstract `render()` and `update()` methods |
| Inheritance | `Doodler` and `Platform` extend `GameObject`; GUI classes extend Swing components |
| Polymorphism | Subclasses override `render()` and `update()`; listener callbacks invoke implementation-specific methods |

## Architecture

```mermaid
flowchart TD
    A[DoodleJumpGame] --> B[GameEngine]
    A --> C[GamePanel]
    A --> D[InputHandler]
    C --> E[MenuPanel]
    D --> B
    C -->|Swing Timer: 16 ms| B
    B --> F[Doodler]
    B --> G[Platform list]
    F --> H[GameObject]
    G --> H
    B -->|Updated state| C
    C --> I[Graphics2D rendering]
```

The Swing timer triggers game logic and repainting. The engine updates player movement, checks collisions, scrolls platforms, updates the score and manages platform spawning. The timer interval is 16 ms (approximately 60 updates per second, subject to scheduling).

## Project structure

```text
Doodle-Jump-Java/
├── src/             # 12 Java source files
├── assets/          # Game sprites and backgrounds
├── docs/            # Architecture and implementation notes
├── .gitignore
├── README.md
├── run_game.bat
└── run_game.sh
```

See [implementation notes](docs/IMPLEMENTATION.md) for class responsibilities and known limitations.

## Artwork preview

| Player | Normal platform | Breakable platform |
|---|---|---|
| ![Player](assets/doodler.png) | ![Normal](assets/platform.png) | ![Breakable](assets/platform-broken.png) |

These are supplied game assets, not gameplay screenshots.

## Future improvements

- Integrate the existing `ScoreManager` with the game and display a leaderboard.
- Improve platform placement, collision handling and deterministic scoring.
- Add sound, difficulty levels and automated gameplay tests.

## Credits and publication

This is an educational recreation, not an official Doodle Jump product. Doodle Jump and its original artwork belong to their respective rights holders. The supplied menu artwork carries a MilanGFX credit. The provenance and redistribution permission of the remaining artwork have not been verified. Verify permissions or replace the assets with original or appropriately licensed artwork before publishing publicly. No software or artwork license is asserted here.
