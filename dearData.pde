Table data;

void setup() {
  size(900, 700);
  background(250);

  data = loadTable("adverts.csv", "header");
}
void draw() {
  background(255);

  for (int i =0; i <data.getRowCount(); i++) {

    String advert = data.getString(i, "advert");
    int amount = data.getInt(i, "amount");

    float circleSize;

    if (amount ==1) {
      circleSize =30;
    } else if (amount <=5) {
      circleSize =60;
    } else if (amount <=10) {
      circleSize =100;
    } else {
      circleSize =150;
    }

    float x =100 +(i % 4) * 180;
    float y =120 +(i / 4) * 180;

    fill(150, 180, 220);
    noStroke();
    ellipse(x, y, circleSize, circleSize);

    fill(0);
    textAlign(CENTER);
    text(advert, x, y +circleSize /2 +15);
  }
}
