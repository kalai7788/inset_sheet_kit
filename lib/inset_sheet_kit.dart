import 'package:flutter/material.dart';

/// Present a scrollable form that moves clear of the on-screen keyboard.
Future<T?> showInsetSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool dismissible = true,
  bool useRootNavigator = false,
  double maxWidth = 600,
  EdgeInsetsGeometry padding = const EdgeInsets.all(20),
}) {
  assert(maxWidth > 0);
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    isScrollControlled: true,
    isDismissible: dismissible,
    enableDrag: dismissible,
    useSafeArea: true,
    constraints: BoxConstraints(maxWidth: maxWidth),
    builder: (ctx) => AnimatedPadding(
      duration: MediaQuery.disableAnimationsOf(ctx)
          ? Duration.zero : const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: MediaQuery.removeViewInsets(
        context: ctx,
        removeBottom: true,
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: padding,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: SizedBox(width: double.infinity, child: Builder(builder: builder)),
          ),
        ),
      ),
    ),
  );
}
