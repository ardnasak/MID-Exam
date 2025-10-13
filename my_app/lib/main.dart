import 'package:flutter/material.dart';

void main() {
  runApp(CoffeeShopApp());
}

class CoffeeShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shop Recipe',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> steps = [
    {
      "title": "Home",
      "description": "",
      "image":
      "https://i.pinimg.com/originals/57/97/5f/57975f9cd96d7442567e650826f11a3e.jpg"
    },
    {
      "title": "Products",
      "description": "",
      "image":
      "https://fancifuleats.com/wp-content/uploads/2024/04/iced-spanish-latte-2.jpg", // Spanish Latte Image
    },
    {
      "title": "Contacts",
      "description": "",
      "image": ""
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Coffee Shop"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Image.network(
              "https://t4.ftcdn.net/jpg/02/28/17/93/360_F_228179370_8hfaZdNhOTCbqgkZgYQgiYveQXLCDTnC.jpg",
              height: 180,
              fit: BoxFit.cover,
            ),
            ...steps.map((step) {
              return ListTile(
                leading: Icon(Icons.fastfood, color: Colors.brown),
                title: Text(step["title"]!),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StepPage(
                        title: step["title"]!,
                        description: step["description"]!,
                        imageUrl: step["image"]!,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              "https://img.freepik.com/premium-photo/open-sign-board-with-white-text-black-vintage-wooden-sign-welcome-we-are-open-please-come-hanging-glass-door-cafe-coffee-shop-store-restaurant_36367-3198.jpg",
              height: 500,
              width: 800,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 20),
            Text(
              "",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class StepPage extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  StepPage({
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // Step-by-step instructions for Spanish Latte
    final List<String> spanishLatteSteps = [
      "1. Brew 1 cup of strong espresso or coffee.",
      "2. Heat 1/2 cup of whole milk until warm.",
      "3. Mix 2-3 tablespoons of sweetened condensed milk with the espresso.",
      "4. Pour the warm milk into the espresso-condensed milk mixture and stir.",
      "5. For iced latte, add ice cubes and pour cold milk on top.",
      "6. Optional: Sprinkle cinnamon or cocoa powder on top.",
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: title == "Contacts"
            ? Center(
          child: Text(
            "Name: Kasandra Calma\n"
                "Address: 101 Marimel, Lambakin, Marilao, Bulacan\n"
                "Phone Number: 0999 847 1508",
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        )
            : title == "Products"
            ? SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (imageUrl.isNotEmpty)
                Image.network(
                  imageUrl,
                  height: 333,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
              SizedBox(height: 20),
              ...spanishLatteSteps.map((step) => Padding(
                padding:
                const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  step,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.left,
                ),
              )),
            ],
          ),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (imageUrl.isNotEmpty) ...[
              Image.network(
                imageUrl,
                width: double.infinity,
                height: 520,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 20),
            ],
            Text(
              description,
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}