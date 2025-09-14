class User {
  final int id;
  final String name;
  static final Map<int, User> _cahche = {};

  factory User(int id, String name) {
    final normalized = name.toLowerCase();

    if (_cahche.containsKey(id)) return _cahche[id]!;

    final user = User._internal(id, normalized);
    _cahche[id] = user;
    return user;
  }

  User._internal(this.id, this.name);

  @override
  String toString() => 'User($id,$name)';
}

void main() {
  var ob1 = User(1, "abdullah");
  var ob2 = User(1, "abbasi");
  print(ob1 == ob2);
  print(ob1);
}
