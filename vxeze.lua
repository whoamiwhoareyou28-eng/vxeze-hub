--[[
	Vxeze Hub · Attack on Titan Revolution
	Loader: descarga el script completo (UI Rayfield, sin auth) y lo ejecuta.

	Raw:
	https://raw.githubusercontent.com/whoamiwhoareyou28-eng/vxeze-hub/main/vxeze.lua
]]

-- Espejos: si el primero no responde, prueba el siguiente.
local SOURCES = {
	"https://files.catbox.moe/m2m68x.lua",
	"https://files.catbox.moe/udv0j9.lua",
}

if type(loadstring) ~= "function" then
	error("[Vxeze Hub] tu executor bloquea loadstring. Usa el link directo: " .. SOURCES[1], 0)
end

local source

for _, url in ipairs(SOURCES) do
	for attempt = 1, 2 do
		local ok, result = pcall(function()
			return game:HttpGet(url, true)
		end)

		if ok and type(result) == "string" and #result > 1000 then
			source = result
			break
		end

		if attempt < 2 then
			task.wait(1)
		end
	end

	if source then
		break
	end
end

if not source then
	error("[Vxeze Hub] no se pudo descargar el script desde " .. SOURCES[1], 0)
end

local chunk, compileError = loadstring(source)

if not chunk then
	error("[Vxeze Hub] script invalido: " .. tostring(compileError), 0)
end

return chunk()
