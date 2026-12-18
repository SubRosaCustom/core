--# selene: allow(unused_variable)
--# selene: allow(unscoped_variables)
---@meta

-- See globals.lua for the published baseline and LOCAL-ONLY availability notes.

---Return hook.continue (1) to stop running later handlers and report no override.
---Return hook.override (2) to stop running later handlers and report an override.
---Return nil to let the remaining handlers run.
---Only PlayerControlHandler and WriteClientData use an override to suppress native work
---in the checked client. Other native hooks still run their game operation.
---@alias HookReturn 1 | 2 | nil
---@alias HookNoOverride 1 | nil

---Called after the config file is (re)loaded.
---isReload is false on the first load after a runtime start and true afterwards.
---@alias hooks.ConfigLoaded fun(isReload: boolean): HookReturn

---Called every game logic tick.
---@alias hooks.Logic fun(): HookReturn

---Called during 3D world rendering. Use for renderer 3D drawing such as debug
---lines/boxes and renderer:renderObject.
---@alias hooks.Draw3D fun(): HookReturn

---Called when the game renders world models.
---@alias hooks.DrawModels fun(): HookReturn

---Called when a human is rendered.
---@alias hooks.DrawHuman fun(human: Human): HookReturn

---Called after a player name label has been drawn above a human.
---x/y are the label's screen position and size is the label's text size.
---@alias hooks.DrawHumanLabels fun(player: Player, x: number, y: number, size: number): HookReturn

---Called once per frame in the world label pass, after the player name labels, with depth writes off and the label font set.
---Use client:drawSaviorLabels and client:drawEliminatorWorldMarker, or other world-space label drawing.
---Runs during normal play.
---@alias hooks.DrawWorldLabels fun(): HookReturn

---Called after the map image, before markers, on both maps, in the existing native drawing context.
---No automatic world-coordinate transform or render-state scope is applied.
---Use renderer:getMapCoordinates to project positions explicitly; multiply dimensions by scale.
---The full map uses mapX/mapY/yaw = 0. The minimap uses its center and camera yaw.
---@alias hooks.DrawMap fun(originX: number, originZ: number, scale: number, mapX: number, mapY: number, yaw: number, minimap: boolean): HookReturn

---Called when map/minimap markers are drawn.
---originX/originY are the world-space origin of the projection (big map legend
---position, or the local human position for the minimap) and scale converts
---world units to map pixels.
---screenX/screenY, yaw and minimapSize are only passed for the rotated minimap.
---@alias hooks.DrawMapMarkers fun(originX: number, originY: number, scale?: number, screenX?: number, screenY?: number, yaw?: number, minimapSize?: number): HookReturn

---Called after SRC draws the game info layer, including the round clock, lobby and map backgrounds, and rosters.
---DrawUI runs before this layer. The hook is skipped when the native backend restores the original game info draw.
---@alias hooks.DrawMapMenu fun(): HookReturn

---Called when in-game menu items are drawn. Use for renderer.menu widgets and scrollable panels.
---@alias hooks.DrawMenuItems fun(): HookReturn

---Called after in-game menu items are drawn. Use for persistent 2D overlays.
---@alias hooks.PostDrawMenuItems fun(): HookReturn

---Called before the game draws a player's menus (world/team menus).
---The return value is ignored; the game's own menu drawing always runs.
---@alias hooks.DrawPlayerMenus fun(player: Player): HookReturn

---Called after the game has drawn a player's menus.
---@alias hooks.PostDrawPlayerMenus fun(player: Player): HookReturn

---Called right after the client reads the server's state packets, before the rest of the native tick.
---The snapshot rewrites client.gameType, so a mode that keeps a neutral game type sets it again here.
---@alias hooks.PostServerSnapshot fun(): HookReturn

---Called when the in-game HUD is drawn. Use for renderer 2D drawing.
---@alias hooks.DrawUI fun(): HookReturn

---Called when the game is about to exit. Native session cleanup and exit always continue.
---hook.override stops later Lua handlers; it does not cancel exiting.
---@alias hooks.ExitGameCall fun(): HookReturn

---Called before the game's player control handling runs for the local player.
---Return hook.override to skip the game's own control handling.
---@alias hooks.PlayerControlHandler fun(player: Player): HookReturn

---Called after the game's player control handling ran for the local player.
---@alias hooks.PostPlayerControlHandler fun(player: Player): HookReturn

---Called before a frame is rendered.
---@alias hooks.RenderFrame fun(): HookReturn

---Called after a frame has been rendered.
---@alias hooks.PostRenderFrame fun(): HookReturn

---Called when the client is about to write its networked input/state data.
---Return hook.override to skip the game's own write.
---@alias hooks.WriteClientData fun(): HookReturn
