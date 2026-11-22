local RunService = game:GetService("RunService")

local Timer = {}
Timer.__index = Timer

function Timer.new(duration, callback, config)
	local self = setmetatable({}, Timer)
	self.duration = duration
	self.callback = callback
	self.loop = (config and config.loop) or false
	self.autoStart = (config and config.autoStart) ~= false
	self._elapsed = 0
	self._running = false
	self._connection = nil
	self._completed = false
	if self.autoStart then
		self:start()
	end
	return self
end

function Timer:start()
	if self._running then return end
	self._running = true
	self._elapsed = 0
	self._completed = false
	self._connection = RunService.Heartbeat:Connect(function(dt)
		if not self._running then return end
		self._elapsed += dt
		if self._elapsed >= self.duration then
			self._elapsed = 0
			if self.callback then
				self.callback()
			end
			if not self.loop then
				self:stop()
				self._completed = true
			end
		end
	end)
end

function Timer:stop()
	self._running = false
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
end

function Timer:pause()
	self._running = false
end

function Timer:resume()
	if not self._connection then
		self:start()
	else
		self._running = true
	end
end

function Timer:reset()
	self._elapsed = 0
	self._completed = false
end

function Timer:restart()
	self:stop()
	self:start()
end

function Timer:getElapsed()
	return self._elapsed
end

function Timer:getRemaining()
	return math.max(0, self.duration - self._elapsed)
end

function Timer:isRunning()
	return self._running
end

function Timer:isCompleted()
	return self._completed
end

function Timer:destroy()
	self:stop()
	self.callback = nil
end

return Timer
