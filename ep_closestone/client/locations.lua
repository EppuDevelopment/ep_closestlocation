lib.locale(Config.Locale)

local atmModels = {
    `prop_atm_01`,
    `prop_atm_02`,
    `prop_atm_03`,
    `prop_fleeca_atm`,
}

local locations = {
    clothing = {
        icon = 'shirt',
        label = 'closest_clothing',
        notify = 'waypoint_clothing',
        points = {
            vec3(72.254, -1399.102, 29.376),
            vec3(-703.776, -152.258, 37.415),
            vec3(-167.863, -298.969, 39.733),
            vec3(428.694, -800.106, 29.491),
            vec3(-829.413, -1073.710, 11.328),
            vec3(-1447.797, -242.461, 49.820),
            vec3(11.632, 6514.224, 31.877),
            vec3(123.646, -219.440, 54.557),
            vec3(1696.291, 4829.312, 42.063),
            vec3(618.093, 2759.629, 42.088),
            vec3(1190.550, 2713.441, 38.222),
            vec3(-1193.429, -772.262, 17.324),
            vec3(-3172.496, 1048.133, 20.863),
            vec3(-1108.441, 2708.923, 19.107),
        },
    },
    store247 = {
        icon = 'store',
        label = 'closest_247',
        notify = 'waypoint_247',
        points = {
            vec3(25.750, -1347.250, 29.497),
            vec3(373.875, 325.896, 103.566),
            vec3(2557.458, 382.282, 108.622),
            vec3(-3038.939, 585.954, 7.908),
            vec3(-3241.927, 1001.462, 12.831),
            vec3(547.431, 2671.710, 42.156),
            vec3(1961.464, 3740.672, 32.343),
            vec3(2678.916, 3280.671, 55.241),
            vec3(1729.216, 6414.131, 35.037),
        },
    },
    gas = {
        icon = 'gas-pump',
        label = 'closest_gas',
        notify = 'waypoint_gas',
        points = {
            vec3(49.418, 2778.793, 58.043),
            vec3(263.894, 2606.463, 44.984),
            vec3(1039.958, 2671.134, 39.550),
            vec3(1207.260, 2660.175, 37.899),
            vec3(2539.685, 2594.192, 37.944),
            vec3(2679.858, 3263.946, 55.240),
            vec3(2005.055, 3773.887, 32.403),
            vec3(1687.156, 4929.392, 42.078),
            vec3(1701.314, 6416.028, 32.763),
            vec3(179.857, 6602.839, 31.868),
            vec3(-94.461, 6419.594, 31.489),
            vec3(-2554.996, 2334.402, 33.078),
            vec3(-1800.375, 803.661, 138.651),
            vec3(-1437.622, -276.747, 46.207),
            vec3(-2096.243, -320.286, 13.168),
            vec3(-724.619, -935.163, 19.213),
            vec3(-526.019, -1211.003, 18.184),
            vec3(-70.214, -1761.792, 29.534),
            vec3(265.648, -1261.309, 29.292),
            vec3(819.653, -1028.846, 26.403),
            vec3(1208.951, -1402.567, 35.224),
            vec3(1181.381, -330.847, 69.316),
            vec3(620.843, 269.100, 103.089),
            vec3(2581.321, 362.039, 108.468),
            vec3(176.631, -1562.025, 29.263),
            vec3(-319.292, -1471.715, 30.549),
            vec3(1784.324, 3330.550, 41.253),
        },
    },
}

local atmFallbacks = {
    vec3(147.59, -1035.76, 29.34),
    vec3(145.95, -1035.17, 29.34),
    vec3(289.11, -1256.83, 29.44),
    vec3(33.19, -1348.24, 29.50),
    vec3(-56.96, -1752.06, 29.42),
    vec3(-386.78, 6046.08, 31.50),
    vec3(-97.35, 6455.41, 31.47),
    vec3(1701.21, 6426.57, 32.76),
    vec3(1171.52, 2702.57, 38.18),
    vec3(1968.10, 3743.55, 32.34),
    vec3(540.22, 2671.68, 42.16),
    vec3(2558.75, 350.95, 108.62),
}

local radialIds = {
    'ep_closest_category',
}

local function getClosestPoint(points)
    local playerCoords = GetEntityCoords(cache.ped)
    local closestPoint
    local closestDistance

    for i = 1, #points do
        local distance = #(playerCoords - points[i])

        if not closestDistance or distance < closestDistance then
            closestPoint = points[i]
            closestDistance = distance
        end
    end

    return closestPoint
end

local function getClosestAtm()
    local playerCoords = GetEntityCoords(cache.ped)
    local closestCoords
    local closestDistance

    for i = 1, #atmModels do
        local object = GetClosestObjectOfType(playerCoords.x, playerCoords.y, playerCoords.z, 250.0, atmModels[i], false, false, false)

        if object ~= 0 then
            local objectCoords = GetEntityCoords(object)
            local distance = #(playerCoords - objectCoords)

            if not closestDistance or distance < closestDistance then
                closestCoords = objectCoords
                closestDistance = distance
            end
        end
    end

    return closestCoords or getClosestPoint(atmFallbacks)
end

local function setWaypoint(coords, message)
    if not coords then
        lib.notify({
            title = locale('notify_title'),
            description = locale('not_found'),
            type = 'error',
        })
        return
    end

    SetNewWaypoint(coords.x, coords.y)

    lib.notify({
        title = locale('notify_title'),
        description = locale(message),
        type = 'success',
    })
end

CreateThread(function()
    lib.registerRadial({
        id = 'ep_closest_menu',
        items = {
            {
                id = 'ep_closest_atm',
                label = locale('closest_atm'),
                icon = 'credit-card',
                onSelect = function()
                    setWaypoint(getClosestAtm(), 'waypoint_atm')
                end,
            },
            {
                id = 'ep_closest_clothing',
                label = locale(locations.clothing.label),
                icon = locations.clothing.icon,
                onSelect = function()
                    setWaypoint(getClosestPoint(locations.clothing.points), locations.clothing.notify)
                end,
            },
            {
                id = 'ep_closest_247',
                label = locale(locations.store247.label),
                icon = locations.store247.icon,
                onSelect = function()
                    setWaypoint(getClosestPoint(locations.store247.points), locations.store247.notify)
                end,
            },
            {
                id = 'ep_closest_gas',
                label = locale(locations.gas.label),
                icon = locations.gas.icon,
                onSelect = function()
                    setWaypoint(getClosestPoint(locations.gas.points), locations.gas.notify)
                end,
            },
        },
    })

    lib.addRadialItem({
        {
            id = 'ep_closest_category',
            label = locale('closest'),
            icon = 'map-location-dot',
            menu = 'ep_closest_menu',
        },
    })
end)

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end

    for i = 1, #radialIds do
        lib.removeRadialItem(radialIds[i])
    end
end)
