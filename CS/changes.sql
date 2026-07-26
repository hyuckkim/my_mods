-- =========================================
-- City-State Gold Gift: VP baseline values
-- =========================================

-- Gift costs
UPDATE Defines SET Value = 0    WHERE Name = 'MINOR_GOLD_GIFT_LARGE';
UPDATE Defines SET Value = 0    WHERE Name = 'MINOR_GOLD_GIFT_MEDIUM';
UPDATE Defines SET Value = 0    WHERE Name = 'MINOR_GOLD_GIFT_SMALL';

-- Enable/disable switches
UPDATE Defines SET Value = 1    WHERE Name = 'CSD_GOLD_GIFT_DISABLED';
UPDATE Defines SET Value = 1    WHERE Name = 'QUEST_DISABLED_GIVE_GOLD';
UPDATE Defines SET Value = 1    WHERE Name = 'QUEST_DISABLED_INVEST';

-- Core formula coefficients
UPDATE Defines SET Value = 1.1    WHERE Name = 'GOLD_GIFT_FRIENDSHIP_EXPONENT';
UPDATE Defines SET Value = 18   WHERE Name = 'GOLD_GIFT_FRIENDSHIP_DIVISOR';
UPDATE Defines SET Value = 2    WHERE Name = 'MINOR_CIV_GOLD_GIFT_GAME_MULTIPLIER';
UPDATE Defines SET Value = 3    WHERE Name = 'MINOR_CIV_GOLD_GIFT_GAME_DIVISOR';
UPDATE Defines SET Value = 5    WHERE Name = 'MINOR_CIV_GOLD_GIFT_MINIMUM_FRIENDSHIP_REWARD';
UPDATE Defines SET Value = 5    WHERE Name = 'MINOR_CIV_GOLD_GIFT_VISIBLE_DIVISOR';