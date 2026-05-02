import 'package:cloud_firestore/cloud_firestore.dart';

class Post {
  final String id;
  final String userId;
  final String userEmail;
  final String title;
  final String description;
  final String category;
  final String? imageUrl;
  final GeoPoint location;
  final DateTime createdAt;
  final int likes;
  final List<String> likedBy;

  Post({
    required this.id,
    required this.userId,
    required this.userEmail,
    required this.title,
    required this.description,
    required this.category,
    this.imageUrl,
    required this.location,
    required this.createdAt,
    this.likes = 0,
    this.likedBy = const [],
  });

  // Convert Firestore document to Post object
  factory Post.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Post(
      id: doc.id,
      userId: data['userId'],
      userEmail: data['userEmail'],
      title: data['title'],
      description: data['description'],
      category: data['category'],
      imageUrl: data['imageUrl'],
      location: data['location'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      likes: data['likes'] ?? 0,
      likedBy: List<String>.from(data['likedBy'] ?? []),
    );
  }

  // Convert Post object to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'userEmail': userEmail,
      'title': title,
      'description': description,
      'category': category,
      'imageUrl': imageUrl,
      'location': location,
      'createdAt': Timestamp.fromDate(createdAt),
      'likes': likes,
      'likedBy': likedBy,
    };
  }
}
