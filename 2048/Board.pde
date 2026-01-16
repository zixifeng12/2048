class Board{
  
  Tiles[][] grid;
  int rows;
  int cols;
  
  Board(int r, int c){
    rows = r;
    cols = c;
    grid = new Tiles[4][4];
  }
  
  void setupBoard(){
    int x = xpos;
    int y = ypos;
    fill(Tile);
    for(int r = 0; r != grid.length ; r++){
      for(int c = 0; c != grid[r].length; c++){
        grid[r][c] = new Tiles(x,y,Tile,0);
        x += 110 + 20;
      }
      x = xpos;
      y += 110 + 20;
    }
  }

 void tileGenerator(){
   int emptyCount = 0;
    for (int r = 0; r < grid.length; r++) {
      for (int c = 0; c < grid[r].length; c++) {
        if (grid[r][c].value == 0) {
          emptyCount++;
        }
      }
    }
    if (emptyCount > 0) {
      int index = int(random(emptyCount));
      int count = 0;
      for (int r = 0; r < grid.length; r++){
        for (int c = 0; c < grid[r].length; c++){
          if (grid[r][c].value == 0){
            if (count == index){
              if(random(1) < 0.67){
                grid[r][c].value = 2;
              } 
              else{
                grid[r][c].value = 4;
              }
            }
            count++;
          }
        }
        
      }
    }
  }

  void showTiles(){
    for(int r = 0; r != grid.length; r++){
      for(int c = 0; c != grid[r].length; c++){
      grid[r][c].display();
      }
    }
  }

  void startTiles() {
    tileGenerator();
    tileGenerator();
    showTiles();
  }
    
  void display(){
   fill(Board);
   square(20,80,540);
   textSize(80);
   textAlign(LEFT, TOP);
   text("2048", 20, 10);
  }
  
  void up() {
    if (playing){
      for(int c = 0; c < 4; c++){
        for(int r = 1; r < 4; r++){
          int row = r;
          while(row > 0 && (grid[row - 1][c].value == 0 
          || grid[row - 1][c].value == grid[row][c].value)){
            if (grid[row - 1][c].value == 0){
              grid[row - 1][c].value = grid[row][c].value;
              grid[row][c].value = 0;
            } 
            else {
              grid[row - 1][c].value *= 2;
              grid[row][c].value = 0;
              totalScore += grid[row - 1][c].value;
              break;
            }
            row--;
          }
        }
      }
    }
  }
  
  void down() {
    if (playing){
      for(int c = 0; c < 4; c++){
        for(int r = 2; r >= 0; r--){
          int row = r;
          while(row < 3 && (grid[row + 1][c].value == 0 
          || grid[row + 1][c].value == grid[row][c].value)){
            if(grid[row + 1][c].value == 0){
              grid[row + 1][c].value = grid[row][c].value;
              grid[row][c].value = 0;
            }
            else{
              grid[row + 1][c].value *= 2;
              grid[row][c].value = 0;
              totalScore += grid[row + 1][c].value;
              break;
            }
            row++;
          }
        }
      }
    }
  }
  
  void left(){
    if (playing){
      for(int r = 0; r < 4; r++){
        for(int c = 1; c < 4; c++){
          int col = c;
          while(col > 0 && (grid[r][col - 1].value == 0 
          || grid[r][col - 1].value == grid[r][col].value)){
            if (grid[r][col - 1].value == 0){
              grid[r][col - 1].value = grid[r][col].value;
              grid[r][col].value = 0;
            } 
            else{
              grid[r][col - 1].value *= 2;
              grid[r][col].value = 0;
              totalScore += grid[r][col - 1].value; 
              break;
            }
            col--;
          }
        }
      }
    }
  }
  
  void right(){
    if (playing){
      for(int r = 0; r < 4; r++){
        for(int c = 2; c >= 0; c--){
          int col = c;
          while (col < 3 && (grid[r][col + 1].value == 0 
          || grid[r][col + 1].value == grid[r][col].value)){
            if(grid[r][col + 1].value == 0){
              grid[r][col + 1].value = grid[r][col].value;
              grid[r][col].value = 0;
            } 
            else{
              grid[r][col + 1].value *= 2;
              grid[r][col].value = 0;
              totalScore += grid[r][col + 1].value; 
              break;
            }
            col++;
          }
        }
      }
    }
  }
  
  boolean win() {
    for (int i = 0; i < grid.length; i++) {
      for (int s = 0; s < grid[i].length; s++) {
        if (grid[i][s].value == 2048) {
          return true; 
        }
      }
    }
    return false; 
  }
  
  boolean lose(){
    if(!emptySpace() && !canMerge()) {
      return true; 
    }
    else{
      return false; 
    }
  }
  
  boolean canMerge() {
    for (int r = 0; r < grid.length; r++) {
      for (int c = 0; c < grid[r].length - 1; c++) {
        if (grid[r][c].value != 0 && grid[r][c].value == grid[r][c + 1].value) {
          return true;
        }
        if (grid[c][r].value != 0 && grid[c][r].value == grid[c + 1][r].value) {
          return true; 
        }
      }
    }
    return false;
  }

   boolean emptySpace() {
    for(int i = 0; i < grid.length; i++){
      for(int s = 0; s < grid[i].length - 1; s++){
        if(grid[i][s].value == 0){
          return true; 
        }
      }
    }
    return false; 
  }
  
  
}
