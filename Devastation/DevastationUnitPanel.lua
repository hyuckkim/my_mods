print("This is DevastationUnitPanel.lua.");

-- 2. 버튼 클릭 핸들러
Controls.ScorchedEarthButton:RegisterCallback(Mouse.LClick, function()
    local pUnit = UI.GetHeadSelectedUnit() -- 수정됨
    if not pUnit then return end
    
    local pPlayer = Players[pUnit:GetOwner()]
    local pPlot = pUnit:GetPlot()

    for i = 0, 5 do
        local pAdjPlot = Map.PlotDirection(pPlot:GetX(), pPlot:GetY(), i)
        if pAdjPlot and pAdjPlot:GetImprovementType() == GameInfoTypes.IMPROVEMENT_BARBARIAN_CAMP then
            if pAdjPlot:GetNumUnits() == 0 then
                local pDummy = pPlayer:InitUnit(GameInfoTypes.UNIT_WARRIOR, pAdjPlot:GetX(), pAdjPlot:GetY())
                if pDummy then pDummy:Kill(true) end
                
                pUnit:SetMoves(0)
                Events.AudioPlay2DSound("AS2D_INTERFACE_CITY_SCREEN_MURMUR")
                break
            end
        end
    end
    Events.SerialEventUnitInfoDirty()
end)

-- 3. 유닛 선택 시 상태 갱신
function OnUnitSelectionDirty()
    local pUnit = UI.GetHeadSelectedUnit()
    if not pUnit then 
        Controls.ScorchedEarthButton:SetHide(true)
        return 
    end

    local bVisible = pUnit:IsHasPromotion(GameInfoTypes.PROMOTION_SCORCHED_EARTH)
    local bEnabled = false
    
    if bVisible then
        Controls.ScorchedEarthButton:SetHide(false)

        if pUnit:GetMoves() > 0 then
            local pPlot = pUnit:GetPlot()
            for i = 0, 5 do
                local pAdjPlot = Map.PlotDirection(pPlot:GetX(), pPlot:GetY(), i)
                if pAdjPlot and pAdjPlot:GetImprovementType() == GameInfoTypes.IMPROVEMENT_BARBARIAN_CAMP then
                    if pAdjPlot:GetNumUnits() == 0 then
                        bEnabled = true
                        break
                    end
                end
            end
        end

        -- 상황별 툴팁 갱신
        if bEnabled then
            Controls.ScorchedEarthButton:SetToolTipString(Locale.ConvertTextKey("TXT_KEY_SCORCHED_EARTH"))
        else
            Controls.ScorchedEarthButton:SetToolTipString(Locale.ConvertTextKey("TXT_KEY_SCORCHED_EARTH_NO_TARGET"))
        end

        -- 반짝임 상태 제어 (AlphaAnim 컨트롤은 XML에서 정의됨)
        Controls.ScorchedEarthButtonAlphaAnim:SetHide(not bEnabled)

    else
        Controls.ScorchedEarthButton:SetHide(true)
    end

    Controls.ScorchedEarthButton:SetDisabled(not bEnabled)
end


Events.SerialEventUnitInfoDirty.Add(OnUnitSelectionDirty)
Events.UnitSelectionChanged.Add(OnUnitSelectionDirty)