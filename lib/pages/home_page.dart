import 'package:currencycbr/bloc/currency_bloc.dart';
import 'package:currencycbr/widgets/page_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CurrencyBloc, CurrencyState>(
      builder: (context, state) {
        if (state is CurrencyLoading) {
          return Scaffold(body: Center(child: PageLoadingWidget()));
        }

        if (state is CurrencyLoaded) {
          return Scaffold(
            body: Center(child: Text('1 USD = ${state.rate} RUB')),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () {
                context.read<CurrencyBloc>().add(LoadCurrencyEvent());
              },
              label: Text('Refresh'),
            ),
          );
        }

        if (state is CurrencyError) {
          return Scaffold(
            body: Center(
              child: SelectionArea(child: Text('Error: ${state.message}')),
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () {
                context.read<CurrencyBloc>().add(LoadCurrencyEvent());
              },
              label: Text('Refresh'),
            ),
          );
        }

        return Scaffold(body: Center(child: Text('Unknown error occurred')));
      },
    );
  }
}
