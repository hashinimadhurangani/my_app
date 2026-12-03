
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'my Story book',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Story Magic",
            style: TextStyle(
              color: Colors.black,
              fontSize: 25,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 175, 120, 198),
          actions: [
            IconButton(
              icon: const Icon(
                Icons.account_circle,
                size: 35,
                color: Color.fromARGB(255, 231, 220, 220),
              ),
              onPressed: () {
                // Open Admin Profile Page
              },
            ),
          ],
        ),

        body: Padding(
          padding: const EdgeInsets.all(12),

          child: GridView.builder(
            itemCount: 10,

            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.8,
            ),

            itemBuilder: (context, index) {

              // Story names
              final storyNames = [
                "Cinderella",
                "Snow White",
                "The Lion King",
                "Little Red Riding Hood",
                "Rapunzel",
                "The Jungle Book",
                "Sleeping Beauty",
                "Aladdin",
                "The Little Mermaid",
                "Peter Pan",
              ];

              // Story images
              final storyImages = [
                "assets/images/cinderella.jpg",
                "assets/images/snow_white.jpg",
                "assets/images/lion_king.jpg",
                "assets/images/red_riding_hood.jpg",
                "assets/images/rapunzel.jpg",
                "assets/images/jungle_book.jpg",
                "assets/images/sleeping_beauty.jpg",
                "assets/images/aladdin.jpg",
                "assets/images/little_mermaid.jpg",
                "assets/images/peter_pan.jpg",
              ];

              return GestureDetector(
                onTap: () {
                  // Open story page
                },

                child: Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 230, 205, 240),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        blurRadius: 5,
                        offset: const Offset(2, 3),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      // Story image
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),

                          child: Image.asset(
                            storyImages[index],
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // Story name below the image
                      Padding(
                        padding: const EdgeInsets.all(10),

                        child: Text(
                          storyNames[index],
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,

                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(255, 90, 50, 120),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
