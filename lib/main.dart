import 'package:background_color_change_by_bloc_practice/BloC/color_bloc.dart';
import 'package:background_color_change_by_bloc_practice/Color_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(BlocProvider(create: (context) => ColorBloc(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Change by Bloc',
      debugShowCheckedModeBanner: false,
      home: ColorUi(),
    );
  }
}
