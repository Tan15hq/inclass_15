import 'package:flutter/material.dart';
import '../models/item.dart';
import '../services/firestore_service.dart';

class AddEditItemScreen extends StatefulWidget {
  final Item? item;
  const AddEditItemScreen({Key? key, this.item}) : super(key: key);

  @override
  State<AddEditItemScreen> createState() => _AddEditItemScreenState();
}

class _AddEditItemScreenState extends State<AddEditItemScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fs = FirestoreService();

  late TextEditingController _name;
  late TextEditingController _qty;
  late TextEditingController _price;
  late TextEditingController _category;

  @override
  void initState() {
    super.initState();
    final i = widget.item;
    _name = TextEditingController(text: i?.name ?? '');
    _qty = TextEditingController(text: i?.quantity.toString() ?? '0');
    _price = TextEditingController(text: i?.price.toString() ?? '0');
    _category = TextEditingController(text: i?.category ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.item != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Item' : 'Add Item'),
        backgroundColor: const Color(0xFFFAFAF8),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: _name,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Enter name' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _qty,
                    decoration: const InputDecoration(labelText: 'Quantity'),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _price,
                    decoration: const InputDecoration(labelText: 'Price'),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _category,
                    decoration: const InputDecoration(labelText: 'Category'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: Text(isEdit ? 'Update' : 'Save'),
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigoAccent),
                  ),
                  if (isEdit)
                    TextButton.icon(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      label: const Text("Delete",
                          style: TextStyle(color: Colors.redAccent)),
                      onPressed: () async {
                        if (widget.item?.id != null) {
                          await _fs.deleteItem(widget.item!.id!);
                          if (mounted) Navigator.pop(context);
                        }
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final item = Item(
      id: widget.item?.id,
      name: _name.text,
      quantity: int.tryParse(_qty.text) ?? 0,
      price: double.tryParse(_price.text) ?? 0,
      category: _category.text,
      createdAt: widget.item?.createdAt ?? DateTime.now(),
    );
    if (widget.item == null) {
      await _fs.addItem(item);
    } else {
      await _fs.updateItem(item);
    }
    if (mounted) Navigator.pop(context);
  }
}
