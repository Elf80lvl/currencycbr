part of 'currency_bloc.dart';

sealed class CurrencyEvent extends Equatable {
  const CurrencyEvent();

  @override
  List<Object> get props => [];
}

class LoadCurrencyEvent extends CurrencyEvent {
  const LoadCurrencyEvent();

  @override
  List<Object> get props => [];
}

class GetCachedCurrencyEvent extends CurrencyEvent {
  const GetCachedCurrencyEvent();

  @override
  List<Object> get props => [];
}
