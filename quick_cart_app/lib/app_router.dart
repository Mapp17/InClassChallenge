import 'package:flutter/material.dart';
import 'package:quick_cart_app/main.dart';
import 'package:quick_cart_app/pantry_cartegory.dart';
import 'package:quick_cart_app/restock_list.dart';

class PantryDetailsArgs {
  final String itemName;
  final String categotry;
  final bool isExpired;


  const PantryDetailsArgs({
   required this.itemName,
   required this.categotry,
    required this.isExpired
});
}

enum AppRoute<T> {
  home,
  pantry_category,
  restockList;


  MaterialPageRoute route(T args) {
    switch (this) {
      case AppRoute.home:
        return MaterialPageRoute(builder: (_) => const Home());
      case AppRoute.pantry_category:
        final typedArgs = args as PantryDetailsArgs;
        return MaterialPageRoute(builder: (_) => const PantryCategory(
          itemName: typedArgs.itemName,
          categotry: typedArgs.categotry,
          isExpired: typedArgs.isExpired
        )
            settings: const RouteSettings(name: "pantryCategory"),
        );
      case AppRoute.restockList:
        return const RestockList();
    }

}
}

extension NavigatorRouterExtension on BuildContext {
  void pushRoute<T>(AppRoute<T> route, T args) {
    Navigator.of(this).push(route.route(args));
  }

  void pushReplacementRoute<T>(AppRoute<T> route, T args) {
    Navigator.of(this).pushReplacement(route.route(args));
  }

  void pushRouteNoArgs(AppRoute<void> route) {
    Navigator.of(this).push(route.route(null));
  }
}
