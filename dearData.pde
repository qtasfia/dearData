void setup() {
  size(800, 800);
  background(255);
  data = loadTable("adverts.csv", "header");
}
void draw() {
  fill(255,0,0);
  ellipse(200, 200, 100, 100);
  fill(0,255,0);
  ellipse(400, 200, 100, 100);
  fill(0,0,255);
  ellipse(600, 200, 100, 100);
  fill(255,355,0);
  ellipse(200, 400, 100, 100);
  fill(154,21,211);
  ellipse(400, 400, 100, 100);
  fill(237,29,211);
  ellipse(600, 400, 100, 100);
}
