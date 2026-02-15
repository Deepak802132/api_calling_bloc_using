import 'package:flutter_bloc/flutter_bloc.dart';
import '../api_services/post_api.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {

  final PostRepository repository;

  PostBloc(this.repository) : super(PostInitial()) {

    on<FetchPostEvent>((event, emit) async {
      emit(PostLoading());

      try {
        final posts = await repository.fetchPosts();
        emit(PostLoaded(posts));
      } catch (e) {
        emit(PostError(e.toString()));
      }
    });

  }
}
