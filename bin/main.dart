// Module 5 Live Test - Dart OOP Solutions

// 1 Student Class
class Student {
  String name;
  int roll;

  // Constructor
  Student(this.name, this.roll);

  // Method to display info
  void displayInfo() {
    print("Student Info -> Name: $name, Roll: $roll");
  }
}

// 2 Inheritance: Person & Teacher
class Person {
  String name;

  Person(this.name);
}

class Teacher extends Person {
  String subject;

  Teacher(String name, this.subject) : super(name);

  void displayInfo() {
    print("Teacher Info -> Name: $name, Subject: $subject");
  }
}

// 3 Abstraction: Shape & Circle
abstract class Shape {
  double _area = 0;

  // Abstract method
  void calculateArea();

  // Setter
  void set area(double value) {
    _area = value;
  }

  // Getter
  double get area => _area;
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  void calculateArea() {
    _area = 3.1416 * radius * radius;
  }
}

// Main Function - Run All
void main() {
  // Student
  Student s1 = Student("Rahim", 101);
  s1.displayInfo();

  print("------------");

  // Teacher
  Teacher t1 = Teacher("Mr. Karim", "Mathematics");
  t1.displayInfo();

  print("------------");

  // Circle
  Circle c1 = Circle(5);
  c1.calculateArea();
  print("Circle Area: ${c1.area}");
}
