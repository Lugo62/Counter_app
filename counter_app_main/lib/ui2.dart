import 'package:counter_app_main/count_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class HomeTwo extends StatelessWidget {
  const HomeTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final countValue = context.watch<CountController>().count.count.toString();

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(),

              const Text(
                "Counter",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Provider State Management",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),

              const SizedBox(height: 60),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Text(
                  countValue,
                  key: ValueKey(countValue),
                  style: const TextStyle(
                    fontSize: 110,
                    fontWeight: FontWeight.w300,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              Divider(color: Colors.grey.shade300, thickness: 1),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: FilledButton(
                        onPressed: () =>
                            context.read<CountController>().decrement(),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xffE5E5EA),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                        ),
                        child: const Icon(Icons.remove),
                      ),
                    ),
                  ),

                  const SizedBox(width: 14),

                  SizedBox(
                    width: 58,
                    height: 58,
                    child: FilledButton(
                      onPressed: () => context.read<CountController>().reset(),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xffE5E5EA),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 0,
                      ),
                      child: const Icon(Icons.refresh_rounded, size: 22),
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: SizedBox(
                      height: 58,
                      child: FilledButton(
                        onPressed: () =>
                            context.read<CountController>().increment(),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 0,
                        ),
                        child: const Icon(Icons.add),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
