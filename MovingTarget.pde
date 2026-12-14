class MovingTarget {
  PVector targetVel;
  PVector targetAcl;
  PVector movingPos;
  
 MovingTarget() {
   targetVel = new PVector(random(1,5),random(1,5));
   targetAcl = new PVector();
   movingPos = new PVector(random(60,240), random(60,240) );
   
   
 }
  
  void move() {
    movingPos.add(targetVel); 
    
  }
  void makeMovingTarget() {
    fill(0,255,0);
    ellipse(movingPos.x, movingPos.y, 30, 30); 
  }
  //CITATION: altered from the week 13 pop quiz Target class, Lines 23 - 28
  boolean isMouseOver1() {
    if (mouseX > movingPos.x - 15 && mouseX < movingPos.x + 15  && mouseY >movingPos.y - 15  && mouseY < movingPos.y + 15 ) {
      return true;
    } else {
      return false;
    }
  }
  
}
