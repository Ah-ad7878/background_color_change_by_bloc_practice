import 'package:background_color_change_by_bloc_practice/BloC/color_events.dart';
import 'package:background_color_change_by_bloc_practice/BloC/color_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ColorBloc extends Bloc<ColorEvents, ColorState> {
  ColorBloc() : super(ColorState(backgroundColor: Colors.white)) {
    on<RedColorEvent>((event, emit) {
      emit(ColorState(backgroundColor: Colors.red));
    });

    on<GreenColorEvent>((event, emit) {
      emit(ColorState(backgroundColor: Colors.green));
    });

    on<BlueColorEvent>((event, emit) {
      emit(ColorState(backgroundColor: Colors.blue));
    });

    on<AmberColorEvent>((event, emit) {
      emit(ColorState(backgroundColor: Colors.amber));
    });

    on<ResetColorEvent>((event, emit) {
      emit(ColorState(backgroundColor: Colors.white));
    });
  }
}
