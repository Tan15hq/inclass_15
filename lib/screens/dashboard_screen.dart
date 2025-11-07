import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/item.dart';

class DashboardScreen extends StatelessWidget {
  final _fs = FirestoreService();

  DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text('Inventory Dashboard'), centerTitle: true),
      body: StreamBuilder<List<Item>>(
        stream: _fs.getItemsStream(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!;
          final total = items.length;
          final totalValue = items.fold<double>(
              0, (sum, item) => sum + (item.price * item.quantity));
          final outOfStock = items.where((i) => i.quantity <= 0).toList();

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                _tile('Total Items', total.toString()),
                _tile('Total Inventory Value', '\$${totalValue.toStringAsFixed(2)}'),
                const SizedBox(height: 20),
                const Text('Out of Stock:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...outOfStock.map((i) => ListTile(
                      title: Text(i.name),
                      subtitle: Text(i.category),
                    )),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _tile(String label, String value) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(value),
      ),
    );
  }
}
