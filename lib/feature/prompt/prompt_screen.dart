import 'package:bloc/bloc.dart';
import 'package:fitboss/feature/prompt/bloc/prompt_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PromptScreen extends StatefulWidget {
  const PromptScreen({Key? key}) : super(key: key);

  @override
  State<PromptScreen> createState() => _PromptScreenState();
}

class _PromptScreenState extends State<PromptScreen> {
  late PromptBloc promptBloc = PromptBloc();
  late final TextEditingController controller;
  @override
  void initState() {
    promptBloc.add(PromptInitialEvent());
    controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    promptBloc.close();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Generate Image🚀"),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.save_as_rounded),
              tooltip: "save to gallery",
            )
          ],
        ),
        body: BlocConsumer<PromptBloc, PromptState>(
          bloc: promptBloc,
          builder: (context, state) {
            switch (state.runtimeType) {
              case PromptGeneratingImageLoadState:
                return const Center(
                  child: CircularProgressIndicator(),
                );
              case PromptGeneratingImageErorrState:
                return const Center(
                  child: Text("something went wrong"),
                );
              case PromptGeneratingImageSuccessState:
                final successState = state as PromptGeneratingImageSuccessState;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: MemoryImage(successState.uint8list))),
                      ),
                    ),
                    Container(
                      height: 220,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Enter your prompt",
                              style: TextStyle(fontSize: 19)),
                          const SizedBox(
                            height: 20,
                          ),
                          TextField(
                            controller: controller,
                            cursorColor: Colors.deepPurple,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: Colors.deepPurple))),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          SizedBox(
                            height: 42,
                            width: double.maxFinite,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (controller.text.isNotEmpty) {
                                  promptBloc
                                      .add(PromptEnteredEvent(controller.text));
                                }
                              },
                              label: const Text("Generate"),
                              icon: const Icon(Icons.generating_tokens),
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Colors.deepPurple)),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                );
              default:
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        width: double.maxFinite,
                        decoration: const BoxDecoration(
                            image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage('assets/file.jpg'))),
                      ),
                    ),
                    Container(
                      height: 220,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Enter your prompt",
                              style: TextStyle(fontSize: 19)),
                          const SizedBox(
                            height: 20,
                          ),
                          TextField(
                            controller: controller,
                            cursorColor: Colors.deepPurple,
                            decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: Colors.deepPurple))),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          SizedBox(
                            height: 42,
                            width: double.maxFinite,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (controller.text.isNotEmpty) {
                                  promptBloc
                                      .add(PromptEnteredEvent(controller.text));
                                }
                              },
                              label: const Text("Generate"),
                              icon: const Icon(Icons.generating_tokens),
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Colors.deepPurple)),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                );
            }
          },
          listener: (context, state) {},
        ));
  }
}
