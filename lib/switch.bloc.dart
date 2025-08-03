import 'package:bloc/bloc.dart';
import 'package:flutter_slider_bloc/switch.events.dart';
import 'package:flutter_slider_bloc/switch.states.dart';

class SwitchBloc extends Bloc<SwitchEvents , SwitchStates> {

  SwitchBloc():super(const SwitchStates()){
    on<EnableOrDisableNotification>(_enableOrDisableNotification);
    on<SliderEvent>(_slider);
  }

  void _enableOrDisableNotification(EnableOrDisableNotification events , Emitter<SwitchStates> emit){
    emit(state.copyWith(isSwitch: !state.isSwitch));
  }


  void _slider(SliderEvent events , Emitter<SwitchStates> emit){
    emit(state.copyWith(slider: events.slider.toDouble()));
  }

}


