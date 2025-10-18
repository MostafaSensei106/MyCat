import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sensei_pets/core/routes/routes.dart';
import 'package:sensei_pets/features/bottom_bar/presentation/views/bottom_bar.dart';
import 'package:sensei_pets/features/pets/data/models/breeds_model/breeds_model.dart';
import 'package:sensei_pets/features/pets/presentation/views/pet_detail_view.dart';
import 'package:sensei_pets/features/pets/presentation/views/pets_view.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.onboarding:
      //   return MaterialPageRoute(
      //     builder: (_) => const OnboardingView(),
      //   );

      case Routes.petsView:
        return MaterialPageRoute(builder: (_) => const PetsView());
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const BottomBar());
      case Routes.petDetail:
        final args = settings.arguments as Map<String, dynamic>;
        final breed = args['breed'] as BreedsModel;
        final isFavorite = args['isFavorite'] as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => PetDetailView(breed: breed, isFavorite: isFavorite),
        );
      default:
        return CupertinoPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route found in ${settings.name}')),
          ),
        );
    }
  }
}
