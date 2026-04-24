import 'package:flutter/material.dart';
import 'package:nav_bars/classses/post_class.dart';
import 'package:nav_bars/widgets/add_post_dialog.dart';
import 'package:nav_bars/widgets/custom_card_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Future<void> _addPost(Post post) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await FirebaseFirestore.instance.collection('posts').add({
      'userId': user.uid,
      'title': post.title,
      'subtitle': post.subtitle,
      'iconCode': post.icon.codePoint,
      'fontFamily': post.icon.fontFamily ?? 'MaterialIcons',
      'colorValue': post.iconColor.toARGB32(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> _deletePost(String postId) async {
    await FirebaseFirestore.instance.collection('posts').doc(postId).delete();
  }

  Future<void> _showAddPostDialog() async {
    final Post? newPost = await showDialog<Post>(
      context: context,
      builder: (ctx) => const AddPostDialog(),
    );

    if (newPost != null) {
      _addPost(newPost);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('posts')
            .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Błąd bazy danych'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text('Ups, tu niczego nie ma'));
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              final post = Post(
                title: data['title'],
                subtitle: data['subtitle'],
                icon: IconData(
                  data['iconCode'],
                  fontFamily: data['fontFamily'],
                ),
                iconColor: Color(data['colorValue']),
              );

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Dismissible(
                  key: ValueKey(doc.id),
                  onDismissed: (_) => _deletePost(doc.id),
                  child: CustomCardWidget(
                    post: post,
                    onDeletePressed: () => _deletePost(doc.id),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddPostDialog,
        shape: const CircleBorder(),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
