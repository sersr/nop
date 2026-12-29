class Param {
  const Param({this.name = '', this.fromJson}) : isQuery = false;
  const Param.query({this.name = '', this.fromJson}) : isQuery = true;
  final String name;
  final Function? fromJson;
  final bool isQuery;
}

class RouterMain with RouterBase {
  const RouterMain({
    this.name = '',
    this.className = '',
    this.restorationId,
    this.navClassName = '',
    this.classToNameReg = '',
    required this.page,
    this.pages = const [],
    this.pageBuilder,
    this.genKey = false,
    this.private = true,
    this.redirectFn,
    this.errorBuilder,
    this.requiredGroupId = false,
  });

  final String className;
  final String navClassName;
  final bool genKey;
  final bool private;
  @override
  final String classToNameReg;

  final String? restorationId;

  @override
  final Function? redirectFn;

  @override
  final String name;
  @override
  final dynamic page;
  @override
  final List<RouterPage> pages;
  @override
  final PageBuildFn? pageBuilder;

  ///```dart
  /// RouteQueueEntry Function(String location, Map params, Map extra, Object? groupId);
  /// ```
  final Function? errorBuilder;
  @override
  final bool requiredGroupId;
}

class RouterPage with RouterBase {
  const RouterPage({
    this.name = '',
    this.classToNameReg,
    required this.page,
    this.pages = const [],
    this.pageBuilder,
    this.redirectFn,
    this.requiredGroupId = false,
    this.deferTransition = false,
    this.transitionTimeout,
  });

  @override
  final String? classToNameReg;

  @override
  final String name;
  @override
  final dynamic page;
  @override
  final List<RouterPage> pages;
  @override
  final PageBuildFn? pageBuilder;

  @override
  final Function? redirectFn;

  @override
  final bool requiredGroupId;

  /// See `NPage.deferTransition` in flutter_nop: waits for the page's first
  /// frame and tasks registered with `RouteQueueEntry.holdTransition` before
  /// starting the push transition.
  final bool deferTransition;

  /// See `NPage.transitionTimeout` in flutter_nop. When omitted, the generated
  /// page keeps `NPage`'s default timeout.
  final Duration? transitionTimeout;
}

/// {@template nop_annotations.annotation.PageBuildFn}
/// ```dart
///  Page Function(RouteQueueEntry entry, Widget child);
/// ```
/// {@endtemplate}
typedef PageBuildFn = Function;

mixin RouterBase {
  String get name;
  String? get classToNameReg;

  dynamic get page;
  List<RouterPage> get pages;

  /// {@macro nop_annotations.annotation.PageBuildFn}
  PageBuildFn? get pageBuilder;

  ///```dart
  /// RouteQueueEntry Function(RouteQueueEntry entry);
  /// ```
  Function? get redirectFn;

  bool get requiredGroupId;
}

/// 类型: Widget Function(BuildContext context,Widget child)
class RouteBuilderItem {
  const RouteBuilderItem({this.pages = const []});
  // element: class or function
  final List<dynamic> pages;
}
