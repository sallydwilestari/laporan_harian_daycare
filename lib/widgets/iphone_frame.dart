import 'package:flutter/material.dart';

class IphoneFrame extends StatelessWidget {

  final Widget child;

  const IphoneFrame({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey[300],

      body: Center(

        child: Container(

          width: 290,
          height: 650,

          padding: const EdgeInsets.all(8),

          decoration: BoxDecoration(

            color: Colors.black,

            borderRadius:
                BorderRadius.circular(45),

            boxShadow: const [

              BoxShadow(
                blurRadius: 20,
                color: Colors.black26,
              ),

            ],
          ),

          child: ClipRRect(

            borderRadius:
                BorderRadius.circular(40),

            child: Stack(

              children: [

                Container(
                  color:
                      const Color(
                          0xffdcecff),

                  child: child,
                ),

                Positioned(

                  top: 12,
                  left: 0,
                  right: 0,

                  child: Center(

                    child: Container(

                      width: 95,
                      height: 28,

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.black,

                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}