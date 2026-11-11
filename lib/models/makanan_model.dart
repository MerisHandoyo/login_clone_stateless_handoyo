class MakananModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final double rating;
  final String thumbnail;
  final List<ReviewModel> reviews;

  MakananModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.rating,
    required this.thumbnail,
    required this.reviews,
  });

  factory MakananModel.fromJson(Map<String, dynamic> json) {
    return MakananModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      thumbnail: json['thumbnail'],
      reviews: (json['reviews'] as List)
          .map((item) => ReviewModel.fromJson(item))
          .toList(),
    );
  }
}

class ReviewModel {
  final int rating;
  final String comment;
  final String reviewerName;

  ReviewModel({
    required this.rating,
    required this.comment,
    required this.reviewerName,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      rating: json['rating'],
      comment: json['comment'],
      reviewerName: json['reviewerName'],
    );
  }
}