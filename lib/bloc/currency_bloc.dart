import 'package:bloc/bloc.dart';
import 'package:currencycbr/services/currency_network.dart';
import 'package:equatable/equatable.dart';

part 'currency_event.dart';
part 'currency_state.dart';

class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  double _rubRate = 100;

  CurrencyBloc() : super(CurrencyInitial()) {
    on<LoadCurrencyEvent>((event, emit) async {
      try {
        emit(CurrencyLoading());
        final rate = await CurrencyNetwork.getCurrencyCbr();
        if (rate != null && rate > 0) {
          _rubRate = rate;
          emit(CurrencyLoaded(_rubRate));
        } else {
          emit(CurrencyError('Failed to fetch rate'));
        }
      } catch (e) {
        emit(CurrencyError(e.toString()));
      }
    });
  }
}
