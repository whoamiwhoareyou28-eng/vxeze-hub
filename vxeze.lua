--[[
	Vxeze Hub · Attack on Titan Revolution
	Loader: descarga el script completo (UI Rayfield, sin auth) y lo ejecuta.

	Raw:
	https://raw.githubusercontent.com/whoamiwhoareyou28-eng/vxeze-hub/main/vxeze.lua
]]

local SOURCE_URL = "https://files.catbox.moe/s2lgw7.lua"

if type(loadstring) ~= "function" then
	error("[Vxeze Hub] tu executor bloquea loadstring. Usa el link directo: " .. SOURCE_URL, 0)
end

local source

for attempt = 1, 3 do
	local ok, result = pcall(function()
		return game:HttpGet(SOURCE_URL, true)
	end)

	if ok and type(result) == "string" and #result > 1000 then
		source = result
		break
	end

	if attempt < 3 then
		task.wait(1)
	end
end

if not source then
	error("[Vxeze Hub] no se pudo descargar el script desde " .. SOURCE_URL, 0)
end

local chunk, compileError = loadstring(source)

if not chunk then
	error("[Vxeze Hub] script invalido: " .. tostring(compileError), 0)
end

return chunk()
