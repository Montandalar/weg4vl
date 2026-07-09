local get_formspec = function(name, identifier)
    if worldedit.pages[identifier] then
        return worldedit.pages[identifier].get_formspec(name)
    end
    return worldedit.pages["worldedit_gui"].get_formspec(name) --default to showing main page if an unknown page is given
end

local old_func = worldedit.register_gui_function
worldedit.register_gui_function = function(identifier, options)
    old_func(identifier, options)
    unified_inventory.register_page(identifier, {get_formspec=function(player) return {formspec=options.get_formspec(player:get_player_name())} end})
end


if not (minetest.global_exists("unified_inventory") -- unified inventory /etc. installed
    or minetest.global_exists("inventory_plus")
    or minetest.global_exists("smart_inventory")
    or minetest.global_exists("sfinv"))
then
    worldedit.show_page = function(name, page)
        local player = minetest.get_player_by_name(name)
        if player then
            player:set_inventory_formspec(get_formspec(name, page))
        end
    end
end

core.register_chatcommand("weg", {
    params = "",
    description = "Show the WorldEdit GUI",
    privs = {worldedit=true},
    func = function(playername, param)
        worldedit.show_page(playername, "worldedit_gui")
        core.show_formspec(playername, "")
    end
})
