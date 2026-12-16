-- HackingSkill_BeforeTheFall

if not getActivatedMods():contains("BeforeTheFall") then return end

require "BTF/JobDefs"

local defs = BTF.JobDefs

defs.TASKS.HackingSkill_inspect_alarm_panels = { t = "site", n = 2, at = "work", anim = "Loot", time = 160 }
defs.TASKS.HackingSkill_test_training_keypad = { t = "site", n = 1, at = "work", anim = "Loot", time = 120 }
defs.TASKS.HackingSkill_walk_security_route = { t = "patrol", n = 3, at = "work" }
defs.TASKS.HackingSkill_check_door_sensors = { t = "site", n = 2, at = "work", anim = "Loot", time = 160 }
defs.TASKS.HackingSkill_log_security_faults = { t = "site", n = 1, at = "work", anim = "Read", time = 120 }

defs.JOBS.securitysystemstechnician = {
    kinds = { "office", "garage", "warehouse" },
    start = 8,
    finish = 17,
    pay = 55,
    normal = { "HackingSkill_inspect_alarm_panels", "HackingSkill_test_training_keypad", "HackingSkill_walk_security_route" },
    alarm = { "HackingSkill_check_door_sensors", "HackingSkill_log_security_faults", "HackingSkill_walk_security_route" },
    quarantine = { "HackingSkill_check_door_sensors", "HackingSkill_log_security_faults", "supply_drops" },
}

--[[
    Before the Fall grants XP directly 
    because of the limitations on 
    Tin Foil Hat, this profession awards 
    electricity xp instead of hacking xp
]]

BTF.JobScenes.PERKS.securitysystemstechnician = "Electricity"