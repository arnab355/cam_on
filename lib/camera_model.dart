import 'package:cloud_firestore/cloud_firestore.dart';

class CameraAsset {
  final String id;
  final String name;
  final String category;
  final int stock;

  CameraAsset({
    required this.id,
    required this.name,
    required this.category,
    required this.stock,
  });

  // Convert a Firestore Document into a clean Dart Object
  factory CameraAsset.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return CameraAsset(
      id: doc.id,
      name: data['name'] ?? 'Unknown Camera',
      category: data['category'] ?? 'General',
      stock: (data['stock'] ?? 0).toInt(),
    );
  }
}
