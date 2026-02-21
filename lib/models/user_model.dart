class User {
  final int id;
  final String name;
  final String job;

  User({required this.id, required this.name, required this.job});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name'] ?? '',
      job: json['job'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'job': job};
  }
}
