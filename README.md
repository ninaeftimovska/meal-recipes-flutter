# 🍽️ Meal Recipes App

A Flutter application for discovering meals and exploring recipes using the [TheMealDB API](https://www.themealdb.com/).

## 📱 About the Project

Meal Recipes is a recipe application developed with Flutter. It allows users to browse different food categories, search for meals, and view detailed recipe information, including ingredients and preparation instructions.

## ✨ Features

- **Browse Categories:** Display all available meal categories with images and descriptions.
- **Category Search:** Search through available meal categories.
- **Browse Meals:** View meals belonging to a selected category in a grid layout.
- **Meal Search:** Search for meals within the selected category.
- **Recipe Details:** View recipe images, ingredients, measurements, and cooking instructions.
- **YouTube Integration:** Open the YouTube video associated with a recipe when available.
- **Random Recipe:** Discover a random recipe using the random recipe feature.

## 🛠️ Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- URL Launcher package
- Visual Studio Code

## 📂 Project Structure

```text
lib/
├── models/
│   ├── category.dart
│   └── meal.dart
├── screens/
│   ├── categories_screen.dart
│   ├── meals_screen.dart
│   └── recipe_screen.dart
├── services/
│   └── meal_service.dart
├── widgets/
│   ├── category_card.dart
│   └── meal_card.dart
└── main.dart

screenshots/
├── categories_screen.png
├── meals_screen.png
└── recipe_details.png
```

## 📸 Screenshots

### Categories Screen
![Categories Screen](screenshots/categories_screen.png)

### Meals Screen
![Meals Screen](screenshots/meals_screen.png)

### Recipe Details Screen
![Recipe Details](screenshots/recipe_details.png)

## 🚀 Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/ninaeftimovska/meal-recipes-flutter.git
   ```

2. Navigate to the project directory:

   ```bash
   cd meal-recipes-flutter
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 🌐 API

This application uses [TheMealDB API](https://www.themealdb.com/api.php) to retrieve meal categories and recipe information.

## 👩‍💻 Author

Developed as part of a Flutter laboratory assignment.