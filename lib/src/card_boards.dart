import 'package:flutter/material.dart';
import 'package:memory_matching_game/src/card.dart';

class CardBoards extends StatefulWidget {
  CardBoards({super.key});

  @override
  State<CardBoards> createState() => _CardBoardsState();
}

class _CardBoardsState extends State<CardBoards> {
  List<int> cards = [1, 5, 2, 6, 3, 4, 3, 2, 6, 1, 4, 5];
  List<bool> cardsFlippedState = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];

  // 카드 선택시 호출되는 함수
  void onTapCard(int cardIndex) {
    print('$cardIndex 번째 카드를 선택함.');
    // cardsFlippedState[cardIndex] = true;
    cardsFlippedState[cardIndex] = true;
    setState(() {
      cardsFlippedState[cardIndex] = true;
    }); // 상태가 변경되었음을 Flutter 프레임워크에 알림 (화면 갱신)
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          for (var i = 0; i < cards.length; i++)
            CardWidget(
                isFlipped: cardsFlippedState[i],
                cardNumber: cards[i],
                onTap: () {
                  onTapCard(i);
                }),
        ],
      ),
    );
  }
}
