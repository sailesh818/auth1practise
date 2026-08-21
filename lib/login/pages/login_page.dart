import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_1/home/page/home_page.dart';
import 'package:flutter_app_1/login/pages/create_account_page.dart';
import 'package:flutter_app_1/login/pages/forgot_password_page.dart';
import 'package:flutter_app_1/login/widgets/custom_button_widget.dart';
import 'package:flutter_app_1/login/widgets/custom_text_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  bool loading = false;
  bool hidePassword = true;

  Future<void> onpressedofbuttonlogin() async{
    setState(() {
      loading = true;
    });
    
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailcontroller.text.trim(), 
        password: passwordcontroller.text.trim(),
      );
      if(!mounted) return;

      setState(() {
        loading = false;
      });
      Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context)=> HomePage())
      );
    } on FirebaseAuthException catch(e){
      if (!mounted) return;
      setState(() {
        loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message ?? "Login Failed"),
      ));
    }
  }

  @override
  void dispose() {
    emailcontroller.dispose();
    passwordcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
      ),
      body: SingleChildScrollView(
        child: Column(
          
          children: [
            
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: emailcontroller,
                decoration: InputDecoration(
                  label: Text("Email"),
                  prefixIcon: Icon(Icons.mail),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15)
                  ),
                ),
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextWidget(
                emailcontroller: passwordcontroller, 
                iconofemail: Icons.abc, 
                labletext: 'Password ABC',
                showPasswordIcon: true, 
                obscuretext: hidePassword,
                onPressed: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
              ),
            ),
            SizedBox(height: 10,),
            Padding(
              
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> ForgotPasswordPage()));
                  },
                  child: Text("Forgot Password ?"))),
            ),


            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomButtonWidget(
                onpressed: onpressedofbuttonlogin, 
                textofbutton: 'Login', loading: loading,
              ),
            ),

            SizedBox(height: 10,),
            Padding(
              
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Are you new?  "),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> CreateAccountPage()));
                      },
                      child: Text("Create Account", style: TextStyle(color: Colors.purple),)),
                  ],
                )),
            ),
          ],
        ),
      ),
    );
  }
}