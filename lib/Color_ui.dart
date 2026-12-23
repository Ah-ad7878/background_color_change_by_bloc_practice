import 'package:background_color_change_by_bloc_practice/BloC/color_bloc.dart';
import 'package:background_color_change_by_bloc_practice/BloC/color_events.dart';
import 'package:background_color_change_by_bloc_practice/BloC/color_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ColorUi extends StatelessWidget {
  const ColorUi({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.read<ColorBloc>();

    return BlocBuilder<ColorBloc, ColorState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: state.backgroundColor,

          body: Align(
            alignment: Alignment.bottomLeft,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {
                    color.add(RedColorEvent());
                  },
                  child: Text('Red'),
                ),

                SizedBox(height: 15),

                ElevatedButton(
                  onPressed: () {
                    color.add(GreenColorEvent());
                  },
                  child: Text('green'),
                ),

                SizedBox(height: 15),

                ElevatedButton(
                  onPressed: () {
                    color.add(AmberColorEvent());
                  },
                  child: Text('amber'),
                ),

                SizedBox(height: 15),

                ElevatedButton(
                  onPressed: () {
                    color.add(BlueColorEvent());
                  },
                  child: Text('blue'),
                ),

                SizedBox(height: 15),

                ElevatedButton(
                  onPressed: () {
                    color.add(ResetColorEvent());
                  },
                  child: Text('Reset Color'),
                ),

                SizedBox(height: 15),
              ],
            ),
          ),
        );
      },
    );
  }
}
