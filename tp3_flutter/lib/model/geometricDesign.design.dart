import 'dart:convert';
import 'dart:io';

import 'package:tp3_flutter/model/shape.model.dart';

class GeometricDesign {
  List<Shape> shapes = [];
  // Constructor for the GeometricDesign class, which initializes an empty list of shapes.
  GeometricDesign();
  Shape Add(Shape shape) {
    shapes.add(shape);
    return shape;
  }

  String toJson() {
    JsonEncoder jsonEncoder = JsonEncoder.withIndent(" ");
    return jsonEncoder.convert({"shapes": shapes});
  }

  void save(String fileName) {
    // Save the JSON string to a file or database
    File file = File(fileName);
    file.writeAsString(toJson());
  }

  void Show() {
    print("geometric design start:");
    for (var shape in shapes) {
      print("_" * 70);
      print(shape.toString());
      print('Area: ${shape.getArea()}');
      print('Perimeter: ${shape.getPerimeter()}');
      if (shape is Rectangle) {
        print('Width: ${shape.getWidth()}');
        print('Height: ${shape.getHeight()}');
      } else if (shape is Cercle) {
        print('Radius: ${shape.getRadius()}');
      }
    }
  }
}
