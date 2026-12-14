class Target {
  PVector targetPos;
  

   
  float crosshairPosx = mouseX;
  float crosshairPosy = mouseY;
  

  Target () {
    targetPos = new PVector(random(40, 360), random(40, 280));
    
  }


  void makeTarget () {


    fill(255, 0, 0);
    ellipse(targetPos.x, targetPos.y, 30, 30);
  }

//CITATION: altered from the week 13 pop quiz Target class, Lines 23 - 28
  boolean isMouseOver() {
    if (mouseX > targetPos.x - 15 && mouseX < targetPos.x + 15  && mouseY >targetPos.y - 15  && mouseY < targetPos.y + 15 ) {
      return true;
    } else {
      return false;
    }
  }
  
  

  void hit () {
  }
}
