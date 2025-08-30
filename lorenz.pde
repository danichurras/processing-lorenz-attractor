import peasy.*;


float x = 1;
float y = 1;
float z = 1;

float a = 10;
float b = 8/3;
float c = 28;

ArrayList<PVector> points = new ArrayList<PVector>();

PeasyCam cam;

void setup() {
  size(1280, 720, P3D);
  colorMode(HSB);
  cam = new PeasyCam(this, 500);
}

void draw() {
  background(0);
  float dt = 0.01;
  float dx = (a * (y - x)) * dt;
  float dy = (x * (c - z) - y) * dt;
  float dz = (x * y - (b * z)) * dt;
  x = x + dx;
  y = y + dy;
  z = z + dz;

  points.add(new PVector(x, y, z));

  translate(0, 0, -80);
  scale(5);
  stroke(255);
  noFill();

  float hu = 0;
  beginShape();
  for (PVector v : points) {
    stroke(hu, 255, 255, 200);
    vertex(v.x, v.y, v.z);

    hu+=0.1;
    if (hu > 255) {
      hu= 0;
    }
  }
  endShape();
}
