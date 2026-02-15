class PostModel {
  final int id;
  final String title;
  final String price;
  final String description;
  final String category;
  final String image;


  PostModel({required this.id, required this.title, required this.price, required this.description, required this.category, required this.image});

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      price: json['price'].toString(),
      description: json['description'],
      category: json['category'],
      image: json['image'],

    );
  }
}
