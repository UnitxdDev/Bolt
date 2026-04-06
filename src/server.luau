local Remote = {}
Remote.__index = Remote

local CONTAINER_NAME = "_REMOTES"

function Remote.new(Tag: string)
	assert(DoesTagExist(Tag), `Remote With Tag: {Tag} Already Exists!`)
	local self = setmetatable({}, Remote)

	self.RemoteTag = Tag

	local Event, Function = self:GetRemotes()

	self.Event = Event
	self.Function = Function

	return self
end

function Remote:GetFolder()
	local Folder = script.Parent:FindFirstChild(CONTAINER_NAME)
	if not Folder then
		local new = Instance.new("Folder")
		new.Parent = script.Parent
		new.Name = CONTAINER_NAME
		return new
	end
	return Folder
end

function DoesTagExist(Tag: string)
	local Folder = Remote:GetFolder():FindFirstChild(Tag)
	if Tag then
		return true
	else
		return false
	end
end

function Remote:GetRemotesFolder()
	local Folder: Folder = self:GetFolder():FindFirstChild(self.RemoteTag)
	if not Folder then
		local new = Instance.new("Folder")
		new.Parent = self:GetFolder()
		new.Name = self.RemoteTag
		return new
	end
	return Folder
end

function Remote:GetRemotes()
	local Folder: Folder = self:GetRemotesFolder()
	local Event = Folder:FindFirstChildWhichIsA("RemoteEvent")
	local Function = Folder:FindFirstChildWhichIsA("RemoteFunction")

	if not Event and not Function then
		local RemoteEvnt = Instance.new("RemoteEvent")
		RemoteEvnt.Parent = Folder

		local RemoteFunc = Instance.new("RemoteFunction")
		RemoteFunc.Parent = Folder

		return RemoteEvnt, RemoteFunc
	end

	return Event, Function
end

function Remote:FireClient(plr: Player, argTbl: { any }?)
	local RemoteIns: RemoteEvent = self.Event
	local unpack_result = argTbl and table.unpack(argTbl)
	if unpack_result then
		RemoteIns:FireClient(plr, table.unpack(argTbl))
	else
		RemoteIns:FireClient(plr)
	end
end

function Remote:FireAll(argTbl: { any }?)
	local RemoteIns: RemoteEvent = self.Event
	local unpack_result = argTbl and table.unpack(argTbl)
	if unpack_result then
		RemoteIns:FireAllClients(table.unpack(argTbl))
	else
		RemoteIns:FireAllClients()
	end
end

function Remote:OnServerEvent(callback)
	local RemoteIns: RemoteEvent = self.Event

	RemoteIns.OnServerEvent:Connect(function(plr, ...)
		if typeof(callback) == "function" then
			callback(plr, ...)
		end
	end)
end

function Remote:OnServerInvoke(callback)
	local RemoteIns: RemoteFunction = self.Function

	RemoteIns.OnServerInvoke = function(plr, ...)
		if typeof(callback) == "function" then
			return callback(plr, ...)
		end
	end
end

return Remote
