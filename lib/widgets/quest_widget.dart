import 'package:flutter/material.dart';
import 'package:ramdhani_4/models/quest.dart';

class QuestWidget extends StatelessWidget {
  final Quest quest;
  final VoidCallback onTap;

  const QuestWidget({super.key, required this.quest, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.amber.withAlpha(26),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.amber.withAlpha(64)),
        ),
        child: Row(
          children: [
            Icon(
              quest.isTaken ? Icons.check_circle : Icons.circle_outlined,
              color: quest.isTaken ? Colors.green : Colors.grey,
              size: 32,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quest.title,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "Rank ${quest.rank}",
                    style: TextStyle(
                      color: Colors.black.withAlpha(128),
                      fontSize: 14,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}