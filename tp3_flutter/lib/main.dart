import 'package:tp3_flutter/model/geometricDesign.design.dart';
import 'package:tp3_flutter/model/point.model.dart';
import 'package:tp3_flutter/model/shape.model.dart';

void main() {
  final geometricDesign = GeometricDesign();
  geometricDesign.Add(
    Cercle(p1: Point.fromMap({'x': 10, 'y': 20}), p2: Point.fromMap({'x': 30, 'y': 40})),
  );
  geometricDesign.Add(
    Cercle(p1: Point.fromMap({'x': 33, 'y': 44}), p2: Point.fromMap({'x': 55, 'y': 66})),
  );
  geometricDesign.Add(
    Rectangle(p1: Point.fromMap({'x': 100, 'y': 200}), p2: Point.fromMap({'x': 300, 'y': 400})),
  );
  print(geometricDesign.toJson());
  geometricDesign.Show();
  geometricDesign.save("data.json");

  // Point p1=Point(y: 2.0, x: 3.0);
  // print ('${p1.x} ${p1.y}');
  // print(p1.toString());
  // var distance = p1.distanaceTo(Point(x: 5.0, y: 6.0));
  // print ('la distance entre p1 et p2 est $distance');
  // var p2 = p1.copyWith(y: 10.0,x: 20.0);
  // print(p2.toString());
  // Point p1 = const Point(y: 2.0, x: 3.0);
  // Point p2=const Point(y: 2.0, x: 3.0);
  // print(identical(p1, p2));
  // Point p3=Point.fromlist([3.0, 2.0, 1.0]);
  // print(p3.toString());
  // Point p4=Point.fromMap({'x': 3.0, 'y': 2.0, 'z': 1.0});
  // print(p4.toMap());

  //
}
