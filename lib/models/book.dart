class Book {
  final String id;
  final String title;
  final String author;

  Book({
    required this.id,
    required this.title,
    required this.author,
  });
}

final List<Book> sampleBooks = [
  Book(id: '1', title: 'Da Vinci Code', author: 'Dan Brown'),
  Book(id: '2', title: 'Da Vinci Code', author: 'Dan Brown'),
  Book(id: '3', title: 'Da Vinci Code', author: 'Dan Brown'),
  Book(id: '4', title: 'Da Vinci Code', author: 'Dan Brown'),
];