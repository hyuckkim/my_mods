# Restore Gold Gift
Vox Populi의 City State Diplomat으로 인해 제거되었던 '골드로 영향력 구매' 옵션을 일부 복구합니다.

## 의도
영향력이 5 정도 부족할 때 외교관 보내기까지는 귀찮으면
ui에서 딸깍으로 구매가 가능하게 합니다.  
기존 코드를 그대로 사용하므로 ai가 여전히 사용 가능하지만 별도로 건드리지도
않았으므로 소극적으로 사용하던 바닐라 그대로일 것입니다.

## 변경점
보정치를 수정해서 턴에 상관 없이 항상 500 골드로 20 영향력을 얻을 수 있도록 만듭니다. (속도별로 다름)
이 값은 초기 사절의 1/4, 후기 사절과 이후 외교관들의 1/3 정도의 효율을 낼 것으로 예상됩니다.

## UI
vp 버전의 `CityStateDiploPopup.xml`은 GiveStack의 CSD 버전을 새로 만들어 사용합니다.  
CSD 버전은 '골드 구매가 없는 버전' 이어서 '구매 옵션 한 개만 표시' 같은 ui가 불가능해집니다.  
따라서 lua 코드에서 `GiveStackCSD` 관련 스택을 제거하고 xml에서도 제거했습니다.  
lua 코드에서 분기를 추가해서 각 구매 옵션별로 '0이면 표시 안함' 기능을 만들었습니다.

## 공식
골드 별로 제공하는 영향력은 하드코딩되어있지 않고 상황에 따라 달라집니다. 크게
 - 기본값
 - 속도 보정
 - 턴 보정
 - 반올림값
으로 나뉩니다.
공식은 `CvMinorCivAI.cpp`의 `CvMinorCivAI::GetFriendshipFromGoldGift`에 포함되어 있습니다.

### 기본값
사용한 골드에 `GOLD_GIFT_FRIENDSHIP_EXPONENT` 만큼의 지수를 적용합니다.
(비용이 크면 영향력 효율이 더 좋게 하기 위해서)
그 다음 `GOLD_GIFT_FRIENDSHIP_DIVISOR`로 나눕니다.

### 속도 보정
구해진 값에 게임 속도별 `GoldGiftMod / 100`을 곱합니다.

### 턴 보정
`MINOR_CIV_GOLD_GIFT_GAME_MULTIPLIER / MINOR_CIV_GOLD_GIFT_GAME_DIVISOR`의 분수를 만듭니다.
'1로 시작해 마지막 턴까지 서서히 그 분수로 진행하는 변수' 가 있습니다.
예를 들어, 보통 속도 기준으로 분수가 2/3이라면
- 1턴에는 변수가 1이지만
- 500턴에는 2/3이 되고,
- 그 중간쯤인 250턴에는 5/6이 됩니다.
구해진 값에 그 변수를 곱합니다.

### 반올림값
구해진 값이 `MINOR_CIV_GOLD_GIFT_MINIMUM_FRIENDSHIP_REWARD`보다 작다면 수를 `MINOR_CIV_GOLD_GIFT_MINIMUM_FRIENDSHIP_REWARD`로 바꿉니다.
구해진 값을 `MINOR_CIV_GOLD_GIFT_VISIBLE_DIVISOR` 단위로 버림합니다. 