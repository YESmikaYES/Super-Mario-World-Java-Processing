import processing.serial.*; // import the library
Serial port; // make the port object


String buff = "";

void setup() {
  frameRate(20);
  log("Available serial ports:");
  for (int i = 0; i<Serial.list().length; i++) {
    log("(" + i + ") " + Serial.list()[i]);
  }
  port = new Serial(this, Serial.list()[2], 9600);  // open the port!
  log("Port " + Serial.list()[2] + " opened");
}

void draw() {
  while (port.available() > 0) {
    serialEvent(port.read()); // read data
  }
  //int port_out = port.read();
  //if (port_out == 13) break;
  //buff = buff + str(char(port_out));
}

void serialEvent(int serial)
{
  try {    // try-catch because of transmission errors
    if (serial != 10) {
      buff += char(serial);
    } else {
      // The first character tells us which axis this value is for
      char c = buff.charAt(0);
      // Remove it from the string
      //buff = buff.substring(1);
      // Discard the carriage return at the end of the buffer
      buff = buff.substring(0, buff.length()-1);
      // Parse the String into an integer
      //for (int z=0; z<6; z++) {
      //  if (c == header[z]) {
      //    value[z] = Integer.parseInt(buff)/4;
      //  }
      //}
      log(buff);
      buff = "";         // Clear the value of "buff"
    }
  }
  catch(Exception e) {
    println("no valid data");
  }
}

void log(String toLog) {
  println("[" + frameCount/10 + "s since start | Frame " + frameCount +"] " + toLog);
}
