PGraphics planetSurface;
PGraphics planetClouds;
int planetSize = 300;
float radius = planetSize / 2;

// The tilt angle of the planet's axis (radians)
// PI/6 is approx 30 degrees. Negative tilts top-left.
float axialTilt = PI / 7; 

void setup() {
  size(600, 900);
  
  planetSurface = createGraphics(planetSize, planetSize);
  planetClouds = createGraphics(planetSize, planetSize);
  
  generateSurface();
  generateClouds();
}

void draw() {
  background(5, 8, 20);

  // 1. Static Background Stars
  randomSeed(99); 
  noStroke();
  for (int i = 0; i < 200; i++) {
    float x = random(width);
    float y = random(height);
    float s = random(0.5, 2.5);
    fill(255, random(100, 255));
    ellipse(x, y, s, s);
  }

  // 2. Static Shooting Stars
  drawShootingStars();

  // 3. Draw Planet Layers
  imageMode(CENTER);
  image(planetSurface, width/2, height/2);
  image(planetClouds, width/2, height/2);

  // 4. Atmosphere
  blendMode(SCREEN);
  noStroke();
  fill(80, 150, 255, 20);
  ellipse(width/2, height/2, planetSize + 50, planetSize + 50);
  fill(135, 206, 250, 40); 
  ellipse(width/2, height/2, planetSize + 10, planetSize + 10);
  blendMode(BLEND);

  noLoop(); // Freeze the image
  save("planet.png");
}

// --- GENERATION FUNCTIONS ---

void generateSurface() {
  planetSurface.beginDraw();
  planetSurface.loadPixels();
  float cx = planetSize / 2;
  float cy = planetSize / 2;

  for (int x = 0; x < planetSize; x++) {
    for (int y = 0; y < planetSize; y++) {
      float d = dist(x, y, cx, cy);
      
      if (d < radius) {
        
        // --- ROTATION LOGIC ---
        // Calculate relative position
        float dx = x - cx;
        float dy = y - cy;
        
        // Rotate coordinates to simulate axial tilt
        // This makes the "top" of the noise map move to the left
        float rx = dx * cos(axialTilt) - dy * sin(axialTilt);
        float ry = dx * sin(axialTilt) + dy * cos(axialTilt);
        
        // Map rotated coordinates back to positive range for noise
        float noiseX = rx + cx;
        float noiseY = ry + cy;
        
        // Generate Terrain based on ROTATED coordinates
        float n = noise(noiseX * 0.01, noiseY * 0.01, 0);
        color terrainColor;

        if (n < 0.45) terrainColor = color(10, 50, 120);       // Deep Ocean
        else if (n < 0.50) terrainColor = color(0, 100, 200);  // Shallow Water
        else if (n < 0.55) terrainColor = color(237, 201, 175);// Sand
        else if (n < 0.75) terrainColor = color(34, 139, 34);  // Grass
        else if (n < 0.85) terrainColor = color(85, 107, 47);  // Forest
        else terrainColor = color(139, 137, 137);              // Mountain Rock

        // --- REALISTIC POLE LOGIC ---
        // We check how far 'ry' (rotated Y) is from the center
        // If it's far from center, we are near the poles
        float distFromCenterY = abs(ry);
        
        // Map distance to a blending factor (0 to 1)
        // We start blending ice at 70% of the radius towards the edge
        float iceFactor = map(distFromCenterY, radius * 0.7, radius, 0, 1);
        iceFactor = constrain(iceFactor, 0, 1);
        
        // Smoothly blend terrain color with Ice/Snow color
        color c = lerpColor(terrainColor, color(240, 250, 255), iceFactor);

        // Apply Sphere Shadow
        float shadowFactor = map(d, 0, radius, 1.4f, 0.2f);
        c = applyBrightness(c, shadowFactor);
        
        planetSurface.pixels[x + y * planetSize] = c;
      } else {
        planetSurface.pixels[x + y * planetSize] = color(0, 0);
      }
    }
  }
  planetSurface.updatePixels();
  planetSurface.endDraw();
}

void generateClouds() {
  planetClouds.beginDraw();
  planetClouds.loadPixels();
  float cx = planetSize / 2;
  float cy = planetSize / 2;

  for (int x = 0; x < planetSize; x++) {
    for (int y = 0; y < planetSize; y++) {
      float d = dist(x, y, cx, cy);
      
      if (d < radius) {
        
        // Apply same rotation so clouds align with tilted planet
        float dx = x - cx;
        float dy = y - cy;
        float rx = dx * cos(axialTilt) - dy * sin(axialTilt);
        float ry = dx * sin(axialTilt) + dy * cos(axialTilt);
        float noiseX = rx + cx;
        float noiseY = ry + cy;

        float n = noise(noiseX * 0.02, noiseY * 0.02, 100);
        
        if (n > 0.40) { 
          float alpha = map(n, 0.40, 0.8, 0, 220); 
          
          // Cloud shadow
          float shadowFactor = map(d, 0, radius, 1.0f, 0.3f);
          int r = (int)(255 * shadowFactor);
          int g = (int)(255 * shadowFactor);
          int b = (int)(255 * shadowFactor);
          
          planetClouds.pixels[x + y * planetSize] = color(r, g, b, alpha);
        } else {
          planetClouds.pixels[x + y * planetSize] = color(0, 0);
        }
      } else {
        planetClouds.pixels[x + y * planetSize] = color(0, 0);
      }
    }
  }
  planetClouds.updatePixels();
  planetClouds.endDraw();
}

void drawShootingStars() {
  int starCount = (int)random(5, 10);
  randomSeed(1234); 
  
  for (int i = 0; i < starCount; i++) {
    float x1 = random(width);
    float y1 = random(height);
    float len = random(30, 80);
    float angle = random(TWO_PI);
    float x2 = x1 + cos(angle) * len;
    float y2 = y1 + sin(angle) * len;
    
    strokeWeight(2);
    for (int j = 0; j < 10; j++) {
      float alpha = map(j, 0, 10, 255, 0);
      stroke(255, alpha);
      float lerpAmt = j / 10.0;
      float tx1 = lerp(x1, x2, lerpAmt);
      float ty1 = lerp(y1, y2, lerpAmt);
      float tx2 = lerp(x1, x2, lerpAmt + 0.1);
      float ty2 = lerp(y1, y2, lerpAmt + 0.1);
      line(tx1, ty1, tx2, ty2);
    }
  }
}

color applyBrightness(color c, float factor) {
  int r = (int)constrain(red(c) * factor, 0, 255);
  int g = (int)constrain(green(c) * factor, 0, 255);
  int b = (int)constrain(blue(c) * factor, 0, 255);
  return color(r, g, b);
}
