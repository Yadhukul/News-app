import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:newsapp/data/models/newsmodel.dart';
import 'package:newsapp/domain/repositories/newsrepositories.dart';

part 'newsapi_state.dart';

class NewsapiCubit extends Cubit<NewsapiState> {
  final Newsrepositories repository;
  NewsapiCubit(this.repository) : super(NewsapiInitial());
  Future<void> loadTopHeadlines({String country = 'us'}) async {
    emit(newsloading());
    try {
      final news = await repository.getTopHeadlines(country: country);
      emit(newsloaded(news: news));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}
