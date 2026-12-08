import 'package:flutter/material.dart';
import 'package:notes_app/constants.dart';

class customBotton extends StatelessWidget {
  const customBotton({super.key, this.onTap, this.isLoading = false});

  final void Function()? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 55,
        decoration: BoxDecoration(
          color: kprimaryColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.black,
                    strokeWidth: 3,
                  ),
                )
              : Text(
                  'Add',
                  style: TextStyle(color: Colors.black, fontSize: 24),
                ),
        ),
      ),
    );
  }
}
