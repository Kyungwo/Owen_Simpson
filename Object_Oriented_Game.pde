MovingTarget[] movingTarget = new MovingTarget[3];
Target[] targets = new Target[10];

float score;
float targetsUp = 9;

void setup () {
  size (400, 400) ;
  background(255);
  ellipseMode(CENTER);
  for (int i = 0; i<movingTarget.length; i++) {
    movingTarget[i] = new MovingTarget();
  }
  for (int i = 0; i<targets.length; i++) {
    targets[i] = new Target();
  }
}




void draw () {
  background(255);

  makeCrosshair();
  targetSpawn();
}

void targetSpawn () {

  for (int i = 0; i<10; i++ ) {

    if (targets[i] == null) {
      targets[i] = new Target();
    }
    targets[i].makeTarget();
  }
  for (int i = 0; i<3; i++ ) {
    if (movingTarget[i] == null) {
      movingTarget[i] = new MovingTarget();
    }
    movingTarget[i].makeMovingTarget();
  }
}


void makeCrosshair () {
  //code for crosshair

  fill(255);
  stroke(255, 0, 0);
  strokeWeight(5);
  ellipse(mouseX, mouseY, 20, 20);
  strokeWeight(2);
  line(mouseX -7, mouseY - 7, mouseX+7, mouseY +7);
  line(mouseX +7, mouseY - 7, mouseX-7, mouseY +7);
}

void mousePressed() {
  for (int i = targets.length - 1; i >= 0; i--) {
    if (targets[i] != null && targets[i].isMouseOver() == true) {
      targets[i] = null;
    }
  }

  for (int i = movingTarget.length - 1; i >= 0; i--) {
    if (movingTarget[i] != null && movingTarget[i].isMouseOver1() == true) {
      movingTarget[i] = null;
    }
  }
}
