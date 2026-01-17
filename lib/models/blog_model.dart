class Blog {
  final String id;
  final String title;
  final String content;
  final String authorId;

  Blog({
    required this.id,
    required this.title,
    required this.content,
    required this.authorId,
  });

  factory Blog.fromMap(String id, Map<String, dynamic> data) {
    return Blog(
      id: id,
      title: data['title'],
      content: data['content'],
      authorId: data['authorId'],
    );
  }
}
