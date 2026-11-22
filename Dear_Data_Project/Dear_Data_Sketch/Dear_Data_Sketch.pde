// Study Habits:

// Vertical Position of Circle = Session Number
// Horizontal Position of Circle = Time of Day
// Size of Circle = Duration of Revision
// Color of Circle = Distraction Type
// Circle Outline = Location
// Number in Circle = Focus Level
// Label = Subject


class StudySession
{
  int sessionNumber;
  String day;
  String location;
  String subject;
  float duration;
  String distraction;
  String time_of_day;
  int focus;

  float x, y;
  float circleSize;

  StudySession(int s, String d, String l, String sub, float dur, String dis, String time, int f)
  {
    sessionNumber = s;
    day = d;
    location = l;
    subject = sub;
    duration = dur;
    distraction = dis;
    time_of_day = time;
    focus = f;
  }

  void displayCircle()
  {
    float circleSize = 6 + duration * 1.5;

    fill(distractionColor());

    stroke(locationColor());
    strokeWeight(2);

    ellipse(x, y, circleSize, circleSize);


    // Focus Level inside Circle
    fill(0);
    noStroke();

    textAlign(CENTER, CENTER);
    textSize(7);

    text(focus, x, y);
  }

  //______________________________________________________
  // Distraction Colours

  color distractionColor()
  {
    if (distraction.equals("NOISE"))
    {
      return color(230, 35, 50);    // Red
    } else if (distraction.equals("PHONE"))
    {
      return color(135, 65, 215);   // Purple
    } else if (distraction.equals("PEOPLE"))
    {
      return color(35, 60, 100);    // Dark Blue
    } else if (distraction.equals("FATIGUE"))
    {
      return color(60, 175, 230);   // Light Blue
    } else if (distraction.equals("FOOD"))   
    {
      return color(235, 85, 160);   // Pink
    } else
    {
      return color(150, 150, 150);   // Grey (NONE)
    }
  }

  //______________________________________________________
  // Location Colours

  color locationColor()
  {
    if (location.equals("HOME"))
    {
      return color(0, 150, 70);   // Green
    } else if (location.equals("UNI LIBRARY"))
    {
      return color(190, 90, 0);   // Dark Orange
    } else if (location.equals("GAILS"))
    {
      return color(0, 150, 190);   // Cyan
    } else
    {
      return color(0, 0, 0);   // Black (STARBUCKS)
    }
  }


  //______________________________________________
  // Hover Information

  void displayInformation()
  {
    float circleSize = 6 + duration * 1.5;
    float distance = dist(mouseX, mouseY, x, y);

    if (distance < circleSize / 2 + 3)
    {
      float infoBoxX = constrain(mouseX + 15, 5, width - 235);
      float infoBoxY = constrain(mouseY - 145, 5, height - 150);

      // Tooltip Background
      fill(40, 50, 60);
      noStroke();

      rect(infoBoxX, infoBoxY, 230, 145, 8);

      // Tooltip Text
      fill(255);
      textAlign(LEFT);
      textSize(15);

      text("SESSION: " + sessionNumber,
        infoBoxX + 10, infoBoxY + 18);

      text("Day: " + day,
        infoBoxX + 10, infoBoxY + 34);

      text("Subject: " + subject,
        infoBoxX + 10, infoBoxY + 50);

      text("Duration: " + duration + " hours",
        infoBoxX + 10, infoBoxY + 66);

      text("Distraction: " + distraction,
        infoBoxX + 10, infoBoxY + 82);

      text("Location: " + location,
        infoBoxX + 10, infoBoxY + 98);

      text("Focus: " + focus + "/5",
        infoBoxX + 10, infoBoxY + 114);
        
      text("Time of Day: " + time_of_day,
        infoBoxX + 10, infoBoxY + 130);  
    }
  }
}
