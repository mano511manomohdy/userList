class UserModel {
  final String name;
  final String email;
  final String city;
  final String company;

  UserModel({
    required this.name,
    required this.email,
    required this.city,
    required this.company,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      email: json['email'],
      city: json['address']['city'],
      company: json['company']['name'],
    );
  }
}
