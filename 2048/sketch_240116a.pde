color Board = #c0ac9c;
color EmptyBoard = #d0bcb4;
color Tile = #FFE5BD;
color two = #f0e4cc;
color four = #f0e4cc;
color eight = #f8b47c;
color onesix = #f89464;
color threetwo = #f87c5c;
color sixfour = #f85c3c;
color onetwoeight = #f0d474;
color twofivesix = #f0cc64;
color fiveonetwo = #f0cc54 ;
color tentwofour = #f0c43c; 
color twentytwofour = #f0c42c;
int xpos = 40;
int ypos = 100;
int totalScore = 0;
boolean playing = true;
boolean win = false;
Board board = new Board(xpos,ypos);


void setup(){
  size(580,640);
  background(255);
  board.display();
  board.setupBoard();
  board.startTiles();
}

void draw(){
  fill(0);
  textAlign(CENTER,CENTER);
  textSize(75);
  if(board.win()){
    playing = false;
    background(255);
    text("You win", 580/2, 640/2);
  }
  if(board.lose()){
    playing = false;
    background(255);
    text("You lose", 580/2, 640/2);
    text("Total score: " + totalScore, 580/2, 640/2 + 60);
  }
  if(playing) {
    fill(255);
    noStroke();
    rect(width - 180, 20, 180, 40);
    fill(Board);
    textAlign(LEFT, TOP);
    textSize(40);
    text("Score: " + totalScore, width - 180, 20);
  }
}

void reset(){
  background(255);
  totalScore = 0;
  playing = true;
  board = new Board(xpos,ypos); 
  board.setupBoard();
  board.display();
  board.tileGenerator();
}

void keyPressed(){
  if(key == 'r' || key == 'R'){
    reset();
  }
  if(keyCode == UP || key == 'w' || key == 'W'){
    board.up();
  }
  else if(keyCode == DOWN || key == 's' || key == 'S'){
    board.down();
  } 
  else if(keyCode == LEFT || key == 'a' || key == 'A'){
    board.left();
  } 
  else if(keyCode == RIGHT || key == 'd' || key == 'D'){
    board.right();
  }
  board.tileGenerator();
  board.showTiles();
}
