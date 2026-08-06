local Remote = {}
Remote.__index = Remote

local CONTAINER = "_REMOTES"

function Remote.new(tag)
	local self = setmetatable({}, Remote)

	local folder = script.Parent:WaitForChild(CONTAINER)
	local remoteFolder = folder:WaitForChild(tag)

	self.Event = remoteFolder:WaitForChild("RemoteEvent")
	self.Function = remoteFolder:WaitForChild("RemoteFunction")

	return self
end

function Remote:Fire(...)
	self.Event:FireServer(...)
end

function Remote:Fetch(...)
	return self.Function:InvokeServer(...)
end

function Remote:OnClientEvent(callback)
	return self.Event.OnClientEvent:Connect(callback)
end

return Remote
