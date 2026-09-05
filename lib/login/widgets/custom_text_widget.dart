import 'package:flutter/material.dart';

class CustomTextWidget extends StatelessWidget {
  final TextEditingController emailcontroller;
  final IconData iconofemail;
  final String labletext;
  final bool showPasswordIcon;
  final bool obscuretext;
  final VoidCallback? onPressed;

  const CustomTextWidget({super.key, required this.emailcontroller, required this.iconofemail, required this.labletext, 
  this.showPasswordIcon = false, this.obscuretext = false, this.onPressed, });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: emailcontroller,
      obscureText: obscuretext,
      decoration: InputDecoration(
        prefixIcon: Icon(iconofemail),

        suffixIcon: showPasswordIcon
        ? IconButton(
          onPressed: onPressed, 
        icon: Icon(
          obscuretext
          ? Icons.visibility_off
          : Icons.visibility,
        )
        )
        : null,

        label: Text(labletext),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        )
        
      ),
    );
  }
}