import 'package:flutter/material.dart';
import '../models/item.dart';
import '../services/firestore_service.dart';
import 'add_edit_item_screen.dart';
import 'dashboard_screen.dart';

class InventoryHomePage extends StatefulWidget {
  final String title;
  const InventoryHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<InventoryHomePage> createState() => _InventoryHomePageState();
}

class _InventoryHomePageState extends State<InventoryHomePage> {
  final FirestoreService _service = FirestoreService();
  String _search = '';
  String _filter = 'All';
  final categories = ['All', 'Electronics', 'Food', 'Stationery', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: const Color(0xFFFAFAF8),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
              icon: const Icon(Icons.dashboard_outlined, color: Colors.indigo),
              onPressed: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => DashboardScreen())))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            _searchAndFilter(),
            const SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<List<Item>>(
                stream: _service.getItemsStream(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  var items = snapshot.data ?? [];
                  items = items.where((i) {
                    final nameMatch =
                        i.name.toLowerCase().contains(_search.toLowerCase());
                    final catMatch = _filter == 'All' || i.category == _filter;
                    return nameMatch && catMatch;
                  }).toList();

                  if (items.isEmpty) {
                    return const Center(child: Text("No items found."));
                  }

                  return ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final item = items[i];
                      return Dismissible(
                        key: Key(item.id ?? ''),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.redAccent,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) {
                          if (item.id != null) _service.deleteItem(item.id!);
                        },
                        child: Card(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          child: ListTile(
                            title: Text(item.name),
                            subtitle: Text(
                                "Category: ${item.category}\nQty: ${item.quantity}  Price: \$${item.price.toStringAsFixed(2)}"),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => AddEditItemScreen(item: item)),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => AddEditItemScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _searchAndFilter() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: const InputDecoration(
              hintText: "Search by name",
              prefixIcon: Icon(Icons.search),
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
        const SizedBox(width: 8),
        DropdownButton<String>(
          value: _filter,
          items: categories
              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
              .toList(),
          onChanged: (v) => setState(() => _filter = v ?? 'All'),
        ),
      ],
    );
  }
}
