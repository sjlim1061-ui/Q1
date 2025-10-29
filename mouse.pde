void mice(float x, float y, float d, boolean alive) {
  fill(255);
  ellipse(x, y, d*6, d*4); // body
  if (alive) {
    ellipse(x-d*3, y-d, d*4, d*2); // head
    circle(x-2*d, y-3*d, d*3); // ear
    fill(0);
    circle(x-d*5, y-d, d); // nose
    circle(x-d*3, y-d, 0.5*d); // eye
    line(x+3*d, y, x+5*d, y); // tail
  } else{ // dead mouse
    ellipse(x-d*3, y-d, d*2, d*4); // head
    circle(x-2*d, y-3*d, d*3); // ear
    fill(0);
    circle(x-d*3, y+1.5*d, d); // nose
    noFill();
    arc(x-d*3, y, d, 0.5*d,0,PI); // eye
    line(x+3*d, y, x+5*d, y+2*d); // tail
  }
}
