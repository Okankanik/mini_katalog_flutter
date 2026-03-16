import 'package:flutter/material.dart';
import 'package:Mini_Katalog/models/product_model.dart';
import 'package:Mini_Katalog/screens/home_screen.dart';

class CardScreen extends StatefulWidget {
  final List<Data> products;
  final Set<int> cartIds;
  const CardScreen({super.key, required this.products, required this.cartIds});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  double ToplamPara() {
    double total = 0;
    for (var product in widget.products) {
      if (widget.cartIds.contains(product.id)) {
        double price =
            double.tryParse(product.price?.replaceAll("\$", "") ?? "0") ?? 0;
        total += price;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final CardProducts = widget.products
        .where((product) => widget.cartIds.contains(product.id))
        .toList();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white, // ← geri ok rengi
        ),
        title: Text(
          "BACK",
          style: TextStyle(
            color: Colors.white, // ← başlık rengi
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 230, 94, 84),
        leadingWidth: 20,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: CardProducts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.shopping_cart_outlined,
                              size: 64,
                              color: Colors.blueGrey,
                            ),
                            SizedBox(height: 16),

                            Text(
                              "Sepetiniz boş",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blueGrey,
                              ),
                            ),

                            Text(
                              "Alışverişe başlamak için ürün ekleyin.",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blueGrey,
                              ),
                            ),

                            ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => HomeScreen(name: '',),
                                  ),
                                );
                              },
                              child: Text("Ana sayfaya dön"),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: CardProducts.length,
                        itemBuilder: (context, index) {
                          final item = CardProducts[index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10.0),
                            child: Row(
                              children: [
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    image: DecorationImage(
                                      image: NetworkImage(item.image ?? ""),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                SizedBox(width: 16),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name ?? "",
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(item.tagline ?? ""),
                                      Text(item.price ?? ""),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16),

                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      widget.cartIds.remove(item.id);
                                    });
                                  },
                                  icon: Icon(Icons.remove_circle_outline),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              SizedBox(height: 20),

              Text(
                "Toplam: \$${ToplamPara().toStringAsFixed(2)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 16),
              
              ElevatedButton(
                onPressed: () {
                  if (widget.cartIds.isEmpty) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Siparişiniz başarıyla alındı! 🎉"),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );

                  setState(() {
                    widget.cartIds.clear();
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 230, 94, 84),
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text(
                  "Bitir",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
