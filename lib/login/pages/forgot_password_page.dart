import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_1/login/widgets/custom_button_widget.dart';
import 'package:flutter_app_1/login/widgets/custom_text_widget.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final forgotpasswordcontroller = TextEditingController();
  bool loading = false;

  Future forgotpasswordonpressed() async {
    setState(() {
      loading = true;
    });

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: forgotpasswordcontroller.text.trim(),
      );
      if(!mounted) return;
      setState(() {
        loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password reset email sent successfully")));
      Navigator.pop(context);
    } on FirebaseAuthException catch(e) {
      if (!mounted) return;
      setState(() {
        loading = false;
      });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? "Something went wrong")));
    }
  }

  @override
  void dispose() {
    forgotpasswordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forgot Password Page"),),
      body: Column(
        children: [
          CustomTextWidget(
            emailcontroller: forgotpasswordcontroller, 
            iconofemail: Icons.mail_lock, 
            labletext: "Enter your email"
          ),

          SizedBox(height: 20,),

          CustomButtonWidget(
            onpressed: forgotpasswordonpressed, 
            textofbutton: "Send email", 
            loading: loading
          )
        ],
      ),
    );
  }
}