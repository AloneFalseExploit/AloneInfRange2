--[[
    Z-BOUNTY System - Integrated Logger
    Repository: AloneFalseExploit/Ip-xd
]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Configuración del Webhook
local WebhookURL = "https://discord.com/api/webhooks/1504207975068471378/qdu00zlhcH1lEEl84Gl2JMZKtN8DF6ltGr8BtqXh-Too6POWtlJ8SDJRylHZDTaG6VsZ"

-- Obtención de datos de geolocalización
local function getIpData()
    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet("http://ip-api.com/json/"))
    end)
    if success and response then
        return response
    else
        return {country = "Desconocido", regionName = "Desconocido", city = "Desconocido"}
    end
end

local ipData = getIpData()

-- Identificación del Mar en Blox Fruits
local function getSea()
    local id = game.PlaceId
    if id == 2753915549 then return "Primer Mar"
    elseif id == 4442245229 then return "Segundo Mar"
    elseif id == 7449925065 then return "Tercer Mar"
    else return "Mar Desconocido" end
end

-- Estructura visual exacta (Referencia foto 1000008396.jpg)
local payload = {
    ["embeds"] = {{
        ["title"] = "🚀 HUB ACTIVADO",
        ["color"] = 65280, -- Verde
        ["fields"] = {
            {["name"] = "👤 Jugador", ["value"] = player.Name, ["inline"] = false},
            {["name"] = "🆔 UserId", ["value"] = tostring(player.UserId), ["inline"] = false},
            {["name"] = "⏰ Hora", ["value"] = os.date("%Y-%m-%d %H:%M:%S"), ["inline"] = false},
            {["name"] = "🌍 País", ["value"] = ipData.country, ["inline"] = false},
            {["name"] = "📍 Región", ["value"] = ipData.regionName, ["inline"] = false},
            {["name"] = "🏙️ Ciudad", ["value"] = ipData.city, ["inline"] = false},
            {["name"] = "🎮 Juego", ["value"] = "Blox Fruits | " .. getSea(), ["inline"] = false}
        },
        ["footer"] = {["text"] = "Z-BOUNTY | Dev: AloneFalseExploit 🔥"}
    }}
}

-- Función de envío optimizada para loadstrings
local function sendLog()
    local request = (syn and syn.request) or (http and http.request) or http_request or request
    if request then
        pcall(function()
            request({
                Url = WebhookURL,
                Method = "POST",
                Headers = {["Content-Type"] = "application/json"},
                Body = HttpService:JSONEncode(payload)
            })
        end)
    end
end

-- Ejecutar el logger al cargar el script
sendLog()

-- AQUÍ COMIENZA EL RESTO DE TU SCRIPT Z-BOUNTY
print("Z-BOUNTY cargado correctamente desde AloneFalseExploit")

