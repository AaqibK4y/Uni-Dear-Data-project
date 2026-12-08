// Stores spreadsheet data and the fragrance objects
Table fragranceData;
Fragrance[] fragrances;

//Runs once when the sketch starts
void setup() {
  size(1200, 900);
  smooth();
  textAlign(CENTER, CENTER);
  
  //Loads the fragrance spreadsheet
  fragranceData= loadTable("fragrances.csv", "header");
  
  println("Loaded rows: " + fragranceData.getRowCount());
  println("Loaded file: " + dataPath("fragrances.csv"));
  
  //Stores each fragrance and counts how many times it appears
  java.util.HashMap<String, Integer> wearCounts =
  new java.util.HashMap<String, Integer>();
  
  //Goes through every row in the spreadsheet
  for (TableRow row : fragranceData.rows()) {
    String perfume= row.getString(0).trim();
    
    
    //Increases wear count if perfume already exists 
    if (wearCounts.containsKey(perfume)) {
      wearCounts.put(perfume, wearCounts.get(perfume) + 1);
    } else {
      wearCounts.put(perfume, 1);
    }
  }
  
  // Converts fragrance names from hashmap into array
  String[] perfumeNames=
  wearCounts.keySet().toArray(new String[0]);
  
  // Creates an array to store all fragrance objects
  fragrances=new Fragrance[perfumeNames.length];
  
  for (int i=0; i< perfumeNames.length; i++) {
    String name= perfumeNames[i];
    int numberOfWears=wearCounts.get(name);
    
  //Creates an object for each unique perfume
    fragrances[i]=new Fragrance(name, numberOfWears);
    
    println(name+"="+numberOfWears);
  }
  
  println("Spreadsheet records: " + fragranceData.getRowCount());
  println("Unique perfumes: "+ fragrances.length);
}

//Displays the visualisation on the screen 
void draw() {
  background(12, 12, 15);
  
 
  fill(225, 190, 125);
  textSize(20);
  text("THE PERFUME PROJECT", width/2, 25);
  
    stroke(170, 125, 65);
  strokeWeight(1.5);
  line(100, 52, width - 100, 52);
  
   //Arranges the fragrance layout into five columns
    int columns=5;
    int rows= (fragrances.length+columns-1) / columns;

  float cellWidth = width / (float) columns;
  float cellHeight = (height - 120) / (float) rows;


  for (int i = 0; i < fragrances.length; i++) {

    //Calculates which column and row each fragrance belongs in
    int column = i % columns;
    int row = i / columns;

    float x = cellWidth * (column + 0.5);
    float y = 45 + cellHeight * (row + 0.5);

    fragrances[i].display(x, y);
  }
}


//Defines attributes and behaviour of each object
class Fragrance {

  String name;
  int wears;

  // Initialises each perfume with its name and wear count
  Fragrance(String name, int wears) {
    this.name = name;
    this.wears = wears;
  }

  // Display the fragrance bubble and its information
  void display(float x, float y) {

// Changes bubble size depending on number of wears
    float diameter = constrain(18 + wears * 8, 32, 62);


    fill(155, 105, 55);
    stroke(235, 195, 115);
    strokeWeight(1.5);
    ellipse(x, y, diameter, diameter);


    noStroke();
    fill(255);
    textSize(11);
    text(name, x, y + diameter / 2 + 13);


    String wearText;

    if (wears == 1) {
      wearText = "1 wear";
    } else {
      wearText = wears + " wears";
    }

    text(wearText, x, y + diameter / 2 + 28);
  }
}
