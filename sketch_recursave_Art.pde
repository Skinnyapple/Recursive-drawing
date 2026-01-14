void setup() {
  size(900, 700);
  background(0);
  noFill();
  stroke(255);
  strokeWeight(1);
  smooth();

  translate(width/2, height/2);

  // Big Circle
  float startRadius = min(width, height) / 2.0;
  drawCircle(startRadius);
}

void draw() {
}

void drawCircle(float radius) {
  if (radius < 1) return; // stop when pixels can't load any more

  // circle
  ellipse(0, 0, radius * 2, radius * 2);

  // Square 
  float squareSize = radius * sqrt(2);
  drawSquare(squareSize); 
}

void drawSquare(float size) {
  if (size < 1) return; // stop when pixels can't load anymore

  rectMode(CENTER);
  rect(0, 0, size, size);

  // Circles in the Squares
  float newRadius = size / 2;
  drawCircle(newRadius);
}

