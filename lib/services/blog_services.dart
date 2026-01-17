import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/blog_model.dart';

class BlogService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // CREATE BLOG
 Future<void> addBlog({
    required String title,
    required String content,
    required String authorId,
    required String authorName,
  }) async {
    await _firestore.collection('blogs').add({
      'title': title,
      'content': content,
      'authorId': authorId,
      'authorName': authorName,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  // GET ALL BLOGS
  Stream<List<Blog>> getAllBlogs() {
    return _firestore
        .collection('blogs')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((e) => Blog.fromMap(e.id, e.data())).toList(),
        );
  }

  // GET USER BLOGS
  Stream<List<Blog>> getUserBlogs() {
    final user = _auth.currentUser;
    if (user == null) return const Stream.empty();

    return _firestore
        .collection('blogs')
        .where('authorId', isEqualTo: user.uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((e) => Blog.fromMap(e.id, e.data())).toList(),
        );
  }

  // DELETE BLOG
  Future<void> deleteBlog(String blogId) async {
    await FirebaseFirestore.instance.collection('blogs').doc(blogId).delete();
  }

}
