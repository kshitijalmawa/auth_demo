import 'package:auth_demo/model/products.dart';
import 'package:auth_demo/services/api_service.dart';
import 'package:flutter/material.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Products',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: FutureBuilder<List<ProductModel>>(
        future: ApiService.instance.fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products found'));
          }

          final products = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                color: Colors.grey[50],
                elevation: 4,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child:
                            (product.imageUrl != null &&
                                product.imageUrl!.isNotEmpty)
                            ? Image.network(
                                product.imageUrl!,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.grey[200],
                                    child: const Icon(
                                      Icons.broken_image,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              )
                            : Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.image,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '₹ ${product.price.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (product.description != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                product.description!,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => _showAddProductDialog(context),
      //   child: const Icon(Icons.add),
      // ),
    );
  }

  // void _showAddProductDialog(BuildContext context) {
  //   final nameController = TextEditingController();
  //   final descController = TextEditingController();
  //   final priceController = TextEditingController();
  //   final imageController = TextEditingController();

    // showDialog(
    //   context: context,
    //   builder: (context) {
    //     return AlertDialog(
    //       title: const Text('Add New Product'),
    //       content: SingleChildScrollView(
    //         child: Column(
    //           mainAxisSize: MainAxisSize.min,
    //           children: [
    //             TextField(
    //               controller: nameController,
    //               decoration: const InputDecoration(labelText: 'Name'),
    //             ),
    //             TextField(
    //               controller: descController,
    //               decoration: const InputDecoration(labelText: 'Description'),
    //             ),
    //             TextField(
    //               controller: priceController,
    //               decoration: const InputDecoration(labelText: 'Price'),
    //               keyboardType: TextInputType.number,
    //             ),
    //             TextField(
    //               controller: imageController,
    //               decoration: const InputDecoration(labelText: 'Image URL'),
    //             ),
    //           ],
    //         ),
    //       ),
    //       actions: [
    //         TextButton(
    //           onPressed: () => Navigator.pop(context),
    //           child: const Text('Cancel'),
    //         ),
    //         ElevatedButton(
    //           onPressed: () async {
    //             final success = await ApiService.instance.createProduct(
    //               name: nameController.text,
    //               description: descController.text,
    //               price: double.tryParse(priceController.text) ?? 0.0,
    //               imageUrl: imageController.text,
    //             );

    //             if (success) {
    //               Navigator.pop(context);
    //               setState(() {
    //                 // Refresh product list
    //               });
    //               ScaffoldMessenger.of(context).showSnackBar(
    //                 const SnackBar(content: Text('Product added successfully')),
    //               );
    //             } else {
    //               ScaffoldMessenger.of(context).showSnackBar(
    //                 const SnackBar(
    //                   content: Text('Failed to add product (Check Token)'),
    //                 ),
    //               );
    //             }
    //           },
    //           child: const Text('Add'),
    //         ),
    //       ],
    //     );
    //   },
    // );
  // }
}
