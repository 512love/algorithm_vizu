import 'package:framework/pages/n_queen_algorithm.dart';
import 'package:go_router/go_router.dart';
import 'package:framework/pages/home.dart';
import 'package:flutter_riverpod/legacy.dart';

final routerProvider = StateProvider.autoDispose<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
      path: '/',
      builder: (context, state) => const Home(),
    ),
    GoRoute(
      path: '/queen',
      builder: (context, state) => const NQueenAlgorithm(),
      ), 
  ]);
});