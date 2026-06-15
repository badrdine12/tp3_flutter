# TP3 Flutter - Gestionnaire de Formes Géométriques

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)

Une application Flutter pour la gestion et la manipulation de formes géométriques (cercles, rectangles, etc.) avec support de sérialisation JSON et visualisation des données.

## 📋 Table des matières

- [Vue d'ensemble](#vue-densemble)
- [Prérequis](#prérequis)
- [Installation](#installation)
- [Structure du projet](#structure-du-projet)
- [Architecture](#architecture)
- [Utilisation](#utilisation)
- [Fonctionnalités](#fonctionnalités)
- [Modèles de données](#modèles-de-données)
- [Exemples](#exemples)
- [Contribution](#contribution)
- [Ressources](#ressources)

## 🎯 Vue d'ensemble

Ce projet est une application Flutter dédiée à la gestion de designs géométriques. Il permet de :

- Créer et manipuler des formes géométriques (cercles, rectangles)
- Gérer des collections de formes
- Sérialiser/désérialiser les données en JSON
- Afficher les informations des formes
- Persister les données dans des fichiers JSON

**Cas d'usage :** TP3 (Travaux Pratiques) pour l'enseignement de la programmation Dart/Flutter avec concepts orientés objet.

## 🔧 Prérequis

Avant de commencer, assurez-vous d'avoir installé :

- **Flutter SDK** (version 3.10.4 ou supérieure)
  - [Installer Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK** (inclus avec Flutter)
- **Android Studio** ou **Xcode** (selon votre plateforme cible)
- **Git** (optionnel)

Vérifiez votre installation :

```bash
flutter --version
dart --version
```

## 💻 Installation

### 1. Cloner ou télécharger le projet

```bash
git clone <repository-url>
cd tp3_flutter
```

### 2. Récupérer les dépendances

```bash
flutter pub get
```

### 3. Lancer l'application

```bash
flutter run
```

Pour lancer sur une plateforme spécifique :

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d web

# Linux
flutter run -d linux

# Windows
flutter run -d windows

# macOS
flutter run -d macos
```

## 📁 Structure du projet

```
tp3_flutter/
├── lib/
│   ├── main.dart                          # Point d'entrée principal
│   └── model/
│       ├── point.model.dart               # Modèle Point
│       ├── shape.model.dart               # Modèle abstrait Shape et implémentations
│       └── geometricDesign.design.dart    # Gestionnaire de designs géométriques
├── test/
│   └── widget_test.dart                   # Tests unitaires
├── android/                               # Configuration Android native
├── ios/                                   # Configuration iOS native
├── web/                                   # Configuration Web
├── windows/                               # Configuration Windows native
├── linux/                                 # Configuration Linux native
├── macos/                                 # Configuration macOS native
├── pubspec.yaml                           # Dépendances et configuration
├── analysis_options.yaml                  # Options d'analyse statique
└── README.md                              # Ce fichier
```

## 🏗️ Architecture

### Modèles de données

#### **Point** (`point.model.dart`)

Représente un point en 2D avec coordonnées x et y.

```dart
Point(x: 10.0, y: 20.0)
Point.fromMap({'x': 10, 'y': 20})
Point.fromList([10.0, 20.0])
```

#### **Shape** (`shape.model.dart`)

Classe abstraite définissant l'interface commune pour toutes les formes.

Implémentations :
- **Cercle** : Défini par deux points (centre et point sur le périmètre)
- **Rectangle** : Défini par deux points (coins opposés)

#### **GeometricDesign** (`geometricDesign.design.dart`)

Gestionnaire de collection de formes géométriques.

Fonctionnalités :
- Ajout de formes (`Add`)
- Affichage des formes (`Show`)
- Sérialisation JSON (`toJson`)
- Sauvegarde en fichier (`save`)
- Chargement depuis fichier (`load`)

## 🚀 Utilisation

### Exemple basique

```dart
import 'package:tp3_flutter/model/geometricDesign.design.dart';
import 'package:tp3_flutter/model/point.model.dart';
import 'package:tp3_flutter/model/shape.model.dart';

void main() {
  // Créer un design géométrique
  final geometricDesign = GeometricDesign();

  // Ajouter des cercles
  geometricDesign.Add(
    Cercle(
      p1: Point.fromMap({'x': 10, 'y': 20}),
      p2: Point.fromMap({'x': 30, 'y': 40}),
    ),
  );

  // Ajouter des rectangles
  geometricDesign.Add(
    Rectangle(
      p1: Point.fromMap({'x': 100, 'y': 200}),
      p2: Point.fromMap({'x': 300, 'y': 400}),
    ),
  );

  // Afficher les formes
  geometricDesign.Show();

  // Exporter en JSON
  print(geometricDesign.toJson());

  // Sauvegarder dans un fichier
  geometricDesign.save("data.json");
}
```

## ✨ Fonctionnalités

- ✅ Création et gestion de formes géométriques
- ✅ Calcul de distances entre points
- ✅ Sérialisation/Désérialisation JSON
- ✅ Persistance des données
- ✅ Support multi-plateforme (Android, iOS, Web, Windows, Linux, macOS)
- ✅ Modèle objet bien structuré

## 📊 Modèles de données

### Point

```dart
class Point {
  double x;
  double y;
  
  // Constructeurs
  Point({required this.x, required this.y});
  Point.fromMap(Map<String, dynamic> map);
  Point.fromList(List<double> list);
  
  // Méthodes
  double distanceTo(Point other);
  Point copyWith({double? x, double? y});
  Map<String, dynamic> toMap();
}
```

### Shape (Abstrait)

```dart
abstract class Shape {
  void display();
  Map<String, dynamic> toJson();
}
```

### Cercle et Rectangle

```dart
class Cercle extends Shape {
  Point p1; // Centre
  Point p2; // Point sur périmètre
  
  Cercle({required this.p1, required this.p2});
  
  @override
  void display();
  
  @override
  Map<String, dynamic> toJson();
}

class Rectangle extends Shape {
  Point p1; // Coin 1
  Point p2; // Coin opposé
  
  Rectangle({required this.p1, required this.p2});
  
  @override
  void display();
  
  @override
  Map<String, dynamic> toJson();
}
```

## 📝 Exemples

### Créer un point

```dart
// Constructeur direct
var p1 = Point(x: 3.0, y: 2.0);

// À partir d'une map
var p2 = Point.fromMap({'x': 10, 'y': 20});

// À partir d'une liste
var p3 = Point.fromList([5.0, 8.0]);

// Distance entre deux points
var distance = p1.distanceTo(p2);
print('Distance: $distance');

// Copier avec modification
var p4 = p1.copyWith(x: 10.0);
```

### Gérer un design géométrique

```dart
final design = GeometricDesign();

// Ajouter une forme
design.Add(Cercle(
  p1: Point(x: 0, y: 0),
  p2: Point(x: 5, y: 5),
));

// Afficher toutes les formes
design.Show();

// Obtenir JSON
var jsonData = design.toJson();

// Sauvegarder
design.save("mon_design.json");
```

## 🤝 Contribution

Les contributions sont bienvenues ! Pour contribuer :

1. **Fork** le projet
2. **Créer une branche** pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. **Commit** vos changements (`git commit -m 'Add some AmazingFeature'`)
4. **Push** vers la branche (`git push origin feature/AmazingFeature`)
5. **Ouvrir une Pull Request**

## 📚 Ressources

- [Documentation Flutter](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides/language/language-tour)
- [Flutter Best Practices](https://flutter.dev/docs/testing/best-practices)
- [Dart JSON Serialization](https://dart.dev/guides/json)

