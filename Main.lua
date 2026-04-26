-- [[ CONFIG ]] --
local CorrectKey = "OP_HUB_2026"
local Owners = {
    [12345678] = "YourName", -- REPLACE WITH YOUR ID
}

-- [[ 1. KEY SYSTEM ]] --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu'))()
local KeyWindow = Rayfield:CreateWindow({
    Name = "🔑 VOIDWARE | VERIFICATION",
    LoadingTitle = "Checking Key Status...",
})

local KeyTab = KeyWindow:CreateTab("Key System")
KeyTab:CreateInput({
   Name = "Enter Password",
   PlaceholderText = "OP_HUB_2026",
   Callback = function(Value)
      if Value == CorrectKey then
          Rayfield:Notify({Title = "SUCCESS", Content = "Key Verified. Loading Hub..."})
          task.wait(1)
          KeyWindow:Destroy() -- Closes the key screen
          
          -- [[ 2. START MAIN HUB ]] --
          local MainHub = loadstring(game:HttpGet('https://sirius.menu'))()
          local Window = MainHub:CreateWindow({
              Name = "🌌 VOIDWARE NUCLEAR | DELTA V4",
              Theme = "DarkBlue"
          })

          -- [[ 3. OWNER PANEL ]] --
          if Owners[game.Players.LocalPlayer.UserId] then
              local OwnerTab = Window:CreateTab("👑 OWNER (FE)")
              OwnerTab:CreateButton({
                  Name = "🚀 FE NUCLEAR MISSILE",
                  Callback = function()
                      -- Missile code here
                      print("Nuke Launched!")
                  end
              })
          end

          -- [[ 4. POWERS TAB ]] --
          local PowerTab = Window:CreateTab("⚡ Powers")
          PowerTab:CreateSlider({
              Name = "Void Speed", Min = 16, Max = 500, CurrentValue = 16,
              Callback = function(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v end
          })
          
          Rayfield:Notify({Title = "READY", Content = "Enjoy your powers."})
      else
          Rayfield:Notify({Title = "ERROR", Content = "Wrong Key!"})
      end
   end,
})
