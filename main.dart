abstract class Eater {
  void eat();
}

abstract class Sleeper {
  void sleep();
}

class Human implements Eater, Sleeper {
  @override
  void eat() => print("Eating food...");
  @override
  void sleep() => print("Sleeping...");
}

void main() {
  Human human = Human();
  human.eat();
  human.sleep();
}
