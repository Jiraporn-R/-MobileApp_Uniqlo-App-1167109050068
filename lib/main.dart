import 'package:flutter/material.dart';
import 'uniqlo_product.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uniqlo List View',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: const UniqloHomePage(title: 'UNIQLO'),
    );
  }
}

class UniqloHomePage extends StatefulWidget {
  const UniqloHomePage({super.key, required this.title});
  final String title;

  @override
  State<UniqloHomePage> createState() => _UniqloHomePageState();
}

class _UniqloHomePageState extends State<UniqloHomePage> {
  Widget _buildProductCard(UniqloProduct product) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Image.asset(
            product.imageUrl,
            fit: BoxFit.contain,
            ),
          ),
          Padding(
  padding: const EdgeInsets.all(12),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text(
        product.title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 6),
      Row(
        children: <Widget>[
          Text(
            product.discountPrice ?? product.price,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.red,
            ),
          ),
          if (product.discountPrice != null) ...<Widget>[
            const SizedBox(width: 8),
            Text(
              product.price,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.grey,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ],
          if (product.promotion != null) ...<Widget>[
            const SizedBox(width: 8),
            Text(
              product.promotion!,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    ],
  ),
),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: ListView.builder(
          itemCount: UniqloProduct.samples.length,
          itemBuilder: (BuildContext context, int index) {
            return _buildProductCard(UniqloProduct.samples[index]);
          },
        ),
      ),
    );
  }
}