import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // <--- 1. IMPORT THIS

void main() {
  runApp(const FoodMenuApp());
}

class FoodMenuApp extends StatelessWidget {
  const FoodMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasty Bites',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const MenuHomePage(),
    );
  }
}

class FoodItem {
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  FoodItem({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class MenuHomePage extends StatefulWidget {
  const MenuHomePage({super.key});

  @override
  State<MenuHomePage> createState() => _MenuHomePageState();
}

class _MenuHomePageState extends State<MenuHomePage> {
  final List<FoodItem> _menuItems = [
    FoodItem(
      name: "Classic Burger",
      description: "Juicy beef patty with cheddar, lettuce, and tomato.",
      price: 8.99,
      imageUrl: "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=500&q=60",
    ),
    FoodItem(
      name: "Pepperoni Pizza",
      description: "Crispy crust topped with mozzarella and spicy pepperoni.",
      price: 12.50,
      imageUrl: "https://images.unsplash.com/photo-1628840042765-356cda07504e?auto=format&fit=crop&w=500&q=60",
    ),
    FoodItem(
      name: "Nasi Lemak",
      description: "Crsipy rice with lemak",
      price: 13.90,
      imageUrl: "https://images.unsplash.com/photo-1677921755291-c39158477b8e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bmFzaSUyMGxlbWFrfGVufDB8fDB8fHww",
    ),

  ];

  // --- 2. THE FUNCTION TO OPEN YOUTUBE ---
  // Android Analogy: This is like creating an Intent(Intent.ACTION_VIEW, Uri.parse(...))
  Future<void> _launchYoutube() async {
    final Uri url = Uri.parse('https://www.youtube.com');

    // We try to launch the URL.
    // mode: LaunchMode.externalApplication means "Open in Chrome/YouTube App", not inside the app.
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasty Bites Menu"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart))
        ],
      ),
      body: ListView.builder(
        itemCount: _menuItems.length,
        padding: const EdgeInsets.all(16.0),
        itemBuilder: (context, index) {
          final item = _menuItems[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    item.imageUrl,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                    const SizedBox(height: 150, child: Center(child: Icon(Icons.broken_image))),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "\$${item.price.toStringAsFixed(2)}",
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.orange[800],
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.description,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16),

                      // --- 3. TWO BUTTONS IN A ROW ---
                      Row(
                        children: [
                          // Button 1: Add to Cart (Expanded takes up 50% space)
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('${item.name} added!')),
                                );
                              },
                              icon: const Icon(Icons.add),
                              label: const Text("Add"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10), // Space between buttons

                          // Button 2: Watch Video (New!)
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _launchYoutube, // Calls our function
                              icon: const Icon(Icons.play_circle_fill, color: Colors.red),
                              label: const Text("Video"),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.red,
                                side: const BorderSide(color: Colors.red),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}