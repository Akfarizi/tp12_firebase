import 'package:cloud_firestore/cloud_firestore.dart';
import 'item.dart';

class FirebaseController {
  static const String _collectionName = 'data_users';

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Item>> streamUsers() { 
    return _firestore 
        .collection(_collectionName)
        .orderBy('createdAt', descending: true)
        .snapshots() 
        .map((snapshot) {
          return snapshot.docs.map((doc) => Item.fromFirestore(doc)).toList();
        });
  }

  Future<bool> createUsers(String title, String description) async {
    try {
      await _firestore.collection(_collectionName).add({
        'title': title,
        'description': description,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return true;
    } catch (e) {
      print("Error creating user: $e");
      return false;
    }
  }

  Future<bool> updateUser(String id, String title, String description) async {
    try {
      await _firestore.collection(_collectionName).doc(id).update({
        'title': title,
        'description': description,
      });
      return true;
    } catch (e) {
      print("Error updating user (ID: $id): $e");
      return false;
    }
  }

  Future<bool> deleteUser(String id) async {
    try {
      await _firestore.collection(_collectionName).doc(id).delete();
      return true;
    } catch (e) {
      print("Error deleting user (ID: $id): $e");
      return false;
    }
  }
}
