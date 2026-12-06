
Table data;

float[] xPositions;
float[] yPositions;
float[] circleSizes;

void setup() {
  size(900, 700);
  background(250);

  data =loadTable("adverts.csv", "header");
  xPositions =new float[data.getRowCount()];
  yPositions =new float[data.getRowCount()];
  circleSizes =new float[data.getRowCount()];
  for (int i =0; i < data.getRowCount(); i++) {

    int amount =data.getInt(i, "amount");

    if (amount ==1) {
      circleSizes[i] = 30;
    } else if (amount <= 5) {
      circleSizes[i] =60;
    } else if (amount <=10) {
      circleSizes[i] =100;
    } else {
      circleSizes[i] =150;
    }

    xPositions[i] =random(100, width - 100);
    yPositions[i] =random(100, height - 100);
  }
}

void draw() {
  background(255);

  for (int i =0; i <data.getRowCount(); i++) {

    String advert =data.getString(i, "advert");

    float x =xPositions[i];
    float y =yPositions[i];
    float circleSize =circleSizes[i];

    fill(150, 180, 220);
    noStroke();

    ellipse(x, y, circleSize, circleSize);

    fill(0);
    textAlign(CENTER);
    text(advert, x, y +circleSize /2 +15);
  }
}
