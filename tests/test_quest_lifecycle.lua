package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
local complete, log = {[100]=true}, {{questID=100, isHeader=false}}
C_QuestLog = {IsComplete = function(id) return complete[id] == true end, GetTitleForQuestID = function(id) return "Quest "..id end,
 GetNumQuestLogEntries = function() return #log end, GetInfo = function(i) return log[i] end}
local cbs, ready = {}, {}
Questie = {db={profile={soundOnQuestComplete=false}}, API={RegisterForQuestUpdates=function(f) cbs[#cbs+1]=f end, RegisterOnReady=function(f) ready[#ready+1]=f end}}
local function update(id, reason) for _, f in ipairs(cbs) do f(id, nil, reason) end end
M.loadAddon(".", "QuestieJobsDone")
M.fire("PLAYER_LOGIN")
update(100, 2)
M.check(#M.sounds == 0 and not M.printed("Quest 100 - job's done"), "already-complete quest must stay quiet even before Questie ready")
ready[1]()
M.advance(5)
complete[200] = true
local before = #M.sounds
update(200, 1)
M.check(#M.sounds == before + 1, "quest accepted with already complete objectives should be announced")
M.done("QuestieJobsDone regression")
