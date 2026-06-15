import 'dart:math';

import 'package:tp3_flutter/model/point.model.dart';

abstract class Shape {
  final Point p1;
  final Point p2;

  Shape({required this.p1, required this.p2});
  // Abstract method to calculate the area of the shape. This method must be implemented by any class that extends Shape.
  double getArea();
  double getPerimeter();
  Map<String, dynamic> toJson();
  @override
  String toString() {
    return 'Shape(p1: $p1, p2: $p2)';
  }
  
}

class Cercle extends Shape {
  Cercle({required super.p1, required super.p2});

  @override
  double getArea() {
      double radius = getRadius();
    return pi * radius * radius;
  }
  @override
  double getPerimeter() {
    double radius = getRadius();
    return 2 * pi * radius;
  }

  double getRadius(){
    return p1.distanaceTo(p2);
  }
  @override
  String toString() {
    return 'Cercle(p1: $p1, p2: $p2)';
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      'type': 'Cercle',
      'p1': p1.toJson(),
      'p2': p2.toJson()
    };
  }
}
class Rectangle extends Shape {
  Rectangle({required super.p1, required super.p2});

  @override
  double getArea() {
    double width = (p2.x - p1.x).abs();
    double height = (p2.y - p1.y).abs();
    return width * height;
  }
  @override
  double getPerimeter() {
    double width = (p2.x - p1.x).abs();
    double height = (p2.y - p1.y).abs();
    return 2 * (width + height);
  }

  @override
  String toString() {
    return 'Rectangle(p1: $p1, p2: $p2)';
  }
  double getWidth() {
    return (p2.x - p1.x).abs();
  }
  double getHeight() {
    return (p2.y - p1.y).abs();
  }
  @override
  Map<String, dynamic> toJson() {
    return {
      'type': 'Rectangle',
      'p1': p1.toJson(),
      'p2': p2.toJson()
    };
  }
}

