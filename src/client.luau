local Remote = {}
Remote.__index = Remote

local CONTAINER_NAME = "_REMOTES"

function Remote.new(Tag: string)
	local self = setmetatable({}, Remote)

	self.RemoteTag = Tag

	local Event, Function = self:GetRemotes()

	self.Event = Event
	self.Function = Function

	return self
end

function Remote:Fire(argTbl: { any }?)
	local RemoteIns: RemoteEvent = self.Event
	local unpack_result = argTbl and table.unpack(argTbl)
	if unpack_result then
		RemoteIns:FireServer(table.unpack(argTbl))
	else
		RemoteIns:FireServer()
	end
end

function Remote:Fetch(argTbl: { any }?)
	local RemoteIns: RemoteFunction = self.Function
	local unpack_result = argTbl and table.unpack(argTbl)
	if unpack_result then
		return RemoteIns:InvokeServer(table.unpack(argTbl))
	else
		return RemoteIns:InvokeServer()
	end
end

function Remote:OnClientEvent(callback)
	local RemoteIns: RemoteEvent = self.Event

	RemoteIns.OnClientEvent:Connect(function(...)
		if typeof(callback) == "function" then
			callback(...)
		end
	end)
end

function Remote:GetFolder()
	local Folder = script.Parent:WaitForChild(CONTAINER_NAME, 60)

	if not Folder then
		warn(`[BOLT]: {CONTAINER_NAME} Not Found!`)
		return
	end

	return Folder
end

function Remote:GetRemotesFolder()
	local Folder: Folder = self:GetFolder()
	if not Folder then
		return
	end

	local Requested = Folder:WaitForChild(self.RemoteTag, 60)

	if not Requested then
		warn(`[BOLT]: Remotes Folder: {self.RemoteTag} Not Found`)
		return
	end

	return Requested
end

function Remote:GetRemotes()
	local Folder: Folder = self:GetRemotesFolder()

	if not Folder then
		return
	end

	local Event = Folder:WaitForChild("RemoteEvent", 60)
	local Function = Folder:WaitForChild("RemoteFunction", 60)

	if not Event and not Function then
		warn(`[BOLT]: RemoteEvent and RemoteFunction Instances Not Found in {self.RemoteTag} Remotes Folder`)
		return
	end

	return Event, Function
end

return Remote
