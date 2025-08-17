class Tour {
  final String id;
  final String title;
  final String description;
  final double price;
  final String category;
  final String imageUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final double rating;
  final int totalReviews;
  final List<String> highlights;
  final List<String> included;
  final List<String> notIncluded;
  bool isFavorite;

  Tour({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
    required this.location,
    this.rating = 0.0,
    this.totalReviews = 0,
    this.highlights = const [],
    this.included = const [],
    this.notIncluded = const [],
    this.isFavorite = false,
  });

  String get duration {
    final days = endDate.difference(startDate).inDays + 1;
    return '$days ${days == 1 ? 'day' : 'days'}';
  }

  String get formattedPrice {
    return '₹${price.toStringAsFixed(2)}';
  }

  String get ratingDisplay {
    return '$rating ($totalReviews reviews)';
  }
}
