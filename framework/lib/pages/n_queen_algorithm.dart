import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:framework/api.dart';

class NQueenAlgorithm extends ConsumerWidget{
  const NQueenAlgorithm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController controller = TextEditingController();
    final nqueenSolutions = ref.watch(nQueenProvider(int.parse(controller.text)));
    var solutions = nqueenSolutions.when(
      data: (data) => data,
      loading: () => [],
      error: (e, st) => [],
    );
    return Scaffold(
      body:Center(
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter the number of queens",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15,),
            TextButton(
              onPressed: () {
                  ref.refresh(nQueenProvider(int.parse(controller.text)));
              },
              child: const Text("Get solutions"),
            ),

            Text("Solutions will be displayed here: $solutions"),
          ],
        ),
      )
    );
  }
}