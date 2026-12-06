import 'package:auto_route/auto_route.dart';
import 'package:nimbus/presentation/pages/home/home_page.dart';
import 'package:nimbus/presentation/pages/ozi/ozi_detail_page.dart';
import 'package:nimbus/presentation/pages/phool_gobhi/phool_gobhi_page.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends _$AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: HomeRoute.page, initial: true),
        // Its own URL so the case study can be sent to an investor directly.
        AutoRoute(page: PhoolGobhiRoute.page, path: '/phool-gobhi'),
        // GitHub Pages redirects /phool-gobhi to /phool-gobhi/ because the
        // route is served as a directory, so the app can be handed either form.
        RedirectRoute(path: '/phool-gobhi/', redirectTo: '/phool-gobhi'),
        // Ozi case study, linkable from a CV. Same trailing-slash handling.
        AutoRoute(page: OziDetailRoute.page, path: '/ozi'),
        RedirectRoute(path: '/ozi/', redirectTo: '/ozi'),
        // Never dead-end on an unknown path.
        RedirectRoute(path: '*', redirectTo: '/'),
      ];
}
