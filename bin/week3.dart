import 'dart:math';

void main() {
  // ===========================================================================
  // โครงสร้างข้อมูล (Collections)
  // ===========================================================================

  // 1. จงสร้าง List ชื่อ animals เพื่อเก็บ "Tiger", "Lion", "Cat" จากนั้นจงพิมพ์สมาชิกตัวที่ 2 (Index 1) ออกมา
  /*
  List<String> animals = ["Tiger", "Lion", "Cat"];
  print(animals[1]);
  */

  // 2. จาก List ในข้อ 1 จงใช้เมธอด .add() เพื่อเพิ่ม "Dog" ต่อท้าย List แล้วพิมพ์ List ทั้งหมดออกมา
  /*
  // (Requires animals from #1)
  // animals.add("Dog");
  // print(animals);
  */

  // 3. จาก List ในข้อ 2 (ที่มี 4 สมาชิก) จงใช้คุณสมบัติ .length เพื่อพิมพ์ "จำนวน" สมาชิกใน List ออกมา
  /*
  // (Requires animals from #2)
  // print(animals.length);
  */

  // 4. จงสร้าง Map ชื่อ studentScore เพื่อเก็บคะแนนสอบ โดยมี Key เป็น "math" (ค่า 90) และ Key "english" (ค่า 85) จากนั้นจงพิมพ์คะแนนวิชา "math" ออกมา
  /*
  Map<String, int> studentScore = {"math": 90, "english": 85};
  print(studentScore["math"]);
  */

  // 5. จงสร้าง Set ชื่อ uniqueNumbers โดยใส่ข้อมูล [10, 20, 10, 30, 20] จงพิมพ์ Set ที่ได้ออกมา
  /*
  Set<int> uniqueNumbers = {10, 20, 10, 30, 20};
  print(uniqueNumbers);
  */

  // 6. สร้าง List ชื่อ colors เก็บ ["Red", "Green", "Blue"] จงใช้เมธอด .removeAt() เพื่อลบ "Green" (Index 1) ออก แล้วพิมพ์ List ที่เหลือ
  /*
  List<String> colors = ["Red", "Green", "Blue"];
  colors.removeAt(1);
  print(colors);
  */

  // 7. สร้าง List ชื่อ numbers เก็บ [5, 10, 15, 10] จงใช้เมธอด .indexOf() เพื่อหาว่าเลข 10 อยู่ที่ Index ใด (ตัวแรก)
  /*
  List<int> numbers = [5, 10, 15, 10];
  print(numbers.indexOf(10));
  */

  // 8. จงประกาศ List ชื่อ names โดยใช้ Generics เพื่อบังคับให้เก็บได้เฉพาะ String เท่านั้น และทดลองเพิ่ม "John" และ 123 (สังเกตผลลัพธ์)
  /*
  List<String> names = [];
  names.add("John");
  // names.add(123); // Error: The argument type 'int' can't be assigned to the parameter type 'String'.
  print(names);
  */

  // 9. จงใช้ for...in loop เพื่อวนลูป List animals จากข้อ 2 และพิมพ์ "Animal: [ชื่อสัตว์]" ในแต่ละรอบ
  /*
  // (Requires animals from #2)
  // for (var animal in animals) {
  //   print("Animal: $animal");
  // }
  */

  // 10. จาก Map ในข้อ 4 จงใช้ .containsKey() เพื่อตรวจสอบว่า studentScore มี Key "science" หรือไม่ (ผลลัพธ์ควรเป็น true หรือ false)
  /*
  // (Requires studentScore from #4)
  // print(studentScore.containsKey("science"));
  */

  // 11. (Spread Operator ...): สร้าง List listA = [1, 2] และ listB = [3, 4] จงใช้ Spread Operator (...) เพื่อสร้าง List ใหม่ชื่อ combined ที่เก็บ [0, 1, 2, 3, 4, 5]
  /*
  List<int> listA = [1, 2];
  List<int> listB = [3, 4];
  List<int> combined = [0, ...listA, ...listB, 5];
  print(combined);
  */

  // 12. สร้างตัวแปร bool isPremiumUser = false จงสร้าง List ชื่อ features โดยใช้ Collection if เพื่อให้มี "Basic Feature" เสมอ แต่มี "Premium Feature" ต่อเมื่อ isPremiumUser เป็น true เท่านั้น
  /*
  bool isPremiumUser = false;
  List<String> features = [
    "Basic Feature",
    if (isPremiumUser) "Premium Feature"
  ];
  print(features);
  */

  // 13. สร้าง List original = [1, 2, 3] จงใช้ Collection for เพื่อสร้าง List ใหม่ชื่อ squares ที่เก็บค่ายกกำลังสองของ original (ผลลัพธ์ควรเป็น [1, 4, 9])
  /*
  List<int> original = [1, 2, 3];
  List<int> squares = [for (var n in original) n * n];
  print(squares);
  */

  // 14. จาก Map ในข้อ 4 จงใช้ .forEach() เพื่อพิมพ์ข้อมูลทั้งหมดในรูปแบบ "Subject: [Key], Score: [Value]"
  /*
  // (Requires studentScore from #4)
  // studentScore.forEach((key, value) {
  //   print("Subject: $key, Score: $value");
  // });
  */

  // 15. จงอธิบายสั้นๆ ว่าทำไม Set ในข้อ 5 ถึงมีสมาชิกเพียง 3 ตัว (10, 20, 30) ทั้งๆ ที่เราพยายามใส่ข้อมูล 5 ตัว (10, 20, 10, 30, 20)
  /*
  // คำตอบ: Set คือคอลเลกชันที่เก็บค่าไม่ซ้ำกัน (Unique elements) ดังนั้นค่าที่ซ้ำกันจะถูกตัดออกเหลือเพียงตัวเดียว
  */

  // ===========================================================================
  // ฟังก์ชัน (Functions)
  // ===========================================================================

  // 1. จงสร้างฟังก์ชันชื่อ printMyName ที่ไม่คืนค่า (void) และทำหน้าที่พิมพ์ชื่อเล่นของคุณออกมา จากนั้นเรียกใช้ฟังก์ชันนี้
  /*
  printMyName();
  */

  // 2. จงสร้างฟังก์ชันชื่อ getCurrentYear ที่คืนค่า (return) เป็น int โดยให้คืนค่าเป็นปี ค.ศ. ปัจจุบัน (เช่น 2024) จากนั้นเรียกใช้และพิมพ์ค่าที่ได้
  /*
  print(getCurrentYear());
  */

  // 3. จงสร้างฟังก์ชันชื่อ multiply รับพารามิเตอร์ int a และ int b (แบบตามตำแหน่ง) และให้คืนค่าผลคูณของ a และ b
  // (เรียกใช้ในข้อ 5)

  // 4. จงสร้างฟังก์ชันแบบย่อ (Arrow Function) ชื่อ sayGoodbye ที่ทำหน้าที่พิมพ์ "Goodbye!"
  /*
  sayGoodbye();
  */

  // 5. จากฟังก์ชัน multiply ในข้อ 3 จงเรียกใช้ฟังก์ชันโดยส่งค่า a = 10 และ b = 5 แล้วพิมพ์ผลลัพธ์ที่ได้ออกมา
  /*
  print(multiply(10, 5));
  */

  // 6. จงสร้างฟังก์ชันชื่อ showUserDetails ที่รับพารามิเตอร์แบบตั้งชื่อ ({}) สองตัวคือ String? name และ int? age และให้พิมพ์ค่าทั้งสองออกมา
  // (เรียกใช้ในข้อ 7)

  // 7. จากข้อ 6 จงเรียกใช้ showUserDetails โดยส่งค่า age = 30 และ name = "David" (สลับลำดับกัน)
  /*
  showUserDetails(age: 30, name: "David");
  */

  // 8. จงสร้างฟังก์ชันชื่อ greet รับ String name และ String greeting (แบบตั้งชื่อ) โดยให้ greeting มีค่าเริ่มต้น (Default Value) เป็น "Hello"
  /*
  greet(name: "Alice"); // Hello, Alice
  greet(name: "Bob", greeting: "Hi"); // Hi, Bob
  */

  // 9. จงแก้ไขฟังก์ชัน showUserDetails จากข้อ 6 โดยใช้คีย์เวิร์ด required เพื่อ "บังคับ" ให้ต้องส่งค่า name เสมอ (ส่วน age ยังเป็น int? เหมือนเดิมได้)
  /*
  showUserDetailsV2(name: "Eve");
  */

  // 10. สร้าง List<int> numbers = [1, 2, 3] จงใช้ .forEach() ร่วมกับฟังก์ชันที่ไม่ระบุชื่อ (Anonymous Function) เพื่อพิมพ์ค่า "Number: [เลข]" ของสมาชิกทุกตัว
  /*
  List<int> numList = [1, 2, 3];
  numList.forEach((number) {
    print("Number: $number");
  });
  */

  // 11. จงสร้างฟังก์ชัน isEven (ตรวจสอบเลขคู่) โดยใช้ Arrow Function (=>) ที่รับ int number และคืนค่าเป็น bool (true ถ้าเป็นเลขคู่, false ถ้าเป็นเลขคี่)
  /*
  print(isEven(4)); // true
  print(isEven(5)); // false
  */

  // 12. จงสร้างฟังก์ชัน logMessage ที่รับ required String message และพารามิเตอร์ตัวที่สองแบบไม่บังคับ ([]) ชื่อ String level ซึ่งมีค่าเริ่มต้นเป็น "INFO"
  /*
  logMessage("Error found");
  logMessage("Critical error", "ERROR");
  */

  // 13. จงสร้างฟังก์ชันชื่อ processNumbers ที่รับ List<int> list และ Function(int) action ฟังก์ชันนี้ต้องวนลูป list และเรียกใช้ action กับสมาชิกทุกตัว
  // (เรียกใช้ในข้อ 14, 15)

  // 14. สร้างฟังก์ชัน void printSquare(int n) (พิมพ์ค่า n*n) จากนั้นเรียกใช้ processNumbers (จากข้อ 13) โดยส่ง List [1, 2, 3] และส่งฟังก์ชัน printSquare เข้าไป
  /*
  processNumbers([1, 2, 3], printSquare);
  */

  // 15. จงเรียกใช้ processNumbers (จากข้อ 13) อีกครั้ง โดยส่ง List [10, 20] แต่ครั้งนี้ให้ส่ง "Anonymous Function" ที่ทำหน้าที่พิมพ์ "Value: [เลข]" เข้าไป
  /*
  processNumbers([10, 20], (int n) {
    print("Value: $n");
  });
  */

  // ===========================================================================
  // การเขียนโปรแกรมเชิงวัตถุ (OOP) - ตอนที่ 1
  // ===========================================================================
  // NOTE: Uncomment Class definitions at the bottom of the file for OOP Part 1

  // 1. จงสร้างคลาส (Class) ว่างๆ ชื่อ Car จากนั้น จงสร้างอ็อบเจกต์ (Object) จากคลาส Car ชื่อ myCar
  /*
  var myCar = Car();
  */

  // 2. จงเพิ่มคุณลักษณะ (Properties) 2 อย่างให้กับคลาส Car จากข้อ 1: Color, Year
  /*
  var myCar = Car();
  myCar.color = "Red";
  print(myCar.color);
  */

  // 3. จงเพิ่มเมธอด (Method) ชื่อ drive ให้กับคลาส Car โดยเมธอดนี้ทำหน้าที่พิมพ์คำว่า "The car is driving..." จากนั้นสร้างอ็อบเจกต์ myCar และเรียกใช้เมธอด drive()
  /*
  var myCar = Car();
  myCar.drive();
  */

  // 4. จงแก้ไขเมธอด drive จากข้อ 3 ให้พิมพ์ "Driving the [color] car..."
  /*
  var myCar = Car();
  myCar.color = "Red";
  myCar.drive();
  */

  // 5. จงเพิ่ม static const ชื่อ numberOfWheels ให้มีค่าเป็น 4 ในคลาส Car จากนั้น จงพิมพ์ค่านี้ออกมาโดย ไม่ต้อง สร้างอ็อบเจกต์
  /*
  print(Car.numberOfWheels);
  */

  // 6. จงสร้างคลาส Book ให้มี Properties 2 ตัว (ห้ามเป็น null): title, pages. จงสร้าง Constructor

  // 7. จากคลาส Book ในข้อ 6 จงสร้างอ็อบเจกต์ myBook โดยส่งค่า title เป็น "Dart Basics" และ pages เป็น 200
  /*
  var myBook = Book("Dart Basics", 200);
  print("Title: ${myBook.title}, Pages: ${myBook.pages}");
  */

  // 8. จงสร้างคลาส MathHelper ที่มี static method ชื่อ add รับ int a และ int b แล้วคืนค่า (return) ผลบวกของเลขทั้งสอง

  // 9. จงเรียกใช้ static method add จากข้อ 8 โดยส่งค่า 15 และ 30 แล้วพิมพ์ผลลัพธ์ออกมา (ห้ามสร้างอ็อบเจกต์ MathHelper)
  /*
  print(MathHelper.add(15, 30));
  */

  // 10. จงสร้างคลาส User ที่มี Property String username, Constructor หลัก, Named Constructor ชื่อ User.guest()... สร้างอ็อบเจกต์ guestUser
  /*
  var guestUser = User.guest();
  print(guestUser.username);
  */

  // 11. จงสร้างคลาส Circle ที่มี Property double radius ... จงสร้าง Getter ชื่อ area
  /*
  var circle = Circle(5.0);
  print(circle.area);
  */

  // 12. จงสร้างคลาส BankAccount ที่มี Property double _balance = 0 (เป็น private) จงสร้าง Setter ชื่อ deposit ...

  // 13. จากข้อ 12 จงเพิ่ม Getter ชื่อ balance (public) เพื่อใช้สำหรับอ่านค่า _balance (private)

  // 14. จงสร้างอ็อบเจกต์ myAccount ... เรียก myAccount.deposit = 100 ... เรียก myAccount.deposit = -50 ... พิมพ์ค่า myAccount.balance
  /*
  var myAccount = BankAccount();
  myAccount.deposit = 100;
  myAccount.deposit = -50; // Should not change balance
  print(myAccount.balance); // Expected: 100
  */

  // 15. จงสร้างคลาส DatabaseConnection เพิ่ม static int connectionCount = 0 ...
  /*
  var db1 = DatabaseConnection();
  var db2 = DatabaseConnection();
  var db3 = DatabaseConnection();
  print(DatabaseConnection.connectionCount); // Expected: 3
  */

  // ===========================================================================
  // การเขียนโปรแกรมเชิงวัตถุ (OOP) - ตอนที่ 2
  // ===========================================================================
  // NOTE: Uncomment Class definitions for OOP Part 2.
  // IMPORTANT: Comment out OOP Part 1 "Car" class if it conflicts, or rename.

  // 1. จงสร้างคลาสแม่ Vehicle (ยานพาหนะ) ที่มี void move() ... สร้างคลาสลูก Car ที่สืบทอด (extends) มาจาก Vehicle
  /*
  // See definitions at bottom. using Car2 extends Vehicle
  */

  // 2. จากข้อ 1 จงสร้างอ็อบเจกต์ myCar จากคลาส Car และเรียกใช้เมธอด myCar.move()
  /*
  var myCar = Car2();
  myCar.move();
  */

  // 3. จากข้อ 1 จงเขียนทับ (@override) เมธอด move() ในคลาส Car ให้พิมพ์ "Driving the car..."
  /*
  // See Car2 definition
  */

  // 4. จงสร้าง enum ชื่อ TrafficLight ให้มีค่า 3 ค่า: red, yellow, green

  // 5. จงสร้าง mixin ชื่อ Flyer (ผู็บินได้) ให้มีเมธอด void fly() ... สร้างคลาส Bird ...
  /*
  var bird = Bird();
  bird.fly();
  */

  // 6. สร้างคลาสแม่ Person ที่มี String name ... สร้างคลาสลูก Student ที่ extends Person ...
  /*
  var student = Student("John", 101);
  print(student.name);
  */

  // 7. จงสร้าง abstract class (คลาสนามธรรม) ชื่อ Database จงทดลองสร้างอ็อบเจกต์จากคลาสนี้
  /*
  // var db = Database(); // Error: Abstract classes can't be instantiated.
  */

  // 8. ใน abstract class Database จากข้อ 7 จงเพิ่ม abstract method (เมธอดนามธรรม) 1 ตัว: void connect();

  // 9. จงสร้างคลาส MySQLDatabase ที่ extends Database ... @override เมธอด connect()
  /*
  var mySql = MySQLDatabase();
  mySql.connect();
  */

  // 10. จงสร้างคลาส Logger (ทำตัวเป็น Interface) ... สร้างคลาส ConsoleLogger ...
  /*
  var logger = ConsoleLogger();
  logger.log("System started");
  */

  // 11. สร้างคลาส Animal ที่มี void eat() ... สร้างคลาส Dog ที่ extends Animal ...
  /*
  var dog = Dog();
  dog.eat();
  */

  // 12. จงอธิบายความแตกต่างหลักระหว่างการใช้ extends และ implements
  /*
  // extends: สืบทอดคุณสมบัติ (Behavior inheritance) ใช้กับ Class ทั่วไปหรือ Abstract Class ลูกจะได้อย่างแม่มา และ override ได้
  // implements: นำไปใช้เป็น Interface (Type inheritance) ต้อง Implement ทุกเมธอดและ Property เองทั้งหมด ไม่มีการสืบทอดโค้ดจริง
  */

  // 13. จงสร้าง mixin Walker ... mixin Swimmer ... คลาส Duck ...
  /*
  var duck = Duck();
  duck.walk();
  duck.swim();
  */

  // 14. จาก enum TrafficLight ในข้อ 4 จงสร้างฟังก์ชัน void checkLight(TrafficLight light) ...
  /*
  checkLight(TrafficLight.red);
  checkLight(TrafficLight.green);
  */

  // 15. จงสร้าง abstract class Shape ... สร้างคลาส Circle ที่ extends Shape ...
  /*
  var shape = CircleShape(10, "Red"); // Renamed Circle to CircleShape to avoid conflict
  print(shape.getArea());
  */
}

// =============================================================================
// DEFINITIONS (Functions & Classes)
// Uncomment the relevant sections when testing
// =============================================================================

// --- Functions Section ---

/*
// ฟังก์ชัน ข้อ 1: printMyName
void printMyName() {
  print("My Nickname"); // Replace with your name
}

// ฟังก์ชัน ข้อ 2: getCurrentYear
int getCurrentYear() {
  return DateTime.now().year;
}

// ฟังก์ชัน ข้อ 3: multiply
int multiply(int a, int b) {
  return a * b;
}

// ฟังก์ชัน ข้อ 4: sayGoodbye
void sayGoodbye() => print("Goodbye!");

// ฟังก์ชัน ข้อ 6: showUserDetails
void showUserDetails({String? name, int? age}) {
  print("Name: $name, Age: $age");
}

// ฟังก์ชัน ข้อ 8: greet
void greet({required String name, String greeting = "Hello"}) {
  print("$greeting, $name");
}

// ฟังก์ชัน ข้อ 9: showUserDetails (V2 - required name)
void showUserDetailsV2({required String name, int? age}) {
  print("Name: $name, Age: $age");
}

// ฟังก์ชัน ข้อ 11: isEven
bool isEven(int number) => number % 2 == 0;

// ฟังก์ชัน ข้อ 12: logMessage
void logMessage(String message, [String level = "INFO"]) {
  print("[$level] $message");
}

// ฟังก์ชัน ข้อ 13: processNumbers
void processNumbers(List<int> list, Function(int) action) {
  for (var item in list) {
    action(item);
  }
}

// ฟังก์ชัน ข้อ 14: printSquare
void printSquare(int n) {
  print(n * n);
}
*/

// --- OOP Part 1 Classes ---

/*
// OOP 1 ข้อ 1-5: Car
class Car {
  String? color; // ข้อ 2
  int? year; // ข้อ 2
  static const int numberOfWheels = 4; // ข้อ 5

  // ข้อ 3, 4
  void drive() {
    print("Driving the ${color} car...");
  }
}

// OOP 1 ข้อ 6: Book
class Book {
  String title;
  int pages;
  Book(this.title, this.pages);
}

// OOP 1 ข้อ 8: MathHelper
class MathHelper {
  static int add(int a, int b) {
    return a + b;
  }
}

// OOP 1 ข้อ 10: User
class User {
  String username;
  User(this.username);
  User.guest() : username = "Guest";
}

// OOP 1 ข้อ 11: Circle
class Circle {
  double radius;
  Circle(this.radius);
  double get area => pi * pow(radius, 2);
}

// OOP 1 ข้อ 12-14: BankAccount
class BankAccount {
  double _balance = 0;

  // ข้อ 12
  set deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }

  // ข้อ 13
  double get balance => _balance;
}

// OOP 1 ข้อ 15: DatabaseConnection
class DatabaseConnection {
  static int connectionCount = 0;
  DatabaseConnection() {
    connectionCount++;
  }
}
*/

// --- OOP Part 2 Classes ---

/*
// OOP 2 ข้อ 1: Vehicle
class Vehicle {
  void move() {
    print("Moving...");
  }
}

// OOP 2 ข้อ 1, 3: Car (Renamed to Car2)
// Renamed to Car2 to avoid conflict with Car in Part 1 if both active
class Car2 extends Vehicle { 
  @override
  void move() {
    print("Driving the car..."); // ข้อ 3
  }
}

// OOP 2 ข้อ 4: TrafficLight
enum TrafficLight { red, yellow, green }

// OOP 2 ข้อ 5: Flyer Mixin
mixin Flyer {
  void fly() {
    print("I am flying!");
  }
}

// OOP 2 ข้อ 5: Bird
class Bird with Flyer {}

// OOP 2 ข้อ 6: Person
class Person {
  String name;
  Person(this.name);
}

// OOP 2 ข้อ 6: Student
class Student extends Person {
  int studentId;
  Student(String name, this.studentId) : super(name);
}

// OOP 2 ข้อ 7, 8: Database
abstract class Database {
  void connect(); // ข้อ 8
}

// OOP 2 ข้อ 9: MySQLDatabase
class MySQLDatabase extends Database {
  @override
  void connect() {
    print("Connecting to MySQL...");
  }
}

// OOP 2 ข้อ 10: Logger
// Using 'implements' makes Logger an interface
class Logger { 
  void log(String message) {} 
}

// OOP 2 ข้อ 10: ConsoleLogger
class ConsoleLogger implements Logger {
  @override
  void log(String message) {
    print("LOG: $message");
  }
}

// OOP 2 ข้อ 11: Animal
class Animal {
  void eat() {
    print("Animal is eating.");
  }
}

// OOP 2 ข้อ 11: Dog
class Dog extends Animal {
  @override
  void eat() {
    super.eat();
    print("Dog is eating bones.");
  }
}

// OOP 2 ข้อ 13: Walker Mixin
mixin Walker {
  void walk() => print("Walking");
}

// OOP 2 ข้อ 13: Swimmer Mixin
mixin Swimmer {
  void swim() => print("Swimming");
}

// OOP 2 ข้อ 13: Duck
class Duck with Walker, Swimmer {}

// OOP 2 ข้อ 14: checkLight function
void checkLight(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      print("STOP");
      break;
    case TrafficLight.yellow:
      print("WAIT");
      break;
    case TrafficLight.green:
      print("GO");
      break;
  }
}

// OOP 2 ข้อ 15: Shape Abstract Class
abstract class Shape {
  String color;
  Shape(this.color);
  double getArea();
}

// OOP 2 ข้อ 15: Circle (Renamed to CircleShape)
// Renamed Circle to CircleShape to avoid conflict with Circle in Part 1
class CircleShape extends Shape {
  double radius;
  CircleShape(double radius, String color) : radius = radius, super(color);

  @override
  double getArea() => pi * radius * radius;
}
*/
