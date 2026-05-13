// Module 6 Assignment – Advanced OOP Concepts Practice & Bank Account System
// Author: Osim
// -------------------------------------------------------------

// Step 2: Encapsulation
class Person {
  String _name;
  int _age;

  Person(this._name, this._age);

  String get name => _name;
  int get age => _age;

  set age(int value) {
    if (value > 0) {
      _age = value;
    } else {
      print("Age must be positive!");
    }
  }
}

// Step 3: Static Variables & Methods
class Counter {
  static int _count = 0;

  Counter() {
    _count++;
  }

  static int get count => _count;
}

// Step 4: Factory Constructor
class User {
  String name;
  static final Map<String, User> _cache = {};

  factory User(String name) {
    if (_cache.containsKey(name)) {
      return _cache[name]!;
    } else {
      final user = User._internal(name);
      _cache[name] = user;
      return user;
    }
  }

  User._internal(this.name);
}

// Step 5: Singleton Pattern
class Singleton {
  static final Singleton _instance = Singleton._internal();

  factory Singleton() => _instance;

  Singleton._internal();
}

// Step 6: Mixins
mixin Logger {
  void log(String message) {
    print("LOG: $message");
  }
}

class Service with Logger {}
class Repository with Logger {}

// Step 7: Extensions
extension IntExtensions on int {
  bool isEvenNumber() => this % 2 == 0;
}

// Step 8: Operator Overloading
class Point {
  int x, y;
  Point(this.x, this.y);

  @override
  bool operator ==(Object other) =>
      other is Point && x == other.x && y == other.y;

  @override
  String toString() => "Point($x, $y)";
}

// Step 9: Copy Constructor
class Student {
  String name;
  int age;

  Student(this.name, this.age);

  Student.copy(Student other) : name = other.name, age = other.age;
}

// Step 10: Composition
class BankAccount {
  double _balance = 0;

  double get balance => _balance;

  void deposit(double amount) => _balance += amount;

  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
    } else {
      print("Insufficient funds!");
    }
  }
}

class Customer {
  String name;
  BankAccount account;

  Customer(this.name, this.account);
}

// Step 11–12: Bank Account System
class BankAccountSystem {
  double _balance = 0;

  double get balance => _balance;

  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
      print("Deposited: $amount");
    } else {
      print("Invalid deposit amount!");
    }
  }

  void withdraw(double amount) {
    if (amount > 0 && amount <= _balance) {
      _balance -= amount;
      print("Withdrew: $amount");
    } else {
      print("Invalid withdrawal!");
    }
  }

  void checkBalance() {
    print("Current Balance: $_balance");
  }
}

// Step 13: Testing Everything
void main() {
  print("=== Step 2: Encapsulation ===");
  var person = Person("Osim", 22);
  print("Name: ${person.name}, Age: ${person.age}");
  person.age = -5; // invalid
  person.age = 25; // valid
  print("Updated Age: ${person.age}");

  print("\n=== Step 3: Static Variables ===");
  var c1 = Counter();
  var c2 = Counter();
  print("Objects created: ${Counter.count}");

  print("\n=== Step 4: Factory Constructor ===");
  var u1 = User("Alice");
  var u2 = User("Alice");
  print("Same instance? ${u1 == u2}");

  print("\n=== Step 5: Singleton ===");
  var s1 = Singleton();
  var s2 = Singleton();
  print("Singleton same? ${s1 == s2}");

  print("\n=== Step 6: Mixins ===");
  var service = Service();
  service.log("Service started");
  var repo = Repository();
  repo.log("Repository connected");

  print("\n=== Step 7: Extensions ===");
  print("Is 10 even? ${10.isEvenNumber()}");

  print("\n=== Step 8: Operator Overloading ===");
  var p1 = Point(2, 3);
  var p2 = Point(2, 3);
  print("Points equal? ${p1 == p2}");
  print("Point info: $p1");

  print("\n=== Step 9: Copy Constructor ===");
  var st1 = Student("Rahim", 20);
  var st2 = Student.copy(st1);
  print("Copied Student: ${st2.name}, Age: ${st2.age}");

  print("\n=== Step 10: Composition ===");
  var acc = BankAccount();
  acc.deposit(1000);
  var cust = Customer("Karim", acc);
  print("${cust.name}'s balance: ${cust.account.balance}");

  print("\n=== Step 11–13: Bank Account System ===");
  var accountSystem = BankAccountSystem();
  accountSystem.deposit(500);
  accountSystem.checkBalance();
  accountSystem.withdraw(200);
  accountSystem.checkBalance();
  accountSystem.withdraw(400); // should fail
}
