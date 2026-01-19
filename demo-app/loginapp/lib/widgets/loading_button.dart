import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget {
  final Key? buttonKey;
  final bool isLoading;
  final VoidCallback? onPressed;
  final String text;
  final double height;

  const LoadingButton({
    super.key,
    this.buttonKey,
    required this.isLoading,
    required this.onPressed,
    required this.text,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ElevatedButton(
        key: buttonKey,
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Colors.white,
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
