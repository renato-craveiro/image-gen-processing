# AGENTS.md

## Project Overview
This is a Processing-based creative coding project focused on generative image creation. The codebase contains two main sketches:
- `planet/` - Procedurally generated planet with terrain, clouds, and atmospheric effects
- `error2/` - Windows-style error message generator with UI elements

## Build/Test Commands

### Running Sketches
Processing sketches are run using the Processing IDE or command-line:

```bash
# Run planet sketch
processing --run planet/planet.pde

# Run error window sketch  
processing --run error2/error2.pde

# Alternative: Open sketches in Processing IDE for interactive development
```

### Testing
No automated test framework is configured. Testing is done visually by running sketches and verifying output.

### Output Files
- `planet/planet.png` - Generated planet image (created on first run)
- `error2/wallpaper.png` - Generated error wallpaper (created when windows reach max)

## Code Style Guidelines

### Language & Framework
- **Language**: Processing (Java-based)
- **Structure**: Single `.pde` files per sketch with tab organization for larger projects
- **Processing Version**: Compatible with Processing 3.x and 4.x

### Naming Conventions
- **Variables**: `camelCase` (e.g., `planetSize`, `axialTilt`)
- **Constants**: `UPPER_SNAKE_CASE` with `final` modifier (e.g., `WINDOW_W`, `BOX_H`)
- **Functions**: `camelCase` with descriptive verbs (e.g., `generateSurface()`, `drawShootingStars()`)
- **Classes**: `PascalCase` (e.g., `ErrorWindow`)
- **Comments**: Use `--- SECTION ---` dividers for major function groups

### Code Organization
```processing
// ---------------- GLOBALS ----------------
// Global variables and constants

// ---------------- SETTINGS ----------------
void settings() {
  // Size and display setup
}

// ---------------- SETUP ----------------  
void setup() {
  // One-time initialization
}

// ---------------- DRAW ----------------
void draw() {
  // Main render loop
}

// ---------------- HELPER FUNCTIONS ----------------
// Additional functions and classes
```

### Import & Library Usage
- Processing core functions are available globally
- No explicit imports needed for built-in Processing functions
- Use `PFont`, `PGraphics`, `ArrayList` as needed from Processing core

### Variable Declarations
- Declare variables at top of file in logical groups
- Use `final` for constants that won't change
- Initialize variables where declared when possible

### Function Organization
- Keep functions focused on single responsibilities
- Group related functions together with comment headers
- Use descriptive parameter names
- Return types should match expected data (color, float, int, void)

### Processing-Specific Guidelines
- Use `pushStyle()`/`popStyle()` for temporary style changes
- Set drawing modes before using (e.g., `rectMode(CENTER)`, `imageMode(CENTER)`)
- Call `loadPixels()`/`updatePixels()` when manipulating pixel arrays
- Use `noLoop()` for static images that only render once
- Use `save()` to output generated images

### Error Handling
- Processing has minimal error handling built-in
- Use `constrain()` and `map()` for value bounds checking
- Validate array access with length checks
- Use conditional checks before accessing object properties

### Performance Considerations
- Cache expensive calculations in variables
- Use `randomSeed()` for reproducible random generation
- Minimize pixel operations - batch when possible
- Consider frame rate for animated sketches vs static output

### Code Comments
- Use section dividers with `// ---------------- SECTION ----------------`
- Add brief comments explaining complex algorithms
- Document magic numbers and thresholds
- Explain coordinate transformations and mathematical operations

### File Organization
- Each sketch in its own directory
- Main file named after sketch directory (e.g., `planet/planet.pde`)
- Include generated assets in same directory
- Keep supporting files (images, fonts) with respective sketches

## Development Workflow
1. Open sketch directory in Processing IDE
2. Run to test visual output
3. Iterate on parameters and algorithms
4. Use `save()` to capture final results
5. Commit both code and generated outputs when satisfied

## Processing Tips
- Use `println()` for debugging during development
- Leverage Processing's immediate visual feedback
- Test with smaller canvas sizes during development
- Use `randomSeed()` for consistent reproducible results
- Comment out expensive operations during iteration