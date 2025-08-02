import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:points_calculator/points_bloc/points_state.dart';

class PointsCubit extends Cubit<PointsState> {
  PointsCubit() : super(InitialPointsState());

  int teamAScore = 0;
  int teamBScore = 0;

  void incrementTeamA({required int additionalScore}) {
    teamAScore = teamAScore + additionalScore;
    print(
      'teamAScore = $teamAScore teamBScore = $teamBScore',
    );
    emit(IncrementTeamAPointState());
  }

  void incrementTeamB({required int additionalScore}) {
    teamBScore = teamBScore + additionalScore;
    print(
      'teamAScore = $teamAScore teamBScore = $teamBScore',
    );
    emit(IncrementTeamBPointState());
  }

  void reset() {
    teamBScore = 0;
    teamAScore = 0;
    print('teamAScore = $teamAScore teamBScore = $teamBScore');
    emit(ResetState());
  }
}
