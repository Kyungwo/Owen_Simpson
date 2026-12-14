

void setup () {
  size (400,400) ;
  background(255);
  ellipseMode(CENTER);
  
  
}



void draw () {
   background(255);
  
  //code for crosshair 
  fill(255);
  stroke(255,0,0);
  strokeWeight(5);
  ellipse(mouseX,mouseY,20,20);
  strokeWeight(2);
  line(mouseX -7, mouseY - 7, mouseX+7, mouseY +7);
 line(mouseX +7, mouseY - 7, mouseX-7, mouseY +7);
  
  
} 
