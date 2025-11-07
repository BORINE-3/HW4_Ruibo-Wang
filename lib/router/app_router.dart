import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../blocs/auth/auth_bloc.dart';
import '../screens/login_screen.dart';
import '../screens/by_author_screen.dart';
import '../screens/by_title_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/book_detail_screen.dart';
import '../widgets/shell_scaffold.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

class AppRouter {
  static GoRouter createRouter(AuthBloc authBloc) {
    return GoRouter(
      initialLocation: '/login',
      refreshListenable: GoRouterRefreshStream(authBloc.stream),
      redirect: (BuildContext context, GoRouterState state) {
        final authState = authBloc.state;
        final isLoggedIn = authState is AuthLoggedIn;
        final isGoingToLogin = state.matchedLocation == '/login';

        if (isLoggedIn && isGoingToLogin) {
          return '/byAuthor';
        }

        if (!isLoggedIn && !isGoingToLogin) {
          return '/login';
        }

        return null;
      },
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return ShellScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/byAuthor',
            name: 'byAuthor',
            pageBuilder: (context, state) {
              return NoTransitionPage(
                child: const ByAuthorScreen(),
              );
            },
            routes: [
              GoRoute(
                path: 'detail/:id',
                name: 'byAuthorDetail',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return BookDetailScreen(bookId: id);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/byTitle',
            name: 'byTitle',
            pageBuilder: (context, state) {
              return NoTransitionPage(
                child: const ByTitleScreen(),
              );
            },
            routes: [
              GoRoute(
                path: 'detail/:id',
                name: 'byTitleDetail',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return BookDetailScreen(bookId: id);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            pageBuilder: (context, state) {
              return NoTransitionPage(
                child: const ProfileScreen(),
              );
            },
          ),
        ],
      ),
    ],
  );
  }
}