import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(

        // APP BAR
        appBar: AppBar(
          title: const Text('Product Showcase'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),

        // BODY
        body: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // HEADING
              const Text(
                'Our Products',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // PRODUCT GRID
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.75,

                  children: [

                    // skin care
                    productCard(
                      'https://media.istockphoto.com/id/2185993729/photo/advertising-concepts-of-skin-care-cosmetics-with-cream-in-jar-serum-and-moisturizer.jpg?s=612x612&w=0&k=20&c=1tTIsGEYgQojudsg4CacmpUXfLkGo6UsSFzznTT6KVI=',
                      'skin care',
                      '₹5000',
                    ),

                    // accesories
                    productCard(
                      'https://images.unsplash.com/3/www.madebyvadim.com.jpg?ixid=NHwxMjA3fDA&ixlib=rb-4.1.0',
                      'Accessories',
                      '₹3000',
                    ),

                    // BAG
                    productCard(
                      'https://images.unsplash.com/photo-1548036328-c9fa89d128fa',
                      'Bag',
                      '₹1500',
                    ),

                    // toys
                    productCard(
                      'https://jellico.in/cdn/shop/files/Seated_salmon-pink_plush_bunny.png?v=1794029524&width=1445',
                      'Toy',
                      '₹2000',
                    ),

                    // GLASSES
                    productCard(
                      'https://images.unsplash.com/photo-1511499767150-a48a237f0083',
                      'Glasses',
                      '₹1000',
                    ),

                    // iphone
                    productCard(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRX7tMiziOOsKd-GzQA85oEB9fCRFJ7cg1hP4Xx5S5gmA&s=10',
                      'I phone',
                      '₹10000',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // PRODUCT CARD FUNCTION
  Widget productCard(String image, String name, String price) {

    return Card(
      elevation: 3,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          // NETWORK IMAGE
          Image.network(
            image,
            height: 200,
            fit: BoxFit.contain,

            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.image_not_supported,
                size: 80,
              );
            },
          ),

          const SizedBox(height: 10),

          // PRODUCT NAME
          Text(
            name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          // PRICE
          Text(
            price,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}