type function Read(value: type)
    if value:is("union") then
        local components = value:components()
        for i, v in components do
            components[i] = Read(v)
        end
        return types.unionof(unpack(components))
    elseif value:is("intersection") then
        for _, v in value:components() do
            if v:is("function") and not v:parameters().head then
                return Read(v)
            end
        end
    elseif value:is("function") then
        local returns = value:returns()
        return returns.head and returns.head[1] or returns.tail or types.singleton(nil)
    end

    return value
end

local function read<T>(value: T | () -> T): T
    return if type(value) == "function" then value() else value
end

return (read :: any) :: <T>(value: T) -> Read<T>
