-- Core libs
import 'CoreLibs/animation'
import 'CoreLibs/animator'
import 'CoreLibs/crank'
import 'CoreLibs/frameTimer'
import 'CoreLibs/graphics'
import 'CoreLibs/keyboard'
import 'CoreLibs/object'
import 'CoreLibs/sprites'
import 'CoreLibs/timer'
import 'CoreLibs/ui'
-- Toybox-managed libraries
-- import 'toyboxes'
-- Common utils
import 'util/__init__'

local pd <const> = playdate
local gfx <const> = pd.graphics

-- ===============================================================================
-- Debug
-- ===============================================================================
-- Debug flag names
local kDebugFlagNames <const> = {}

-- DebugManager object
DEBUG_MANAGER = DebugManager(kDebugFlagNames)

-- --------------------------------------------------------------------------------
-- Uncomment to disable all debug flags
-- --------------------------------------------------------------------------------
-- DEBUG_MANAGER:disable()

-- --------------------------------------------------------------------------------
-- General Debug Options
-- --------------------------------------------------------------------------------
-- Verbose logging.
DEBUG_MANAGER:setFlag('verbose')

-- ===============================================================================
-- Delta Time
-- ===============================================================================
-- Will store time in seconds since the last frame
DELTA_TIME = 0

local function updateDeltaTime()
    DELTA_TIME = pd.getElapsedTime()
    pd.resetElapsedTime()
end

-- ===============================================================================
-- Scenes
-- ===============================================================================
-- Global enum of scenes
SCENES = {
    -- TODO: remove once real scenes are implemented:
    placeholder = PlaceholderScene,
}
-- Scene Manager
SCENE_MANAGER = SceneManager()
-- Load initial scene
SCENE_MANAGER:loadInitialScene(SCENES.placeholder)

-- ===============================================================================
-- Game Loop
-- ===============================================================================

function pd.update()
    updateDeltaTime()
    gfx.sprite.update()
    pd.timer.updateTimers()
    pd.frameTimer.updateTimers()
end
