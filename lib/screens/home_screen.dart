import 'package:flutter/material.dart';
import 'package:Mini_Katalog/screens/cart_screen.dart';
import 'package:Mini_Katalog/screens/prodcut_detail_screen.dart';
import 'package:Mini_Katalog/services/api_Services.dart';
import 'package:Mini_Katalog/widgets/product_Card.dart';
import 'package:Mini_Katalog/models/product_model.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  const HomeScreen({super.key, required this.name});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();
  bool AramadaMi = false;
  bool isLoading = false;
  String errorMessage = '';
  List<Data> AllProducts = [];
  ApiService apiService = ApiService();
  final Set<int> cartIds = {};

  @override
  void initState() {
    loadProducts();
    super.initState();
  }

  Future<void> loadProducts() async {
    try {
      setState(() {
        isLoading = true;
      });
      ProductModel Resdata = await apiService.fetchProducts();
      setState(() {
        AllProducts = Resdata.data ?? [];
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = "failed to load products:";
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 230, 94, 84),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: AramadaMi
                      ? [
                          Expanded(
                            child: TextField(
                              controller: searchController,
                              autofocus: true,
                              textAlignVertical: TextAlignVertical.center,
                              style: TextStyle(
                                color: Colors.white,
                              ), 
                              decoration: InputDecoration(
                                hintText: "Arama",
                                hintStyle: TextStyle(
                                  color: Colors.white,
                                ), 
                                border: InputBorder.none,
                                filled: true,
                                fillColor: const Color.fromARGB(255, 230, 94, 84), 
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: Colors.white,
                                ), 
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                  ), 
                                  onPressed: () {
                                    setState(() {
                                      AramadaMi = false;
                                      searchController.clear();
                                    });
                                  },
                                ),
                              ),
                            ),
                          ),
                        ]
                      : [
                          IconButton(
                            icon: Icon(Icons.search, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                AramadaMi = true;
                              });
                            },
                          ),
                          Text(
                            "Shoply",
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                            ),
                            iconSize: 30,
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CardScreen(
                                    products: AllProducts,
                                    cartIds: cartIds,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                ),
              ),

              SizedBox(height: 16),

              Text("Hoşgeldin ${widget.name}"),

              SizedBox(height: 16),

              // Banner
              Container(
                width: double.infinity,
                height: 80.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://www.bbkagp.com/wp-content/uploads/2021/12/Ankara-Model-Ajans-Profesyonel-Foto%C4%9Fraf-%C3%87ekimi.jpg",
                    ),
                    fit: BoxFit.fitWidth,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),

              SizedBox(height: 16),

              if (isLoading)
                Center(child: CircularProgressIndicator())
              else if (errorMessage != "")
                Center(child: Text(errorMessage))
              else
                Expanded(
                  child: GridView.builder(
                    // GridView.builder kullanarak ürünleri göstermek
                    itemCount: AllProducts.length, // Ürün sayısı
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // Grid düzeni
                      crossAxisCount: 2, // Her satırda 2 ürün
                      mainAxisSpacing: 10, // Ana eksen aralığı
                      crossAxisSpacing: 10, // Çapraz eksen aralığı
                      childAspectRatio: 0.7, // Çocukların en))
                    ),
                    itemBuilder: (context, index) {
                      final product = AllProducts[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProdcutDetailScreen(
                                product: product,
                                cartIds: cartIds,
                              ),
                            ),
                          );
                        },
                        child: ProductCard(product: product),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
