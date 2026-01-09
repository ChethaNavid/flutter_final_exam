import 'package:flutter/material.dart';
import 'package:flutter_final_exam/models/comment.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final TextEditingController feedbackController = TextEditingController();
  final rating = [0, 1, 2, 3, 4, 5];
  int selectedNumber = 0;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();

    // Dispose the controllers
    feedbackController.dispose();
  }

  String? validateFeedback(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your feedback";
    }
    return null;
  }

  void onComment() {
    if (!_formKey.currentState!.validate()) return;

    final feedback = feedbackController.text;

    final newComment = Comment(feedback: feedback, selectedNumber: selectedNumber);

    Navigator.of(context).pop(newComment);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          Center(
            child: Text("How was your dinner?", style: TextStyle(fontSize: 25)),
          ),
          Form(
            key: _formKey,
            child: Expanded(
              child: DropdownButtonFormField<int>(
                initialValue: selectedNumber,
                items: rating.map((rating) {
                  return DropdownMenuItem<int>(
                    value: rating,
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        Text(rating.toString()),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedNumber = value;
                    });
                  }
                },
              ),
            ),
          ),
          TextFormField(
            controller: feedbackController,
            maxLength: 50,
            decoration: const InputDecoration(label: Text('Any feedback?')),
            validator: (value) => validateFeedback(value),
          ),

          Center(
            child: ElevatedButton(onPressed: onComment, child: Text("Comment")),
          ),
        ],
      ),
    );
  }
}
