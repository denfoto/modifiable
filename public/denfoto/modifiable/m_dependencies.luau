--[=[ @m_dependencies
	The dependencies module of @Modifiable
]=]

local httpService = game:GetService("HttpService")

local url = "https://raw.githubusercontent.com/denfoto/modifiable/main"
local rawUrl = "https://raw.githubusercontent.com/denfoto/modifiable/main/dependencies/dependencies.json"

type dependencies = {
    {
        name: string,
        path: string
    }
}

local m_dependencies = {
    loaded = {}
}

-- Fethes the dependencies, returns whether the fetching succeeded
function m_dependencies.fetch(): boolean?
    local succes, fetched: string = pcall(httpService.GetAsync, httpService, rawUrl)

    if not succes then
        return false
    end

    local decoded: dependencies = httpService:JSONDecode(fetched)

    for _, dependency in decoded do
        local identifier = dependency.name:match("^(^.)*%.json$")

        local conjoined = url.. "/" .. dependency.path .. dependency.name

        local valid, depend: string = pcall(httpService.GetAsync, httpService, conjoined)

        if not valid then
            return warn("[Modifiable] m_dependencies suffered from internal code \"2\" (invalid path / http request)")
        end

        local decodedDepend = httpService:JSONDecode(depend)

        m_dependencies.loaded[identifier] = decodedDepend
    end

    return true
end

-- Returns whether the dependency is loaded
function m_dependencies.of(_: string): (boolean, any)
    local dependency = m_dependencies[_]

    return not not dependency, dependency
end

return m_dependencies