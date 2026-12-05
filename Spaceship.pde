class Spaceship extends Floater {
  public Spaceship() {
    corners = 3;

    xCorners = new int[] {-10, 6, 6};
    yCorners = new int[] {0, 6, -6};

    myColor = 255;

    myCenterX = 375;
    myCenterY = 375;

    myXspeed = 0;
    myYspeed = 0;

    myPointDirection = 0;
  }
  public void setXspeed(double x) {
    myXspeed = x;
  }
  public void setYspeed(double Y) {
    myYspeed = Y;
  }
  public void setX(double x) {
    myCenterX = x;
  }
  public void setY(double Y) {
    myCenterY = Y;
  }
  public double getXspeed() {
    return myXspeed;
  }
  public double getYspeed() {
    return myYspeed;
  }
  public double getX() {
    return myCenterX;
  }
  public double getY() {
    return myCenterY;
  }
  public double getDirection() {
    return myPointDirection;
  }

  public void turn(double degreesOfRotation) {
    double newDirection = myPointDirection+=degreesOfRotation;
    newDirection = newDirection * PI/180;
    double radius = dist(0.0, 0.0, (float)myXspeed, (float)myYspeed);
    double drift = 0.28 / (1 + radius * 0.1);

    double newX = myXspeed * (1-drift) + (-Math.cos(newDirection) * radius) * drift;
    double newY = myYspeed * (1-drift) + (-Math.sin(newDirection) * radius) * drift;

    double newRadius = Math.sqrt(newX*newX + newY*newY);

   if (newRadius > 0.0001) {
        myXspeed = newX / newRadius * radius;
        myYspeed = newY / newRadius * radius;
    }
  }
}
