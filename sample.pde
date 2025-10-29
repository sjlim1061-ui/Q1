float [] xx,yy,dd,vx,vy;
float cx,cy,cd;
boolean []live;
int N = 3, Nmax = 10,Ncatch=0;
void setup(){
  size(600,400);
  xx = new float[N];
  yy = new float[N];
  dd = new float[N];
  vx = new float[N];
  vy = new float[N];
  live = new boolean[N];
  init();
  textSize(40);
}
void draw(){
  background(0,255,255);
  move();
  checkCatch();
  for(int i=0; i<N; i++){
  mice(xx[i],yy[i],dd[i],live[i]);
  }
  cat(cx,cy,cd);
}
void init(){
  for(int i=0; i<N; i++){
  xx[i] = random(width);
  yy[i] = random(height);
  vx[i] = random(3,5);
  vy[i] = random(3,5);
  dd[i] = random(5,7);
  live[i] = true;
  }
  cd = 7;
  cx = random(width);
  cy = random(height);
  Ncatch = 0;
}
 void mouseDragged(){
  cx = mouseX;
  cy = mouseY;
}
void move(){
  for(int i=0; i<N; i++){
  xx[i] += vx[i];
  yy[i] += vy[i];
  if(xx[i]<0 || xx[i]>width) vx[i] = -vx[i];
  if(yy[i]<0 || yy[i]>height) vy[i] = -vy[i];
  }// for
}
void checkCatch(){
  for(int i=0; i<N; i++){
  if(live[i]){
    if(dist(xx[i],yy[i],cx,cy)<(dd[i]+cd)*2){
      live[i] = false;
      vx[i] = vy[i] = 0;
      Ncatch++;
    } // dist
  } // live
  } // N
  text(Ncatch + "/"+N,width-100,100);
}
