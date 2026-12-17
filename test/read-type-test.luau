local vide = require "../src/"

local read = vide.read
local source = vide.source

local name = source(nil :: string?)
local count = source(0)
local prop = (nil :: any) :: number | () -> number
local optional_prop = (nil :: any) :: (number | () -> number)?

local _: string? = read(name)
local _: number = read(count)
local _: boolean = read(function() return true end)
local _: number = read(vide.derive(function() return count() end))
local _: number = read(1)
local _: number = read(prop)
local _: number? = read(optional_prop)
local _: { number } = read({ 1 })
local _: boolean = read(count) -- should error
local _: string = read(name) -- should error
