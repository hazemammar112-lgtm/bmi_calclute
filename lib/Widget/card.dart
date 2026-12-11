import 'package:flutter/material.dart';

class card extends StatelessWidget {
  const card({
    super.key,
    required this.maleIcon,
    required this.text1, required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final IconData maleIcon;
  final String text1;
  final Color color;

  final bool isSelected;       
  final VoidCallback onTap; 
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        width: 155,
      
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : color,
      
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(maleIcon, color: Colors.white, size: 120),
            const SizedBox(height: 10),
             Text(
              text1,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
