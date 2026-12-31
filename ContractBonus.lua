-- Contract Bonus (C) 2026 ShEgOn
ContractBonus={mult=5,values={1,4,5,10},idx=3,eventId=""}
function ContractBonus:loadMap()
 if AbstractFieldMission and AbstractFieldMission.getReward and not AbstractFieldMission._cbOrig then AbstractFieldMission._cbOrig=AbstractFieldMission.getReward
  AbstractFieldMission.getReward=function(self,...) return AbstractFieldMission._cbOrig(self,...)*ContractBonus.mult end end
end
function ContractBonus:registerActionEvents()
 if self.isClient then _,ContractBonus.eventId=g_inputBinding:registerActionEvent(InputAction.CONTRACT_BONUS,ContractBonus,ContractBonus.onAction,false,true,false,true,nil,true) end
end
Player.registerActionEvents=Utils.appendedFunction(Player.registerActionEvents,ContractBonus.registerActionEvents)
function ContractBonus:onAction()
 ContractBonus.idx=ContractBonus.idx%#ContractBonus.values+1
 ContractBonus.mult=ContractBonus.values[ContractBonus.idx]
 if g_currentMission then g_currentMission:addIngameNotification(FSBaseMission.INGAME_NOTIFICATION_OK,"Contract Bonus x"..ContractBonus.mult) end
end
function ContractBonus:update(dt)
 if g_currentMission and g_currentMission.controlPlayer and g_gui.currentGui==nil then
  g_inputBinding:setActionEventActive(ContractBonus.eventId,true)
  g_inputBinding:setActionEventTextVisibility(ContractBonus.eventId,true)
 end
end
addModEventListener(ContractBonus)
