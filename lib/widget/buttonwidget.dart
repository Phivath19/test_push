
// import 'package:flutter/material.dart';
// enum Button{
//   primary,
//   secondary,
//   disabled,
// }
// enum IconPosition{
//   left,
//   right,
// }

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         body:  AppBar(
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
        
//       ),
//     );
//   }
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

// // Example usage
// class CustomButtonExample extends StatelessWidget {
//   const CustomButtonExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text('Custom buttons'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CustomButton(
//               label: 'Submit',
//               icon: Icons.check,
//               type: ButtonType.primary,
//               iconPosition: IconPosition.left,
//               onPressed: () {
//                 developer.log('Submit pressed', name: 'CustomButton');
//               },
//             ),
//             const SizedBox(height: 16),
//             CustomButton(
//               label: 'Time',
//               icon: Icons.access_time,
//               type: ButtonType.secondary,
//               iconPosition: IconPosition.right,
//               onPressed: () {
//                 developer.log('Time pressed', name: 'CustomButton');
//               },
//             ),
//             const SizedBox(height: 16),
//             CustomButton(
//               label: 'Account',
//               icon: Icons.calculate_outlined,
//               type: ButtonType.disabled,
//               iconPosition: IconPosition.right,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// void main() {
//   runApp(const MaterialApp(
//     home: CustomButtonExample(),
//     debugShowCheckedModeBanner: false,
//   ));
// }



import 'package:flutter/material.dart';
import 'dart:developer' as developer;

// Enum for button types
enum ButtonType { primary, secondary, disabled }

// Enum for icon position
enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType type;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.type = ButtonType.primary,
    this.onPressed,
  });

  Color _getButtonColor() {
    switch (type) {
      case ButtonType.primary:
        return Colors.blue;
      case ButtonType.secondary:
        return Colors.green;
      case ButtonType.disabled:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = _getButtonColor();
    final isDisabled = type == ButtonType.disabled;

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isDisabled
            ? null
            : () {
                developer.log('$label pressed', name: 'CustomButton');
                onPressed?.call();
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          disabledBackgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPosition == IconPosition.left) ...[
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (iconPosition == IconPosition.right) ...[
              const SizedBox(width: 8),
              Icon(icon, color: Colors.white, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}

// Example usage
class CustomButtonExample extends StatelessWidget {
  const CustomButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Custom buttons'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              label: 'Submit',
              icon: Icons.check,
              type: ButtonType.primary,
              iconPosition: IconPosition.left,
            ),
            const SizedBox(height: 16),
            CustomButton(
              label: 'Time',
              icon: Icons.access_time,
              type: ButtonType.secondary,
              iconPosition: IconPosition.right,
            ),
            const SizedBox(height: 16),
            CustomButton(
              label: 'Account',
              icon: Icons.calculate_outlined,
              type: ButtonType.disabled,
              iconPosition: IconPosition.right,
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: CustomButtonExample(),
    debugShowCheckedModeBanner: false,
  ));
}



// import 'package:flutter/material.dart';

// // Enum for button types
// enum ButtonType { primary, secondary, disabled }

// // Enum for icon position
// enum IconPosition { left, right }

// class CustomButton extends StatelessWidget {
//   final String label;
//   final IconData? icon;
//   final IconPosition iconPosition;
//   final ButtonType type;

//   const CustomButton({
//     super.key,
//     required this.label,
//     this.icon,
//     this.iconPosition = IconPosition.left,
//     this.type = ButtonType.primary,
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
//         onPressed: null, // Always disabled since we don't need onPressed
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
//             // Show icon on left if position is left and icon exists
//             if (icon != null && iconPosition == IconPosition.left) ...[
//               Icon(
//                 icon, 
//                 color: isDisabled ? Colors.white70 : Colors.white, 
//                 size: 20
//               ),
//               const SizedBox(width: 8),
//             ],
            
//             // Label text
//             Text(
//               label,
//               style: TextStyle(
//                 color: isDisabled ? Colors.white70 : Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
            
//             // Show icon on right if position is right and icon exists
//             if (icon != null && iconPosition == IconPosition.right) ...[
//               const SizedBox(width: 8),
//               Icon(
//                 icon, 
//                 color: isDisabled ? Colors.white70 : Colors.white, 
//                 size: 20
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Example usage
// class CustomButtonExample extends StatelessWidget {
//   const CustomButtonExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text('Custom buttons'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CustomButton(
//               label: 'Submit',
//               icon: Icons.check,
//               type: ButtonType.primary,
//               iconPosition: IconPosition.left,
//             ),
//             const SizedBox(height: 16),
//             CustomButton(
//               label: 'Time',
//               icon: Icons.access_time,
//               type: ButtonType.secondary,
//               iconPosition: IconPosition.right,
//             ),
//             const SizedBox(height: 16),
//             CustomButton(
//               label: 'Account',
//               icon: Icons.calculate_outlined,
//               type: ButtonType.disabled,
//               iconPosition: IconPosition.right,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// void main() {
//   runApp(const MaterialApp(
//     home: CustomButtonExample(),
//     debugShowCheckedModeBanner: false,
//   ));
// }