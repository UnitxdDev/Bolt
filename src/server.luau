local Remote = {}
Remote.__index = Remote

local CONTAINER = "_REMOTES"

function Remote.new(tag)
	local self = setmetatable({}, Remote)

	self.Tag = tag

	local folder = script.Parent:FindFirstChild(CONTAINER) or Instance.new("Folder")
	folder.Name = CONTAINER
	folder.Parent = script.Parent

	local remoteFolder = folder:FindFirstChild(tag) or Instance.new("Folder")
	remoteFolder.Name = tag
	remoteFolder.Parent = folder

	self.Event = remoteFolder:FindFirstChild("RemoteEvent") or Instance.new("RemoteEvent")
	self.Event.Name = "RemoteEvent"
	self.Event.Parent = remoteFolder

	self.Function = remoteFolder:FindFirstChild("RemoteFunction") or Instance.new("RemoteFunction")
	self.Function.Name = "RemoteFunction"
	self.Function.Parent = remoteFolder

	return self
end

function Remote:FireClient(player, ...)
	self.Event:FireClient(player, ...)
end

function Remote:FireAll(...)
	self.Event:FireAllClients(...)
end

function Remote:OnServerEvent(callback)
	return self.Event.OnServerEvent:Connect(callback)
end

function Remote:OnServerInvoke(callback)
	self.Function.OnServerInvoke = callback
end

return Remote
