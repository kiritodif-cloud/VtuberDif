-- vtuber_init.lua
-- Carga el avatar VRM por defecto al iniciar VtuberDif Studio

local avatar_loaded = false

function on_update(entity, dt)
    if not avatar_loaded then
        avatar_loaded = true
        vrm.load("assets/models/test_avatar.vrm")
    end
end
