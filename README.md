# Image Generation Processing

A collection of generative art sketches created with Processing, featuring procedural planet generation and interactive UI elements.

## Sketches

### 🪐 Planet Generator (`planet/`)
Procedurally generates realistic planets with:
- Terrain generation using Perlin noise (oceans, land, mountains, ice caps)
- Atmospheric cloud layers with realistic shadows
- Axial tilt simulation for polar ice caps
- Starfield background with shooting stars
- Atmospheric glow effects

**Output:** `planet/planet.png`

### ❌ Error Window Generator (`error2/`)
Creates Windows-style error message cascades:
- Random error window positioning
- Multiple error message types
- Success message when maximum windows reached
- Classic Windows 1.0/2.0 aesthetic
- Automatic wallpaper generation

**Output:** `error2/wallpaper.png`

## Getting Started

### Prerequisites
- [Processing 3.x or 4.x](https://processing.org/download/)
- Processing IDE or command-line tools

### Running the Sketches

#### Using Processing IDE
1. Download and install Processing
2. Open Processing IDE
3. Open either `planet/planet.pde` or `error2/error2.pde`
4. Click the Run button (▶️)

#### Using Command Line
```bash
# Run planet generator
processing --run planet/planet.pde

# Run error window generator
processing --run error2/error2.pde
```

### Outputs
- **Planet sketch**: Generates `planet.png` on first run
- **Error sketch**: Generates `wallpaper.png` when maximum windows are reached

## Code Style

This project follows the guidelines in [AGENTS.md](./AGENTS.md), including:
- Processing-specific naming conventions
- Function organization patterns
- Performance optimization tips
- Style guidelines for creative coding

## Development

### Project Structure
```
image-gen-processing/
├── planet/
│   ├── planet.pde          # Main planet generation sketch
│   └── planet.png          # Generated output (auto-created)
├── error2/
│   ├── error2.pde          # Error window generator sketch
│   └── wallpaper.png       # Generated output (auto-created)
├── AGENTS.md               # Development guidelines for agents
├── README.md               # This file
└── .gitignore              # Git ignore rules
```

### Customization
- **Planet**: Adjust `axialTilt`, `planetSize`, noise parameters for different effects
- **Error Windows**: Modify `errorMessages`, `maxWindows`, spawn rates

### Performance Tips
- Use smaller canvas sizes during development
- Comment out expensive operations while iterating
- Use `randomSeed()` for reproducible results
- Leverage Processing's real-time feedback


## License

This project is open source and available under the MIT License.

## Tools Used

- [Processing](https://processing.org/) - Creative coding framework