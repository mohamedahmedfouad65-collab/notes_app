import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app/cubits/add_note_cubit/add_note_cubit.dart';
import 'package:notes_app/models/notes_model.dart';
import 'custom_button.dart';
import 'package:notes_app/views/widgets/custom_text_filed.dart';

class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddNoteCubit(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(child: addNoteForm()),
      ),
    );
  }
}

class addNoteForm extends StatefulWidget {
  const addNoteForm({super.key});

  @override
  State<addNoteForm> createState() => _addNoteFormState();
}

GlobalKey<FormState> globalKey = GlobalKey();

AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
String? title, subtitle;

class _addNoteFormState extends State<addNoteForm> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddNoteCubit, AddNoteCubitState>(
      listener: (context, state) {
        if (state is AddNoteCubitSuccess) {
          Navigator.pop(context);
        } else if (state is AddNoteCubitFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        return AbsorbPointer(
          absorbing: state is AddNoteCubitLoading ? true : false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),

            child: SingleChildScrollView(child: addNoteForm()),
          ),
        );
      },
    );
  }
}
