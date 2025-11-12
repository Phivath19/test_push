// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//         home: Scaffold(
//           appBar: AppBar(
//             title: Text('My app'),
//             centerTitle: true,
//             backgroundColor:Colors.purple[600]!,
//           ),
//           body: Center(
//             child:Text(
//               'Hello kaihavathz',
//               style: TextStyle(
//                 fontSize: 50,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.orange,
//                 fontStyle:FontStyle.normal,
//                 fontFamily: 'normal',
//               ),
//             ),
//           ),
//           floatingActionButton: FloatingActionButton( 
//             onPressed: () {},
//             backgroundColor: Colors.blue,
//             child: Text('Click'),
//           ),
          
//         ), 
//   );
//   }

// }

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          backgroundColor: const Color.fromARGB(255, 77, 76, 76),
          appBar: AppBar(
            title: Text(
              'My Hobbies',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.normal,
                color: Colors.grey,
              ),
            ),
            backgroundColor:const Color.fromARGB(255, 235, 214, 241),
          ),
          body: Padding(
            padding:
              EdgeInsets.all(40),
              child: Column(
                  crossAxisAlignment:  CrossAxisAlignment.stretch,
                  children: [
                    HobbyCard(
                      title:'Travelling',
                      icon: Icons.travel_explore,
                      backgroundColor:Colors.green,
                    ),
                    const SizedBox(height: 20),
                    HobbyCard(
                      title:'Skating',
                      icon: Icons.skateboarding,
                      backgroundColor:Colors.blue,
                    ),
                  ],
              ),
            ),
        ), 
      );
  }  
}

class HobbyCard extends StatelessWidget {

  final String title;
  final IconData icon;
  final Color backgroundColor;

  const HobbyCard({
    super.key,
    required this.title,
    required this.icon,
    required this.backgroundColor,

  });

 @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),
          const SizedBox(width: 15),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w500,
            ),
       ),
        ],
      ),
    );
  }
 }

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         // Page background (light gray)
//         backgroundColor: const Color.fromARGB(255, 101, 100, 100),

//         appBar: AppBar(
//           title: const Text(
//             'My Hobbies',
//             style: TextStyle(
//               fontSize: 30, 
//               fontWeight: FontWeight.normal, 
//               color: Colors.grey
//             ),
//           ),
//           backgroundColor: const Color.fromARGB(255, 235, 214, 241),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(40),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: const [
//               HobbyCard(
//                 title: 'Travelling',
//                 icon: Icons.travel_explore,
//                 backgroundColor: Colors.green,
//               ),
//               SizedBox(height: 20),
//               SkatingCard(), // subclass of HobbyCard with defaults
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// A reusable card for hobbies.
// /// - title: required String
// /// - icon: required IconData
// /// - backgroundColor: optional Color, defaults to Colors.blue
// class HobbyCard extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final Color? backgroundColor;

//   const HobbyCard({
//     super.key,
//     required this.title,
//     required this.icon,
//     this.backgroundColor ,
//   });

//   @override
//   Widget build(BuildContext context) {
    
//     // If you want colors from the app theme instead of hard-coded color,
//     // replace backgroundColor with Theme.of(context).colorScheme.primary
//     return Container(
//       decoration: BoxDecoration(
//         color: backgroundColor,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 30),
//           const SizedBox(width: 20),
//           Text(
//             title,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 24,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// A convenience subclass for the "Skating" card.
// /// You can instantiate it with `const SkatingCard()` or override the color:
// /// `SkatingCard(backgroundColor: Colors.purple)`.
// class SkatingCard extends HobbyCard {
//   const SkatingCard({
//     super.key,
//     //super.backgroundColor,
//     })
//       : super(
//           title: 'Skating',
//           icon: Icons.skateboarding,
//           backgroundColor: Colors.brown,
//         );
// }




// import 'package:flutter/material.dart';
// import 'dart:developer' as developer;

// // Enum for button types
// enum ButtonType { primary, secondary, disabled }

// // Enum for icon position
// enum IconPosition { left, right }

// class CustomButton extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final IconPosition iconPosition;
//   final ButtonType type;
//   final VoidCallback? onPressed;

//   const CustomButton({
//     super.key,
//     required this.label,
//     required this.icon,
//     this.iconPosition = IconPosition.left,
//     this.type = ButtonType.primary,
//     this.onPressed,
//   });

//   Color _getButtonColor() {
//     switch (type) {
//       case ButtonType.primary:
//         return Colors.blue;
//       case ButtonType.secondary:
//         return Colors.green;
//       case ButtonType.disabled:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final buttonColor = _getButtonColor();
//     final isDisabled = type == ButtonType.disabled;

//     return SizedBox(
//       width: double.infinity,
//       height: 50,
//       child: ElevatedButton(
//         onPressed: isDisabled ? null : onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: buttonColor,
//           disabledBackgroundColor: buttonColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(25),
//           ),
//           elevation: 0,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             if (iconPosition == IconPosition.left) ...[
//               Icon(icon, color: Colors.white, size: 20),
//               const SizedBox(width: 8),
//             ],
//             Text(
//               label,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             if (iconPosition == IconPosition.right) ...[
//               const SizedBox(width: 8),
//               Icon(icon, color: Colors.white, size: 20),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Example usage matching the photo interface
// class CustomButtonExample extends StatelessWidget {
//   const CustomButtonExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.grey[100],
//         appBar: AppBar(
//           title: const Text(
//             'Custom buttons',
//             style: TextStyle(
//               color: Colors.black87,
//               fontSize: 20,
//             ),
//           ),
//           backgroundColor: Colors.white,
//           elevation: 0,
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(40.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               CustomButton(
//                 label: 'Submit',
//                 icon: Icons.check,
//                 type: ButtonType.primary,
//                 iconPosition: IconPosition.left,
//                 onPressed: () {
//                   developer.log('Submit pressed', name: 'CustomButton');
//                 },
//               ),
//               const SizedBox(height: 16),
//               CustomButton(
//                 label: 'Time',
//                 icon: Icons.access_time,
//                 type: ButtonType.secondary,
//                 iconPosition: IconPosition.right,
//                 onPressed: () {
//                   developer.log('Time pressed', name: 'CustomButton');
//                 },
//               ),
//               const SizedBox(height: 16),
//               CustomButton(
//                 label: 'Account',
//                 icon: Icons.calculate_outlined,
//                 type: ButtonType.disabled,
//                 iconPosition: IconPosition.right,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// void main() {
//   runApp(const CustomButtonExample());
// }