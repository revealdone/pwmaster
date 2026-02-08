class PasswordModel {
  final String title;
  final String username;
  final String password;

  PasswordModel({
    required this.title,
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {'title': title, 'username': username, 'password': password};
  }

  factory PasswordModel.fromMap(Map<String, dynamic> map) {
    return PasswordModel(
      title: map['title'],
      username: map['username'],
      password: map['password'],
    );
  }
}
