class Tiles{
  
  int value;
  int xpos; 
  int ypos;
  int size; 
  int tcolor;
  int vcolor;
  
  Tiles(int x, int y, int t, int v){
    xpos = x;
    ypos = y;
    size = 100;
    tcolor = t;
    vcolor = v;
    value = 0;
  }
  
  void display(){
    if (value == 0){
      fill(EmptyBoard);
    }
    else if (value == 2){
      fill(two);
    }
    else if (value == 4){
      fill(four);
    }
    else if (value == 8){
      fill(eight);
    }
    else if (value == 16){
      fill(onesix);
    }
    else if (value == 32){
      fill(threetwo);
    }
    else if (value == 64){
      fill(sixfour);
    }
    else if (value == 128){
      fill(onetwoeight);
    }
    else if (value == 256){
      fill(twofivesix);
    }
    else if (value == 512){
      fill(fiveonetwo);
    }
    else if (value == 1024){
      fill(tentwofour);
    }
    else if (value == 2024){
      fill(twentytwofour);
    }
    else if (value > 2024){
      fill(245,0,0);
    }
    square(xpos,ypos,110);
    if (value == 2 || value == 4){
      fill(#c0ac9c);
    }
    else{
      fill(255);
    }
    textSize(65);
    textAlign(CENTER,CENTER);
    if (value == 0){
      text(' ', xpos + 55 , ypos + 55);
    }
    else{
      text(value, xpos + 55 , ypos + 55);
    }
  }
}
