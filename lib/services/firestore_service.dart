import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item.dart';

class FirestoreService {
  final CollectionReference _itemsRef =
      FirebaseFirestore.instance.collection('items');

  Future<void> addItem(Item item) async {
    await _itemsRef.add(item.toMap());
  }

  Stream<List<Item>> getItemsStream() {
    return _itemsRef.orderBy('createdAt', descending: true).snapshots().map(
      (snapshot) => snapshot.docs
          .map((doc) => Item.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> updateItem(Item item) async {
    if (item.id != null) {
      await _itemsRef.doc(item.id).update(item.toMap());
    }
  }

  Future<void> deleteItem(String id) async {
    await _itemsRef.doc(id).delete();
  }
}
