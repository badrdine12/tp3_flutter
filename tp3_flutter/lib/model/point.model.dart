import 'dart:math';

class Point {
      // double _x;
      final double x;
     final double y;
       
      //Point( this.x, required this.y);
    // Constructor for the Point class, which takes two required parameters: x and y. The constructor is marked as const, which means that it can be used to create compile-time constants.
      const  Point({ required this.x, required this.y});
    // Calculate the distance between this point and another point p using the distance formula.
    double distanaceTo(Point p){
        double w=p.x-x;
        double h=p.y-y;
        return sqrt(w*w+h*h);
    }
    // @override     // String toString() {
    //   return 'Point(x: $x, y:
    @override
    String toString() {
      return 'Point(x: $x, y: $y)';
    }
    // Creates a new Point with the same values as this one, but with the specified values for x and y.
    Point copyWith({double? x, double? y}) {
      return Point(
        x: x ?? this.x,
        y: y ?? this.y);
    }
    factory Point.fromlist(List<double> list){
      return Point(x: list[0], y: list[1]);
    }
    factory Point.fromMap(Map<String, double> json){
      return Point(x: json['x']!, y: json['y']!);
    }
    Map<String, double> toJson(){
      return {'x': x, 'y': y};
    }
    // get x => _x;
    // set x(double value) {
    //   _x = value;
    // }
}