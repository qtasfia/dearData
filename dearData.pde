Table data;

float[] xPositions;
float[] yPositions;
float[] circleSizes;

int screen =0;
boolean showInterest =false;
boolean showNames =false;

void setup() {
  size(1220, 1045);

  data =loadTable("adverts.csv", "header");
  xPositions =new float[data.getRowCount()];
  yPositions =new float[data.getRowCount()];
  circleSizes =new float[data.getRowCount()];
  for (int i =0; i <data.getRowCount(); i++) {

    int amount =data.getInt(i, "transport ")
            +data.getInt(i, "online")
            + data.getInt(i, "billboard")
            + data.getInt(i, "shops");
    Advert advert =new Advert(amount);
    circleSizes[i] =advert.circleSize;
    
    boolean overlapping =true;

while (overlapping) {
  xPositions[i] =random(100, width -100);
  yPositions[i] =random(100, height -250);

  overlapping =false;

  if (xPositions[i] +circleSizes[i]/2 >350 &&
      xPositions[i] -circleSizes[i]/2 <490 &&
      yPositions[i] +circleSizes[i]/2 >250 &&
      yPositions[i] -circleSizes[i]/2 <330) {
    overlapping =true;}

  if (xPositions[i] +circleSizes[i]/2 >750 &&
      xPositions[i] -circleSizes[i]/2 <890 &&
      yPositions[i] +circleSizes[i]/2 >250 &&
      yPositions[i] -circleSizes[i]/2 <330) {
    overlapping = true;}

  if (xPositions[i] +circleSizes[i]/2 >350 &&
      xPositions[i] -circleSizes[i]/2 <490 &&
      yPositions[i]  +circleSizes[i]/2 >550 &&
      yPositions[i] -circleSizes[i]/2 <630) {
    overlapping = true;}

  if (xPositions[i] +circleSizes[i]/2 >750 &&
      xPositions[i] -circleSizes[i]/2 <890 &&
      yPositions[i] +circleSizes[i]/2 >550 &&
      yPositions[i] -circleSizes[i]/2 <630) {
    overlapping =true;}

  for (int j =0; j <i; j++) {
    float distance =dist(
      xPositions[i],yPositions[i],
      xPositions[j],yPositions[j]);

    float minDistance=
      (circleSizes[i] +circleSizes[j]) /2 +11;

    if (distance <minDistance) {
      overlapping =true;
      break;
    }
  }}}}


void draw(){
  background(255);
  if (screen >0){
    drawInterestScreen();
    return;
  }
  for (int i = 0; i <data.getRowCount(); i++){

  float x =xPositions[i];
  float y =yPositions[i];
  float r =circleSizes[i] /2;

  int onlineCount =data.getInt(i, "online");
  int billboardCount =data.getInt(i, "billboard");
  int transportCount =data.getInt(i, "transport ");
  int shopsCount =data.getInt(i, "shops");

  if (onlineCount >0){
    stroke(60, 130, 230, 150);
    strokeWeight(constrain(onlineCount, 1, 8));
    line(420, 290, x - r * 0.7, y - r * 0.7);}

  if (billboardCount >0) {
    stroke(240, 150, 50, 150);
    strokeWeight(constrain(billboardCount, 1, 8));
    line(820, 290, x + r * 0.7, y - r * 0.7);}

  if (transportCount >0) {
    stroke(250, 82, 198, 150);
    strokeWeight(constrain(transportCount, 1, 8));
    line(420, 590, x - r * 0.7, y + r * 0.7);}

  if (shopsCount > 0) {
    stroke(60, 180, 100, 150);
    strokeWeight(constrain(shopsCount, 1, 8));
    line(820, 590, x + r * 0.7, y + r * 0.7);
  }}
  float onlineX =350;
float billboardX =750;
float transportX =350;
float shopsX =750;

float onlineY =250;
float billboardY =250;
float transportY =550;
float shopsY =550;

float rectW =140;
float rectH =80;

for (int i =0; i < data.getRowCount(); i++) {

  float x =xPositions[i];
  float y =yPositions[i];

  String interest =data.getString(i, "interest");

  float thickness =1;

  if (interest.equals("no")) {
    thickness =1;
  } else if (interest.equals("slightly")) {
    thickness =2;
  } else if (interest.equals("mostly")){
    thickness =5;
  } else if (interest.equals("fully")){
    thickness =8;}

  strokeWeight(thickness);

  if (data.getInt(i, "online") >0){
    stroke(60, 130, 230, 150);
    line(420, 290, x, y);}

  if (data.getInt(i, "billboard") >0){
    stroke(240, 150, 50, 150);
    line(820, 290, x, y);}

  if (data.getInt(i, "transport ") >0){
    stroke(250, 82, 198, 150);
    line(420, 590, x, y);}

  if (data.getInt(i, "shops") >0) {
    stroke(60, 180, 100, 150);
    line(820, 590, x, y);}
}
noStroke();
fill(60, 130, 230);
rect(onlineX, onlineY, rectW, rectH);

fill(240, 150, 50);
rect(billboardX, billboardY, rectW, rectH);

fill(250, 82, 198);
rect(transportX, transportY, rectW, rectH);

fill(60, 180, 100);
rect(shopsX, shopsY, rectW, rectH);

fill(0);
textAlign(CENTER, CENTER);

text("Online", onlineX +rectW/2, onlineY + rectH/2);
text("Billboards", billboardX +rectW/2, billboardY +rectH/2);
text("Public Transport", transportX +rectW/2, transportY +rectH/2);
text("Shops", shopsX +rectW/2, shopsY +rectH/2);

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
    fill(0,137, 129); }

noStroke();
ellipse(x, y, circleSize, circleSize);
    noStroke();

    ellipse(x, y, circleSize, circleSize);

    if (showNames) {
    fill(0);
    textAlign(CENTER);
    text(advert, x, y +circleSize /2 +15);}}}

void drawInterestScreen() {

  background(255);

  fill(0);
  textAlign(CENTER);
  textSize(25);
  String[] categories ={
  "media", "food", "beauty", "service", "clothing", "tech"};

  String currentCategory =categories[screen - 1];

  text(currentCategory.toUpperCase() + " - INTEREST",
     width/2, 50);

  textSize(14);
  text("I = Interest levels",
       width/2, 80);

  for (int i =0; i <data.getRowCount(); i++) {

    float x =xPositions[i];
    float y =yPositions[i];
    float circleSize =circleSizes[i];

    String advert =data.getString(i, "advert");
    String category =data.getString(i, "category");
    if (!category.equals(currentCategory)) {
      continue;
  }
    String interest =data.getString(i, "interest");

    float beamLength =15;
    float beamThickness =1;
    float beamOpacity = 60;

    if (interest.equals("no")) {
      beamLength = 15;
      beamThickness = 1;
      beamOpacity = 60;
    }
    else if (interest.equals("slightly")) {
      beamLength =45;
      beamThickness =2;
      beamOpacity =100;
    }
    else if (interest.equals("mostly")) {
      beamLength =90;
      beamThickness =4;
      beamOpacity =160;
    }
    else if (interest.equals("fully")) {
      beamLength =140;
      beamThickness =7;
      beamOpacity =220;
    }

    if (category.equals("media")) {
      stroke(201, 77, 255, beamOpacity);
      fill(201, 77, 255);
    }
    else if (category.equals("food")) {
      stroke(255, 193, 77, beamOpacity);
      fill(255, 193, 77);
    }
    else if (category.equals("beauty")) {
      stroke(150, 180, 220, beamOpacity);
      fill(150, 180, 220);
    }
    else if (category.equals("service")) {
      stroke(76, 234, 82, beamOpacity);
      fill(76, 234, 82);
    }
    else if (category.equals("clothing")) {
      stroke(206, 59, 59, beamOpacity);
      fill(206, 59, 59);
    }
    else {
      stroke(0, 137, 129, beamOpacity);
      fill(0, 137, 129);}

    strokeWeight(beamThickness);
    line(x, y, x, y -beamLength);

    noStroke();
    ellipse(x, y, circleSize, circleSize);

    fill(0);
    textSize(12);
    text(advert, x, y +circleSize/2 + 5);

    if (showInterest) {
      text(interest, x, y -beamLength -15);
    }}}

class Advert {

  float circleSize;

  Advert(int amount) {

  if (amount <=5) {
    circleSize =32;
  } else if (amount <=10) {
    circleSize =70;
  } else if (amount <=15) {
    circleSize =90;
  } else if (amount <=25) {
    circleSize =100;
  } else {
    circleSize =150;}}}
    
void keyPressed() {

  if (key ==' ') {
    screen++;

    if (screen >6) {
      screen = 0;}}

  if (key =='i' ||key =='I') {
    showInterest =!showInterest;}

  if (key =='a' ||key =='A') {
    showNames =!showNames;}}
