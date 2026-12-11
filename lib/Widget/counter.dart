
import 'package:flutter/material.dart';

class Counter extends StatelessWidget {
  const Counter({super.key, required this.color1, required this.weight, required this.text, required this.onAdd, required this.onRemove});

  final Color color1;
  final int weight;
  final String text;
  final VoidCallback onAdd;
final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: 155,
    
      decoration: BoxDecoration(
        color: color1,
    
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              color: Color(0xFF8B8C9E),
              fontSize: 20,
              fontWeight: FontWeight(300),
            ),
          ),
          SizedBox(height: 4),
          Text(
            '$weight',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF8B8C9E),
                child: IconButton(
                  icon: Icon(Icons.remove, color: Colors.white),
                  onPressed: () {
                    onRemove();
                  },
                ),
              ),
    
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF8B8C9E),
                child: IconButton(
                  icon: Icon(Icons.add, color: Colors.white),
                  onPressed: () {
                    onAdd();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
