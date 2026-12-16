-- nog niet gemaakt maar dit gaat alle kleuren pakken via een andere script
local Colors = require("colors")

local Car = {}
Car.__index = Car


Car.WIDTH = 42
Car.HEIGHT = 74
Car.LANE_COUNT = 3
Car.LANE_WIDTH = 100
Car.GRASS_WIDTH = 30  

-- auto bewegen
function Car.laneToX(laneNumber)
  local lanesToSkip = laneNumber - 1
  return Car.GRASS_WIDTH + Car.LANE_WIDTH * lanesToSkip + Car.LANE_WIDTH / 2
end
-- de object zelf gaan maken waar alle andere code naar reference geven
function Car.new(laneNumber, y, bodyColorHex, hasRacingStripe)
  local self = setmetatable({}, Car)
  self.laneNumber = laneNumber
  self.xvalue = Car.laneToX(laneNumber)
  self.yvalue = y
  self.bodyColorHex = bodyColorHex
  self.hasRacingStripe = hasRacingStripe or false
  return self
end

function Car:changeLane(direction)
  local newLane = self.laneNumber + direction
  self.laneNumber = math.max(1, math.min(Car.LANE_COUNT, newLane))
end

-- delta time is runservice.heartbeat (elke frame de tijd er tussen)
function Car:update(deltaTime)
  local targetX = Car.laneToX(self.laneNumber)
  local slideAmount = math.min(1, deltaTime * 18)
  self.xvalue = self.xvalue + (targetX - self.xvalue) * slideAmount
end

-- kijken of de auto echt iets raakt, othercar word gegeven via een andere script die wil weten of de auto geraakt is of niet
function Car:collidesWith(otherCar)
  local horizontalGap = math.abs(self.xvalue - otherCar.xvalue)
  local verticalGap = math.abs(self.yvalue - otherCar.yvalue)
  return horizontalGap < Car.WIDTH - 6 and verticalGap < Car.HEIGHT - 10
end
-- de auto zetten op het scherm via love nog nie klaar
function Car:draw()

end

return Car