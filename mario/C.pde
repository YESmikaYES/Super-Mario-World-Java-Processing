// THIS TAB IS TO HANDLE PHYSICAL CONTROLLER INPUTS
import processing.serial.*; // import the library
Serial port; // make the port object


class PhysicalController {
  boolean jump;
  boolean crouch;
  float movement;
  float frameRateMod = 0.0;

  String buff = "";

  PhysicalController() {
  }

  void mainLoop() {
    while (port.available() > 0) {
      serialEvent(port.read()); // read data
    }
    println(20+(19*frameRateMod));
    println(frameRate);
    //println("(JUMP)[" + frameCount/20 + "s since start | Frame " + frameCount +"] " + jump);
    //println("(CROUCH)[" + frameCount/20 + "s since start | Frame " + frameCount +"] " + crouch);
    //println("(MOVE)[" + frameCount/20 + "s since start | Frame " + frameCount +"] " + movement);
    //println("(FRAME)[" + frameCount/20 + "s since start | Frame " + frameCount +"] " + frameRateMod);
  }

  boolean getJump() {
    return jump;
  }

  boolean getCrouch() {
    return crouch;
  }

  float getMovement() {
    return movement;
  }

  float getFramerateMod() {
    return frameRateMod;
  }

  void serialEvent(int serial) {
    try {    // try-catch because of transmission errors
      if (serial != 10) {
        buff += char(serial);
      } else {
        // The first character tells us which axis this value is for
        char c = buff.charAt(0);
        // Remove it from the string
        buff = buff.substring(1);
        // Discard the carriage return at the end of the buffer
        buff = buff.substring(0, buff.length()-1);
        // Parse the String into an integer
        for (int z=0; z<6; z++) {
          if (c == 'W') {
            jump = Integer.parseInt(buff)>0;
            jump = !jump;
          } else if (c == 'S') {
            crouch = Integer.parseInt(buff)>0;
            crouch = !crouch;
          } else if (c == 'M') {
            if (Integer.parseInt(buff) >= 500 && Integer.parseInt(buff) <= 530) {
              movement = 0;
            } else if (Integer.parseInt(buff) >= 0 && Integer.parseInt(buff) < 500) {
              movement = ((500-Integer.parseInt(buff))/500.0)*1.5;
            } else if (Integer.parseInt(buff) > 530 && Integer.parseInt(buff) <= 1023) {
              movement = -1*((Integer.parseInt(buff)-530)/493.0)*1.5;
            }
          } else if (c == 'F') {
            if (Integer.parseInt(buff) >= 500 && Integer.parseInt(buff) <= 530) {
              if (frameRateMod != 0) {
                //frameRate(20);
              }
              frameRateMod = 0;
            } else if (Integer.parseInt(buff) >= 0 && Integer.parseInt(buff) < 500) {
              if (frameRateMod != ((500-Integer.parseInt(buff))/500.0)) {
                frameRateMod = ((500-Integer.parseInt(buff))/500.0);
                //frameRate(20 + frameRateMod);
              } else {
                frameRateMod = ((500-Integer.parseInt(buff))/500.0);
              }
            } else if (Integer.parseInt(buff) > 530 && Integer.parseInt(buff) <= 1023) {
              if (frameRateMod != ((500-Integer.parseInt(buff))/500.0)) {
                frameRateMod = -1*((Integer.parseInt(buff)-530)/493.0);
                //frameRate(20 + frameRateMod);
              } else {
                frameRateMod = -1*((Integer.parseInt(buff)-530)/493.0);
              }              
            }
          }
        }
        //println("[" + frameCount/20 + "s since start | Frame " + frameCount +"] " + buff);
        buff = "";         // Clear the value of "buff"
      }
    }
    catch(Exception e) {
      println("no valid data");
    }
  }
}

// 500 - 530 default value
// 531 - 1023 up/left
// 0 - 499 down/right
