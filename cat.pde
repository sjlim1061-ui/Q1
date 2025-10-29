void cat(float x,float y, float d){
  fill(255,255,0);
  circle(x-3.5*d,y-3.5*d,2*d);// ear
  circle(x+3.5*d,y-3.5*d,2*d);// ear
  circle(x,y,d*10); // face
  fill(0);
  rect(x-3*d,y-2.5*d,6*d,0.5*d);
  rect(x-3*d,y-1.5*d,6*d,0.5*d);
  circle(x-2*d,y,d); // eye
  circle(x+2*d,y,d); // eye
  rect(x-0.25*d,y,0.5*d,d); // nose
  fill(255,0,0);
  arc(x,y+d*2.5,4*d,3*d,PI,2*PI);//mouth
}
