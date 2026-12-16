// Importiert die Flutter-Bibliothek.
// Dadurch können wir Widgets wie Text Container, Farben und Icons verwenden.
import 'package:flutter/material.dart';


// Startpunkt der App
void main() {

  // Startet die App
  runApp(const SchulbasarApp());
}


// Haupt-App
class SchulbasarApp extends StatelessWidget {

  // Konstruktor
  const SchulbasarApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Grundgerüst der App
    return MaterialApp(

      // Entfernt das Debug-Banner
      debugShowCheckedModeBanner: false,

      // Erste angezeigte Seite
      home: const Startseite(),
    );
  }
}


// Startseite der App
class Startseite extends StatelessWidget {

  const Startseite({super.key});

  @override
  Widget build(BuildContext context) {

    // Grundgerüst einer Seite
    return Scaffold(

      // Hintergrundfarbe
      backgroundColor: const Color(0xFFF4F5F2),

      body: SafeArea(

        // Abstand zum Rand
        child: Padding(

          padding: const EdgeInsets.all(20),

          // Ermöglicht Scrollen
          child: SingleChildScrollView(

            child: Column(

              // Alles links ausrichten
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                
                // Das ist daas logo und die Glocke rechts oben
                

                Row(

                  // Elemente ganz links und rechts
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,

                  children: [

                    // Logo und Text stehen nebeneinander
                    Row(
                      children: [

                        // Grünes Logo-Feld
                        Container(

                          width: 40,
                          height: 40,

                          decoration: BoxDecoration(

                            color:
                                const Color(0xFF0F4A3C),

                            borderRadius:
                                BorderRadius.circular(12),
                          ),

                          child: const Icon(

                            Icons.shopping_bag_outlined,

                            color: Colors.white,
                          ),
                        ),

                        // Abstand zwischen Logo und Text
                        const SizedBox(width: 10),

                        // Überschrift
                        const Text(

                          "Schulbasar",

                          style: TextStyle(

                            fontSize: 24,

                            fontWeight:
                                FontWeight.bold,

                            color:
                                Color(0xFF0F4A3C),
                          ),
                        ),
                      ],
                    ),

                    // Glocke rechts oben
                    Container(

                      width: 45,
                      height: 45,

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(15),
                      ),

                      child: const Icon(
                        Icons.notifications_none,
                      ),
                    ),
                  ],
                ),

                // Abstand nach unten
                const SizedBox(height: 30),

                // Begrüßung
                const Text(

                  "Hallo, Kevin 👋",

                  style: TextStyle(

                    fontSize: 36,

                    fontWeight:
                        FontWeight.bold,

                    color:
                        Color(0xFF0F4A3C),
                  ),
                ),

                // Kleiner Abstand
                const SizedBox(height: 8),

                // Untertext
                const Text(

                  "Entdecke Neues in deiner Schulgemeinschaft.",

                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey,
                  ),
                ),

                // Abstand bis zur Suche
                const SizedBox(height: 25),

               
                // das ist diese suchleiste
                

                Container(

                  height: 60,

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: Row(

                    children: [

                      const SizedBox(width: 15),

                      // Suchsymbol
                      const Icon(
                        Icons.search,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 10),

                      // Platzhaltertext
                      const Text(

                        "Was suchst du heute?",

                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      // Schiebt den Filterbutton
                      // an den rechten Rand
                      const Spacer(),

                      // Filterbutton
                      Container(

                        width: 55,
                        height: 55,

                        decoration: BoxDecoration(

                          color:
                              const Color(0xFF0F4A3C),

                          borderRadius:
                              BorderRadius.circular(18),
                        ),

                        child: const Icon(

                          Icons.tune,

                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                // Hier werden später eingefügt:
                //
                // Kategorien
                // Produktkarten
                // Verkaufen
                // Suchen
                // Navigation
              ],
            ),
          ),
        ),
      ),
    );
  }
}