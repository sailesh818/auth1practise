import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  final VoidCallback onpressed;
  final String textofbutton;
  final bool loading;
  const CustomButtonWidget({super.key, required this.onpressed, required this.textofbutton, required this.loading});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: loading ? null : onpressed,
        child: loading
        ? CircularProgressIndicator(
          color: Colors.blue,
        )
        : Text(textofbutton, style: TextStyle(fontSize: 17),),
      ),
    );
  }
}