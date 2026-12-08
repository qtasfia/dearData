Table data;

float[] xPositions;
float[] yPositions;
float[] circleSizes;

void setup() {
  size(1500, 1200);

  data =loadTable("adverts.csv", "header");
  xPositions =new float[data.getRowCount()];
  yPositions =new float[data.getRowCount()];
  circleSizes =new float[data.getRowCount()];
  for (int i =0; i < data.getRowCount(); i++) {

    int amount = data.getInt(i, "transport")
            +data.getInt(i,"online")
            +data.getInt(i,"billboard")
            +data.getInt(i, "shops");
    Advert advert =new Advert(amount);
    circleSizes[i] =advert.circleSize;
    
    boolean overlapping =true;
    
    while (overlapping){

      xPositions[i] =random(100, width - 100);
      yPositions[i] =random(100, height - 100);
      
       overlapping =false;

      for (int j = 0; j < i; j++){

        float distance =dist(
          xPositions[i], yPositions[i],
          xPositions[j], yPositions[j]
        );

        float minDistance=
          (circleSizes[i] + circleSizes[j]) /2 +10;

        if (distance <minDistance) {
          overlapping =true;
          break;
        }
      }
    }
  }
}


void draw() {
  background(255);
  float onlineX =100;
  float billboardX =350;
  float transportX =600;
  float shopsX =850;

  float rectY =50;
  float rectW =150;
  float rectH =80;

  fill(230);
  stroke(0);
  strokeWeight(1);

  rect(onlineX,rectY,rectW,rectH);
  rect(billboardX,rectY,rectW,rectH);
  rect(transportX,rectY,rectW,rectH);
  rect(shopsX,rectY,rectW,rectH);

  fill(0);
  textAlign(CENTER, CENTER);

  text("Online",onlineX + rectW/2,rectY + rectH/2);
  text("Billboards", billboardX +rectW/2, rectY + rectH/2);
  text("Public Transport",transportX +rectW/2,rectY +rectH/2);
  text("Shops", shopsX +rectW/2, rectY +rectH/2);

    for (int i =0; i<data.getRowCount(); i++) {

      String advert =data.getString(i, "advert");

      float x =xPositions[i];
      float y =yPositions[i];
      float circleSize =circleSizes[i];

      String category = data.getString(i, "category");

  if (category.equals("media")) {
    fill(201,77,255);       
}  else if (category.equals("food")) {
    fill(255,193,77);      
} else if (category.equals("beauty")) {
    fill(150, 180, 220);      
} else if (category.equals("service")) {
    fill(76,234,82);       
} else if (category.equals("clothing")) {
    fill(206,59,59);         
} else {
    fill(0,137, 129); 
}

noStroke();
ellipse(x, y, circleSize, circleSize);
    noStroke();

    ellipse(x, y, circleSize, circleSize);

    fill(0);
    textAlign(CENTER);
    text(advert, x, y +circleSize /2 +15);
  }
}
class Advert {

  float circleSize;

  Advert(int amount) {

    if (amount == 1) {
      circleSize = 35;
    } else if (amount <= 5) {
      circleSize = 60;
    } else if (amount <= 10) {
      circleSize = 100;
    } else if (amount <= 25) {
      circleSize = 120;
    } else {
      circleSize = 250;
    }
  }
}
