type Action = {
    priority: number,
    callback: (Instance) -> ()
}

-- a callback can take a more specific class than Instance, e.g. TextBox
type Callback = ((Instance) -> ()) | ((any) -> ())

local ActionMT = table.freeze {}

local function is_action(v: any)
    return getmetatable(v) == ActionMT
end

local function action(callback: Callback, priority: number?): Action
    local a = {
        priority = priority or 1,
        callback = callback
    }

    setmetatable(a :: any, ActionMT)

    return table.freeze(a)
end

return function()
    return action, is_action
end
