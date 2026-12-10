import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:notes_app/constants.dart';
import 'package:notes_app/models/notes_model.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(NotesInitial()) {
    fetchAllNotes();
  }

  List<NoteModel> notes = [];

  Future<void> fetchAllNotes() async {
    final notesbox = Hive.box<NoteModel>(kNotesBox);

    notes = notesbox.values.toList();
    emit(NotesLoaded(notes));
  }
}
