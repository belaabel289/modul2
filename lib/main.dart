import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grid 2x2 Favorite',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Grid 2x2 Favorite'),
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
        ),
        backgroundColor: const Color(0xFFFFF7FA),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakFavorit(
                    warnaKotak: Colors.blue,
                    label: "Biru",
                  ),
                  SizedBox(width: 16),
                  KotakFavorit(
                    warnaKotak: Colors.green,
                    label: "Hijau",
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  KotakFavorit(
                    warnaKotak: Colors.orange,
                    label: "Oranye",
                  ),
                  SizedBox(width: 16),
                  KotakFavorit(
                    warnaKotak: Colors.purple,
                    label: "Ungu",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakFavorit extends StatelessWidget {
  final Color warnaKotak;
  final String label;

  const KotakFavorit({
    super.key,
    required this.warnaKotak,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: warnaKotak,
            border: Border.all(color: Colors.black, width: 1.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.favorite,
            color: Colors.red,
            size: 40,
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
