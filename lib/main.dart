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
      home: ProductPage(),
    );
  }
}

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  // PRODUCT DATA
  final List<Map<String, dynamic>> products = [
    {
      "name": "Mint T-Shirt",
      "price": "\$212.5",
      "oldPrice": "\$250",
      "discount": "15%",
      "image": "assets/images/t-shirt.jpg",
    },
    {
      "name": "Classic White Shoe",
      "price": "\$180.0",
      "oldPrice": "\$200",
      "discount": "10%",
      "image": "assets/images/shoe.jpg",
    },
    {
      "name": "Light Blue Hoodie Jacket",
      "price": "\$150.0",
      "oldPrice": "\$190",
      "discount": "20%",
      "image": "assets/images/jacket.jpg",
    },
    {
      "name": "Watch",
      "price": "\$99.0",
      "oldPrice": "\$120",
      "discount": "5%",
      "image": "assets/images/watch.jpg",
    },
  ];

  // CATEGORY DATA
  final List<Map<String, dynamic>> categories = [
    {
      "name": "Tshirt",
      "icon": Icons.checkroom,
    },
    {
      "name": "Shoes",
      "icon": Icons.shopping_bag,
    },
    {
      "name": "Bag",
      "icon": Icons.work,
    },
    {
      "name": "Dress",
      "icon": Icons.dry_cleaning,
    },
    {
      "name": "Watch",
      "icon": Icons.watch,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.grey.shade100,
        elevation: 0,

        title: const Text(
          "Products",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),

      // BODY
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // SEARCH BAR
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),

              child: const Row(
                children: [
                  Expanded(
                    child: Text(
                      "Search men fashion...",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  Icon(
                    Icons.search,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CATEGORY LIST
            SizedBox(
              height: 90,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,

                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),

                    child: Column(
                      children: [

                        // CATEGORY ICON
                        Container(
                          width: 60,
                          height: 60,

                          decoration: BoxDecoration(
                            color: Colors.pink.shade100,
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: Icon(
                            categories[index]["icon"],
                            color: Colors.red,
                            size: 30,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          categories[index]["name"],
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // PRODUCT TITLE
            const Text(
              "967 Products",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "Based on your filter",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 20),

            // PRODUCT GRID
            Expanded(
              child: ListView.builder(
                itemCount: (products.length / 2).ceil(),

                itemBuilder: (context, rowIndex) {
                  int firstIndex = rowIndex * 2;
                  int secondIndex = firstIndex + 1;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),

                    child: Row(
                      children: [

                        // LEFT PRODUCT
                        Expanded(
                          child: productCard(products[firstIndex]),
                        ),

                        const SizedBox(width: 16),

                        // RIGHT PRODUCT
                        Expanded(
                          child: secondIndex < products.length
                              ? productCard(products[secondIndex])
                              : const SizedBox(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PRODUCT CARD
  Widget productCard(Map<String, dynamic> product) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PRODUCT IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(16),

              child: Container(
                height: 140,
                width: double.infinity,
                color: Colors.grey.shade100,

                child: Image.asset(
                  product["image"],
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // PRODUCT NAME
            Text(
              product["name"],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // PRICE SECTION
            Row(
              children: [

                // PRICE
                Text(
                  product["price"],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 6),

                // OLD PRICE
                Text(
                  product["oldPrice"],
                  style: const TextStyle(
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),

                const Spacer(),

                // DISCOUNT BOX
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(8),
                  ),

                  child: Text(
                    product["discount"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}