import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_1/home/page/home_page.dart';
import 'package:flutter_app_1/login/widgets/custom_button_widget.dart';
import 'package:flutter_app_1/login/widgets/custom_text_widget.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();
  bool hidePassword = true;
  bool loading = false;
  bool hideconfirmpassword = true;


  Future<void> onpressedofcreateaccount() async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String confirmpassword = confirmpasswordController.text.trim();

    if(email.isEmpty || password.isEmpty || confirmpassword.isEmpty){
      showMessage("Please fill all fields");
      return;
    }
    if(password != confirmpassword){
      showMessage("Passwords do not match");
      return;
    }
    if(password.length < 6 ) {
      showMessage("Passwords not Strong");
      return;
    }

    try {
      setState(() {
        loading=true;
      });
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      showMessage("Account Created Successfully");
      Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => HomePage())
      );

    }on FirebaseAuthException catch(e) {
      String error = "Something went wrong";

      if(e.code == "email-already-in-use") {
        error = "Email already in use";
      }
      else if(e.code == "Invalid-email") {
        error = "Invalid email";
      }
      else if(e.code == "weak-password") {
        error == "Passwords too weak";
      }
      showMessage(error);
    }

    finally{
      setState(() {
        loading = false;
      });
    }
  }

  void showMessage(String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
    ),
  );
}

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Account"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomTextWidget(
              emailcontroller: emailController, 
              iconofemail: Icons.email, 
              labletext: "Enter your email"
            ),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomTextWidget(
              emailcontroller: passwordController, 
              iconofemail: Icons.lock, 
              labletext: "Enter your password",
              obscuretext: hidePassword,
              showPasswordIcon: true,
              onPressed: () {
                setState(() {
                  hidePassword = !hidePassword;
                });
              },
            ),
          ),

          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomTextWidget(
              emailcontroller: confirmpasswordController, 
              iconofemail: Icons.lock, 
              labletext: "Confirm your password",
              obscuretext: hideconfirmpassword,
              showPasswordIcon: true,
              onPressed: () {
                setState(() {
                  hideconfirmpassword = !hideconfirmpassword;
                });
              },
            ),
          ),
          SizedBox(height: 20,),
          CustomButtonWidget(
            onpressed: onpressedofcreateaccount, 
            textofbutton: "Create Account", 
            loading: loading
          )
          
        ],
      ),
    );
  }
}