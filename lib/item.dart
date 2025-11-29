import 'package:cloud_firestore/cloud_firestore.dart';

class Item {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;

  Item({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
  });

  factory Item.fromFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    final data = snapshot.data();
    final timestamp = data['createdAt'] as Timestamp?;

    return Item(
      id: snapshot.id,
      title: data['title']?.toString() ?? 'Tanpa Judul',
      description: data['description']?.toString() ?? 'Tidak ada deskripsi',
      createdAt: timestamp?.toDate() ?? DateTime.now(),
    );
  }
}
