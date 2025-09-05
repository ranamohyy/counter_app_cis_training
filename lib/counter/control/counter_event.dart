part of 'counter_bloc.dart';

abstract class CounterEvents {}
class AddCounter extends CounterEvents{}
class MinusCounter extends CounterEvents{}
class ResetCounter extends CounterEvents{}
