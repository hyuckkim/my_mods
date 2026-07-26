-- =========================================
-- City-State Gold Gift Modifiers
-- =========================================

-- Gift costs
UPDATE Defines SET Value = 0    WHERE Name = 'MINOR_GOLD_GIFT_LARGE';
UPDATE Defines SET Value = 0    WHERE Name = 'MINOR_GOLD_GIFT_MEDIUM';
UPDATE Defines SET Value = 500    WHERE Name = 'MINOR_GOLD_GIFT_SMALL';

-- Enable/disable switches
UPDATE Defines SET Value = 1    WHERE Name = 'CSD_GOLD_GIFT_DISABLED';
UPDATE Defines SET Value = 1    WHERE Name = 'QUEST_DISABLED_GIVE_GOLD';
UPDATE Defines SET Value = 1    WHERE Name = 'QUEST_DISABLED_INVEST';

-- Core formula coefficients
UPDATE Defines SET Value = 1    WHERE Name = 'GOLD_GIFT_FRIENDSHIP_EXPONENT';
UPDATE Defines SET Value = 24   WHERE Name = 'GOLD_GIFT_FRIENDSHIP_DIVISOR';
UPDATE Defines SET Value = 2    WHERE Name = 'MINOR_CIV_GOLD_GIFT_GAME_MULTIPLIER';
UPDATE Defines SET Value = 1    WHERE Name = 'MINOR_CIV_GOLD_GIFT_GAME_DIVISOR';
UPDATE Defines SET Value = 1    WHERE Name = 'MINOR_CIV_GOLD_GIFT_MINIMUM_FRIENDSHIP_REWARD';
UPDATE Defines SET Value = 5    WHERE Name = 'MINOR_CIV_GOLD_GIFT_VISIBLE_DIVISOR';

-- speed modifier
UPDATE GameSpeeds SET GoldGiftMod = 67  WHERE Type = 'GAMESPEED_QUICK';
UPDATE GameSpeeds SET GoldGiftMod = 100 WHERE Type = 'GAMESPEED_STANDARD';
UPDATE GameSpeeds SET GoldGiftMod = 150 WHERE Type = 'GAMESPEED_EPIC';
UPDATE GameSpeeds SET GoldGiftMod = 300 WHERE Type = 'GAMESPEED_MARATHON';
