import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    return  _HomePageState();
  }
}




class _HomePageState extends State<HomePage> {

  void  StudentDetails(){
    showDialog(context: context, builder: (context) => AlertDialog (
      title: Row(
        children: [
          Icon(Icons.school,size: 20.w),
          SizedBox(width: 15),
          Text("Student Details",style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20.w,
          )),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.person,color: Colors.blue, size: 30),
              SizedBox(width: 8),

              RichText(
                  text: TextSpan(
                      children: [
                        TextSpan(text: "Name: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                        TextSpan(text: "Mike Rack",style: TextStyle(color: Colors.black)),
                      ]
                  )),
            ],
          ),
          SizedBox(height: 15),

          Row(
            children: [
              Icon(Icons.badge, color: Colors.blue, size: 30),
              SizedBox(width: 8),

              Expanded(
                child: RichText(
                    text: TextSpan(
                        children: [
                          TextSpan(text: "Dept: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                          TextSpan(text: "Computer Science and Technology",style: TextStyle(color: Colors.black)),
                        ]
                    )),
              )
            ],
          ),
          SizedBox(height: 15),

          Row(
            children: [
              Icon(Icons.apartment, color: Colors.blue, size: 30),
              SizedBox(width: 8),

              RichText(
                text: TextSpan(
                    children: [
                      TextSpan(text: "ID: ", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                      TextSpan(text: "STU2025-0022", style: TextStyle(color: Colors.black)),
                    ]
                ),
              ),
            ],
          ),

        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
              side: BorderSide(
                color: Colors.green,
                width: 1,
              )
          ),
          child: Text("Close",style: TextStyle(
            color: Colors.green,
          )),
        )
      ],
    ));
  }


  void markPresent() {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Row(
          children: [
            Text("Mike Rack Marked As Present"),
            SizedBox(width: 8),
            Icon(Icons.check_circle, color: Colors.green),
          ],
        ))
    );
  }


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {

          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.indigo,
              title: const Text( "Student Profile",
                style: TextStyle(color: Colors.white),
              ),
              centerTitle: true,
            ),

            body:SingleChildScrollView(
             child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Center(
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        width: 400.w,
                        padding: const EdgeInsets.all(30),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                CircleAvatar(
                                  radius: 30.w,
                                  backgroundImage: NetworkImage(
                                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSd7KlflmvEhumIMwSydy1XIF_bUN73mC95Q0xyzD9wpQ&s"
                                  ),
                                  backgroundColor: Colors.indigo.shade100,
                                  //child: const Icon( Icons.person, size: 45, color: Colors.indigo),
                                ),

                                Positioned(
                                  top: -6,  // top: -6 → CircleAvatar-এর উপরের দিকে 6 pixel বাইরে যাবে।
                                  right: -5,  // right: -5 → ডান দিকে 5 pixel বাইরে যাবে।
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text("New", style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),

                            // Name
                            const Text("John Deo", style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                            ),
                            const SizedBox(height: 8),


                            const Text("Flutter Developer", style: TextStyle(
                              color: Colors.grey,
                              fontSize: 20,
                            ),
                            ),
                            const SizedBox(height: 5),


                            const Text("Computer Science & Engineering",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 25),

                            const Text("Passionate about creating user-friendly engaing digital experiences",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),


                            // View Details Button
                            Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 120.w,
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        StudentDetails();
                                      },
                                      style: ElevatedButton.styleFrom(

                                        padding: EdgeInsets.symmetric(
                                          vertical: 10.h,
                                          horizontal: 10.w,
                                        ),

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10.r),
                                        ),

                                        backgroundColor: Color(0xFF4050B5),
                                        foregroundColor: Colors.white,
                                      ),
                                      icon: const Icon(Icons.info_outline),
                                      label: const Text("Follow",style: TextStyle(
                                          fontSize: 18)
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),

                                  SizedBox(
                                    width: 120.w,
                                    child: OutlinedButton.icon(
                                      onPressed: () {
                                        markPresent();
                                      },
                                      style: ElevatedButton.styleFrom(
                                          foregroundColor: Colors.green,

                                          side: BorderSide(
                                            color: Colors.green,
                                            width: 2,
                                          ),

                                          padding: EdgeInsets.symmetric(
                                            vertical: 10,
                                            horizontal: 10,
                                          ),

                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          )
                                      ),

                                      icon: const Icon(Icons.check_circle_outline),
                                      label: const Text("Message"),
                                    ),
                                  ),
                                ],
                              ),


                          ],
                        ),
                      ),
                    ),
                  ),
                ),


                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                   child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 180,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://img.magnific.com/free-photo/beautiful_1203-2633.jpg?semt=ais_hybrid&w=740&q=80",
                                ),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),

                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Travel",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "Exploring new places around the world",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Text("View More"),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 15),

                        Expanded(
                          child: Container(
                            height: 180,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkqyWlUMXF2we35MYryCElkDH0TQj8Sh6N89uw7xmZqA&s",
                                ),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Photography", style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text("Capturing moments through the lens",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Text("View More"),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                ),


               ],
              ),
            )
          );
        }
    );
  }
}