import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListView + Gesture Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: FruitListScreen(),
    );
  }
}

class FruitListScreen extends StatefulWidget {
  @override
  State<FruitListScreen> createState() => _FruitListScreenState();
}

class _FruitListScreenState extends State<FruitListScreen> {
  // Sample list of fruits
  final List<String> fruits = [
    'Apple',
    'Banana',
    'Mango',
    'Orange',
    'Pineapple',
    'Grapes',
    'Strawberry',
    'Watermelon',
  ];

  // To store selected fruit
  String? selectedFruit;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ListView + Gesture Example'),
      ),
      body: Column(
        children: [
          // Display selected fruit at top
          if (selectedFruit != null)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'You selected: $selectedFruit',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

          // Expanded widget allows ListView to take remaining space
          Expanded(
            child: ListView.builder(
              itemCount: fruits.length,
              itemBuilder: (context, index) {
                final fruit = fruits[index];

                return GestureDetector(
                  onTap: () {
                    // Handle single tap
                    setState(() {
                      selectedFruit = fruit;
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Tapped on $fruit'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  onLongPress: () {
                    // Handle long press
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Long pressed on $fruit'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    elevation: 4,
                    child: ListTile(
                      leading: Icon(Icons.local_florist, color: Colors.green),
                      title: Text(fruit),
                      trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
