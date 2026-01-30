// ---------------- GLOBALS ----------------
PFont uiFont;

final int WINDOW_W = 1920;
final int WINDOW_H = 1080;

final int BOX_W = 175;
final int BOX_H = 125;
final int HEADER_H = 20;

final int SHADOW_BIG = 6;
final int SHADOW_SMALL = 4;

ArrayList<ErrorWindow> windows = new ArrayList<ErrorWindow>();
int maxWindows = 300;

int expected = windows.size();
int drawn = 0;

boolean showSuccess = true;
boolean saved = false;

// random error messages
String[] errorMessages = {
  "Fatal error",
  "Access denied",
  "Unknown exception",
  "File not found",
  "Stack overflow",
  "Memory leak detected",
  "Operation failed",
  "Segmentation fault"
};

// success message
String successMessage = "Operation completed\nsuccessfully.";

// ---------------- SETTINGS ----------------
void settings() {
  size(WINDOW_W, WINDOW_H);
}

// ---------------- SETUP ----------------
void setup() {
  uiFont = createFont("Consolas", 16, true);
  textFont(uiFont, 16);

  for (int i = 0; i < 3; i++) {
    spawnRandomWindow();
  }
}

// ---------------- DRAW ----------------
void draw() {
  background(225);

  if (windows.size() < maxWindows && random(1) < 0.02) {
    spawnRandomWindow();
  }

  // error windows
  for (ErrorWindow w : windows) {
    drawWindow(
      w.cx, w.cy, BOX_W, BOX_H,
      w.title,
      w.message,
      color(255),
      color(80, 80, 80),
      "!_OK",
      color(255),
      true
    );
    drawn++;
  }

  // success window (on top)
  if (showSuccess) {
    
    
  }
  if (windows.size() == maxWindows && !saved) {
    drawWindow(
      WINDOW_W/2, WINDOW_H/2,
      BOX_W + 60, BOX_H,
      "SUCCESS",
      successMessage,
      color(120, 200, 120),
      color(80, 160, 80),
      "OK",
      color(200, 255, 200),
      false
    );
    save("wallpaper.png");
    saved = true;
    println("Saved wallpaper.");
  }
}

// ---------------- SPAWN RANDOM WINDOW ----------------
void spawnRandomWindow() {
  float cx = random(BOX_W/2, WINDOW_W - BOX_W/2);
  float cy = random(HEADER_H/2 + BOX_H/2, WINDOW_H - BOX_H/2);

  String title = "_error_" + int(random(1000, 9999)) + ".exe";
  String msg = errorMessages[int(random(errorMessages.length))];

  windows.add(new ErrorWindow(cx, cy, title, msg));
}

// ---------------- ERROR WINDOW CLASS ----------------
class ErrorWindow {
  float cx, cy;
  String title;
  String message;

  ErrorWindow(float cx, float cy, String title, String message) {
    this.cx = cx;
    this.cy = cy;
    this.title = title;
    this.message = message;
  }
}

// ---------------- DRAW WINDOW ----------------
void drawWindow(
  float cx, float cy, float w, float h,
  String headerText,
  String bodyText,
  color boxColor, color headerColor,
  String buttonText, color buttonColor,
  boolean showClose
) {
  float headerY = cy - h/2 + HEADER_H/2;

  // shadow
  pushStyle();
  rectMode(CENTER);
  noStroke();
  fill(180);
  rect(cx + SHADOW_BIG, cy + SHADOW_BIG, w, h);
  popStyle();

  // main box
  pushStyle();
  rectMode(CENTER);
  stroke(0);
  fill(boxColor);
  rect(cx, cy, w, h);

  // header
  fill(headerColor);
  rect(cx, headerY, w, HEADER_H);
  popStyle();

  // header text
  pushStyle();
  textFont(uiFont, 12);
  fill(255);
  textAlign(LEFT, CENTER);
  text(headerText, cx - w/2 + 8, headerY);
  popStyle();

  // close button
  if (showClose) {
    drawCloseButton(cx + w/2 - HEADER_H/2, headerY);
  }

  // body text
  drawBodyText(cx, cy, w, h, bodyText);

  // button
  pushStyle();
  rectMode(CENTER);
  stroke(0);
  fill(buttonColor);
  rect(cx, cy + h/4, 50, 25);

  fill(0);
  textFont(uiFont, 14);
  textAlign(CENTER, CENTER);
  text(buttonText, cx, cy + h/4);
  popStyle();
}

// ---------------- BODY TEXT ----------------
void drawBodyText(float cx, float cy, float w, float h, String txt) {
  pushStyle();
  textFont(uiFont, 14);
  fill(0);
  textAlign(CENTER, CENTER);

  float textY = cy - h/2 + HEADER_H + (h - HEADER_H) / 2 - 10;
  text(txt, cx, textY);

  popStyle();
}

// ---------------- CLOSE BUTTON ----------------
void drawCloseButton(float cx, float cy) {
  pushStyle();
  rectMode(CENTER);
  stroke(0);
  fill(255);
  rect(cx, cy, HEADER_H, HEADER_H);

  strokeWeight(2);
  line(cx - 6, cy - 6, cx + 6, cy + 6);
  line(cx - 6, cy + 6, cx + 6, cy - 6);
  popStyle();
}
