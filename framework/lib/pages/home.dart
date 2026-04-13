import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:framework/path.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            const Text("Select an algorithm to visualize"),
            SizedBox(height: 15),
            TextButton(
              onPressed: () {
                router.go('/queen');
              },
              child: const Text("N queen algorithm"),
            ),
            SizedBox(height: 10,),
            TextButton(
              onPressed: () {
                
              },
              child: const Text("DFS algorithm"),
            )
          ],
        ),
      ),
    );
  }
}
