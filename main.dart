
import 'package:flutter/material.dart';

void main() {
  runApp(const NavigationTaskApp());
}

class NavigationTaskApp extends StatelessWidget {
  const NavigationTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: 

Colors.blueAccent,
        brightness: Brightness.light,
      ),
      home: const ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('قائمة المنتجات')),
      body: Center(
        child: ElevatedButton(

          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DetailsScreen(productName: 'iPhone 15 Pro'),
              ),
            );

            if (context.mounted && result != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(result)),
              );

            }
          },
          child: const Text('عرض التفاصيل'),
        ),
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final String productName;
  const DetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const 

Text('تفاصيل المنتج')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(productName, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, 'تمت الإضافة للمفضلة!'),
              child: const Text('إضافة للمفضلة والعودة'),
            ),
          ],
        ),
      ),

    );
  }
}
