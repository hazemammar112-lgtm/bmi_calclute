import 'package:flutter/material.dart';

class appbar_widget extends StatelessWidget implements PreferredSizeWidget {
  const appbar_widget({
    super.key,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Color(0xFF24263B),
      elevation: 5,
      shadowColor: Colors.black,
      centerTitle: true,
      title: const Text('BMI Calculator',style: TextStyle(color: Colors.white, fontSize: 25)),
    );
  }
}