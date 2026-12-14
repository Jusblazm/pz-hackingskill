-- HackingSkill_CatalogsLoader

if getActivatedMods():contains("JusMailOrderCatalogs") then
    local registrar = require("MailOrderCatalogs_CatalogRegistrar")

    local function registerCatalogs()
        local site = require("catalogs/hackingskill_com")
        local catalog = "Base.HackingSkillCatalog"
        registrar.registerWebsite(site, catalog)
    end
    Events.OnInitGlobalModData.Add(registerCatalogs)
    Events.OnGameStart.Add(registerCatalogs)
end