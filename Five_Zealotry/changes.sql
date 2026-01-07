-- 광신
DELETE FROM Belief_EraFaithUnitPurchase
WHERE BeliefType = 'BELIEF_HEATHEN_CONVERSION';

INSERT INTO Belief_SpecificFaithUnitPurchase
    (BeliefType, UnitType)
SELECT
    'BELIEF_HEATHEN_CONVERSION', Type
FROM Units
WHERE CombatClass IN ('UNITCOMBAT_MELEE', 'UNITCOMBAT_GUN');

DELETE FROM Belief_ResourceQuantityModifiers
WHERE BeliefType = 'BELIEF_HEATHEN_CONVERSION';

UPDATE Language_ko_KR
SET Text = '[ICON_PEACE] 신앙으로 근접 유닛과 화약 유닛을 구매할 수 있습니다.'
WHERE Tag = 'TXT_KEY_BELIEF_HEATHEN_CONVERSION';

UPDATE Language_en_US
SET Text = 'May spend [ICON_PEACE] Faith to purchase Melee and Gunpowder Units in Cities.'
WHERE Tag = 'TXT_KEY_BELIEF_HEATHEN_CONVERSION';

-- 의적단
INSERT INTO Beliefs
    (Type, Description, ShortDescription, Enhancer, Reformation, Follower)
VALUES
    ('BELIEF_BAND_OF_OUTLAWS', 'TXT_KEY_BELIEF_BAND_OF_OUTLAWS', 'TXT_KEY_BELIEF_BAND_OF_OUTLAWS_SHORT', 1, 0, 0);

INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_BAND_OF_OUTLAWS_SHORT', '의적단');
INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_BAND_OF_OUTLAWS', '[ICON_PEACE] 신앙으로 원거리 유닛을 구매할 수 있습니다.');

INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_BAND_OF_OUTLAWS_SHORT', 'Band of Outlaws');
INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_BAND_OF_OUTLAWS', 'May spend [ICON_PEACE] Faith to purchase Ranged Units in Cities.');

INSERT INTO Belief_SpecificFaithUnitPurchase
    (BeliefType, UnitType)
SELECT
    'BELIEF_BAND_OF_OUTLAWS', Type
FROM Units
WHERE CombatClass = 'UNITCOMBAT_ARCHER'
  AND (IsMounted IS NULL OR IsMounted = 0);

-- 천마군림보
INSERT INTO Beliefs
    (Type, Description, ShortDescription, Enhancer, Reformation, Follower)
VALUES
    ('BELIEF_CELESTIAL_CAVALRY', 'TXT_KEY_BELIEF_CELESTIAL_CAVALRY', 'TXT_KEY_BELIEF_CELESTIAL_CAVALRY_SHORT', 1, 0, 0);

INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_CELESTIAL_CAVALRY_SHORT', '천마군림보');
INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_CELESTIAL_CAVALRY', '[ICON_PEACE] 신앙으로 기병 유닛을 구매할 수 있습니다.');

INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_CELESTIAL_CAVALRY_SHORT', 'Celestial Cavalry');
INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_CELESTIAL_CAVALRY', 'May spend [ICON_PEACE] Faith to purchase Mounted Units in Cities.');

INSERT INTO Belief_SpecificFaithUnitPurchase
    (BeliefType, UnitType)
SELECT
    'BELIEF_CELESTIAL_CAVALRY', Type
FROM Units
WHERE CombatClass = 'UNITCOMBAT_MOUNTED';

-- 사라센의 서약
INSERT INTO Beliefs
    (Type, Description, ShortDescription, Enhancer, Reformation, Follower)
VALUES
    ('BELIEF_SARACEN_OATH', 'TXT_KEY_BELIEF_SARACEN_OATH', 'TXT_KEY_BELIEF_SARACEN_OATH_SHORT', 1, 0, 0);

INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_SARACEN_OATH_SHORT', '사라센의 서약');
INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_SARACEN_OATH', '[ICON_PEACE] 신앙으로 원거리 기병 유닛을 구매할 수 있습니다.');

INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_SARACEN_OATH_SHORT', 'Saracen Oath');
INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_SARACEN_OATH', 'May spend [ICON_PEACE] Faith to purchase Ranged Cavalry Units in Cities.');

INSERT INTO Belief_SpecificFaithUnitPurchase
    (BeliefType, UnitType)
SELECT
    'BELIEF_SARACEN_OATH', Type
FROM Units
WHERE CombatClass = 'UNITCOMBAT_ARCHER'
  AND IsMounted = 1;

-- 사랑을 담아
INSERT INTO Beliefs
    (Type, Description, ShortDescription, Enhancer, Reformation, Follower)
VALUES
    ('BELIEF_WITH_LOVE', 'TXT_KEY_BELIEF_WITH_LOVE', 'TXT_KEY_BELIEF_WITH_LOVE_SHORT', 1, 0, 0);

INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_WITH_LOVE_SHORT', '사랑을 담아');
INSERT INTO Language_ko_KR (Tag, Text)
VALUES ('TXT_KEY_BELIEF_WITH_LOVE', '[ICON_PEACE] 신앙으로 공성 유닛을 구매할 수 있습니다.');

INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_WITH_LOVE_SHORT', 'With Love');
INSERT INTO Language_en_US (Tag, Text)
VALUES ('TXT_KEY_BELIEF_WITH_LOVE', 'May spend [ICON_PEACE] Faith to purchase Siege Units in Cities.');

INSERT INTO Belief_SpecificFaithUnitPurchase
    (BeliefType, UnitType)
SELECT
    'BELIEF_WITH_LOVE', Type
FROM Units
WHERE CombatClass = 'UNITCOMBAT_SIEGE';


-- Triggers for Heathen Conversion
CREATE TRIGGER IF NOT EXISTS FaithPurchase_HeathenConversion
AFTER INSERT ON Units
WHEN NEW.CombatClass IN ('UNITCOMBAT_MELEE', 'UNITCOMBAT_GUN')
BEGIN
    INSERT OR IGNORE INTO Belief_SpecificFaithUnitPurchase (BeliefType, UnitType)
    VALUES ('BELIEF_HEATHEN_CONVERSION', NEW.Type);
END;

-- Triggers for Band of Outlaws
CREATE TRIGGER IF NOT EXISTS FaithPurchase_BandOfOutlaws
AFTER INSERT ON Units
WHEN NEW.CombatClass = 'UNITCOMBAT_ARCHER' AND (NEW.IsMounted IS NULL OR NEW.IsMounted = 0)
BEGIN
    INSERT OR IGNORE INTO Belief_SpecificFaithUnitPurchase (BeliefType, UnitType)
    VALUES ('BELIEF_BAND_OF_OUTLAWS', NEW.Type);
END;

-- Triggers for Celestial Cavalry
CREATE TRIGGER IF NOT EXISTS FaithPurchase_CelestialCavalry
AFTER INSERT ON Units
WHEN NEW.CombatClass = 'UNITCOMBAT_MOUNTED'
BEGIN
    INSERT OR IGNORE INTO Belief_SpecificFaithUnitPurchase (BeliefType, UnitType)
    VALUES ('BELIEF_CELESTIAL_CAVALRY', NEW.Type);
END;

-- Triggers for Saracen Oath
CREATE TRIGGER IF NOT EXISTS FaithPurchase_SaracenOath
AFTER INSERT ON Units
WHEN NEW.CombatClass = 'UNITCOMBAT_ARCHER' AND NEW.IsMounted = 1
BEGIN
    INSERT OR IGNORE INTO Belief_SpecificFaithUnitPurchase (BeliefType, UnitType)
    VALUES ('BELIEF_SARACEN_OATH', NEW.Type);
END;

-- Triggers for With Love
CREATE TRIGGER IF NOT EXISTS FaithPurchase_WithLove
AFTER INSERT ON Units
WHEN NEW.CombatClass = 'UNITCOMBAT_SIEGE'
BEGIN
    INSERT OR IGNORE INTO Belief_SpecificFaithUnitPurchase (BeliefType, UnitType)
    VALUES ('BELIEF_WITH_LOVE', NEW.Type);
END;