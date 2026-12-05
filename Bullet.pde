class Bullet extends Floater {
  public Bullet(Spaceship ship) {
    double angle = ship.getDirection() * Math.PI / 180;

    myCenterX = ship.getX() - 10 * Math.cos(angle);
    myCenterY = ship.getY() - 10 * Math.sin(angle);

    myColor = #64FF75;
    myPointDirection = ship.getDirection();
  }
  public double getX() {
    return myCenterX;
  }
  public double getY() {
    return myCenterY;
  }
  void show() {
    fill(myColor);
    stroke(myColor);

    ellipse((float)myCenterX, (float)myCenterY, 2, 2);
  }
  public void move() {
    myCenterX += myXspeed;
    myCenterY += myYspeed;
  }
}

