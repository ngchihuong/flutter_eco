import 'package:e_commerce_app_ui/controllers/navigations_controller.dart';
import 'package:e_commerce_app_ui/controllers/theme_controller.dart';
import 'package:e_commerce_app_ui/view/account_screen.dart';
import 'package:e_commerce_app_ui/view/home_screen.dart';
import 'package:e_commerce_app_ui/view/shopping_screen.dart';
import 'package:e_commerce_app_ui/view/widgets/custom_bottom_navbar.dart';
import 'package:e_commerce_app_ui/view/wishlist_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();

    return GetBuilder<ThemeController>(
      builder: (themeController) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Obx(
            () => IndexedStack(
              key: ValueKey(navigationController.currentIndex.value),
              index: navigationController.currentIndex.value,
              children: const [
                HomeScreen(),
                ShoppingScreen(),
                WishlistScreen(),
                AccountScreen(),
              ],
            ),
          ),
        ),
        bottomNavigationBar:const CustomBottomNavbar(),
      ),
    );
  }
}
