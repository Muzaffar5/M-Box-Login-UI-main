import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({Key? key}) : super(key: key);
  void elebutton(){
    print('Login');
  }
   void txtbutton(){
    print('sign in');
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 50,),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children:[
                // LOGO & text     
                    Image(
                        height: 100,
                        width: 100,
                        image: AssetImage('images/maintenance_logo.png',)),
                    
                    SizedBox(width: 5,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Maintenance ',
                          style: TextStyle(
                              fontFamily: 'Rubik Medium', fontSize: 25,fontWeight: FontWeight.bold),),
                        Text('Service ',
                            style: TextStyle(
                                fontFamily: 'Rubik Medium',
                                fontSize: 25,
                                color: Colors.deepOrangeAccent, fontWeight: FontWeight.bold)),
                      ],
                    )
                  ],
                ),

              // Login & text
                const SizedBox(height: 50,),
                const Center(
                  child: Text('Login',
                    style: TextStyle(fontSize: 30, fontFamily: 'Rubik Medium'),
                  ),
                ),
                const SizedBox(height: 10,),
                const Center(
                  child: Text(
                    'This is the login page, this is prectice design that i can create ',
                    style: TextStyle(fontSize: 10),
                  ),
                ),
                const SizedBox(height: 50,),

            // Email text Field  
                Padding(padding: EdgeInsetsGeometry.only(left: 30,right: 30),
                  child: TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      fillColor: const Color.fromARGB(255, 245, 237, 234),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                  
                const SizedBox(height: 30,),

            // Password text field
                Padding(padding: EdgeInsetsGeometry.only(left: 30,right: 30),
                  child:   TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: Icon(Icons.visibility_off),
                      fillColor: const Color.fromARGB(255, 245, 237, 234),
                      filled: true,
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),  
                    ),
                  ),
                  ),

                // forget password
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                  Padding(padding: EdgeInsetsGeometry.only(right: 30,top: 10),
                  child: Text('Forget password',),),
                ],),

                const SizedBox(height: 30,),

                  ElevatedButton( style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent,foregroundColor: Colors.white, minimumSize: Size(200, 50) ),
                    onPressed: elebutton, child: const Text('Login', style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold), ),
                  ),
                
                const SizedBox(height:20),
                // do have an account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    
                  const Center(child:
                  Text("Don't have an account?", textAlign: TextAlign.center,),
                  ),
                  TextButton(style: TextButton.styleFrom(), onPressed: txtbutton, child: Text("sign in", style: TextStyle(color: Colors.deepOrangeAccent),)),
                  // Text('sign in',textAlign: TextAlign.center, 
                  //   style: TextStyle(color: Colors.deepOrangeAccent)),
                  ],
                ),
              ],
            ),
          )),
    );
  }
}
