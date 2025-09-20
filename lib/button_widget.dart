import 'package:flutter/material.dart';
import 'app_colors.dart';

class ButtonWidget extends StatelessWidget {
  final String text;
  final Color? color;
  final Function()? onTap;

  const ButtonWidget({
    super.key,
    required this.text,
    this.color = AppColors.darkGray,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
     onTap: onTap,
    child: Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 21, color: Colors.white),
      ),
    )
    );
  }
}
