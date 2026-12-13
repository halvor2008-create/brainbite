local P=game:GetService("Players") local AES=game:GetService("AvatarEditorService")
local RNG=Random.new() local PFS=game:GetService("PathfindingService") local Chat=game:GetService("Chat")
local nm=(game.Name.." "):lower()
pcall(function() nm=nm..game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name:lower() end)
local roles={"Explorer","Builder","Traveler","Helper"}
if nm:find("fish") or nm:find("reel") then roles={"Fisher","Angler","Sailor"} elseif nm:find("pizza") then roles={"Chef","Baker","Waiter"}
elseif nm:find("mine") or nm:find("dig") then roles={"Miner","Digger","Geologist"} elseif nm:find("garden") then roles={"Gardener","Farmer","Florist"}
elseif nm:find("castle") then roles={"Knight","Archer","Guard"} elseif nm:find("pet") then roles={"Trainer","Breeder","Keeper"}
elseif nm:find("office") then roles={"Clerk","Manager","Intern"} elseif nm:find("lab") or nm:find("genius") then roles={"Scientist","Inventor","Engineer"}
elseif nm:find("disaster") or nm:find("strand") or nm:find("island") then roles={"Survivor","Ranger","Scout"} elseif nm:find("home") or nm:find("town") or nm:find("city") then roles={"Neighbor","Shopkeeper","Citizen"}
elseif nm:find("mansion") or nm:find("chaos") then roles={"Butler","Maid","Guest"} elseif nm:find("rainbow") or nm:find("obby") then roles={"Climber","Jumper","Racer"} end
local first={"Mia","Leo","Ava","Noah","Zoe","Max","Lily","Sam","Nora","Eli","Ivy","Finn","Ruby","Kai","Emma","Oscar","Luna","Theo"}
local talk={"Hi there!","Nice day, huh?","Have you tried the daily quests?","I love this place!","Watch out for the 2X event!","Good luck!","Did you see the leaderboard?","Wanna race? Just kidding!"}
if nm:find("fish") or nm:find("reel") then talk={"The fish are biting today!","I heard a legendary fish lives out there...","Try fishing at sunset!","My rod almost snapped!"} elseif nm:find("pizza") then talk={"Pizza's almost ready!","Extra cheese, coming up!","Upgrade your ovens!","Customers love pepperoni!"}
elseif nm:find("mine") or nm:find("dig") then talk={"I found a crystal down there!","It gets hot near the lava...","Dig deeper for better gems!","Mind the rocks!"} elseif nm:find("garden") then talk={"My tomatoes are huge this year!","Water your plants often!","Rare seeds sell for a lot!","Look at these flowers!"}
elseif nm:find("castle") then talk={"Defend the walls!","The next wave is coming!","Upgrade the towers!","For the kingdom!"} elseif nm:find("pet") then talk={"Have you hatched a legendary yet?","My pet just evolved!","Eggs are cheaper today!","So cute!"}
elseif nm:find("mansion") or nm:find("chaos") then talk={"Don't open door 13...","Did you hear that noise?","The butler knows a secret.","Find the exit, quick!"} elseif nm:find("rainbow") or nm:find("obby") then talk={"Almost at the top!","Careful on the purple stage!","Don't look down!","You can do it!"} end
local function say(m,txt) local h=m:FindFirstChild("Head") if h then pcall(function() Chat:Chat(h,txt,Enum.ChatColor.White) end) end end
local function walkTo(hum,root,tgt)
 local path=PFS:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true})
 local ok=pcall(function() path:ComputeAsync(root.Position,tgt) end)
 if ok and path.Status==Enum.PathStatus.Success then
  for _,wp in ipairs(path:GetWaypoints()) do if wp.Action==Enum.PathWaypointAction.Jump then hum.Jump=true end hum:MoveTo(wp.Position) local r=hum.MoveToFinished:Wait() if not r then hum.Jump=true end end
 else hum:MoveTo(tgt) hum.MoveToFinished:Wait() end
end
local pools={}
local function fill(t,key)
 local ok,pages=pcall(function() local p=CatalogSearchParams.new() p.AssetTypes={t} p.SortType=Enum.CatalogSortType.MostFavorited p.IncludeOffSaleItems=false return AES:SearchCatalog(p) end)
 pools[key]={} if ok and pages then local ok2,items=pcall(function() return pages:GetCurrentPage() end) if ok2 then for _,it in ipairs(items) do if it.ItemType=="Asset" and it.Id then table.insert(pools[key],it.Id) end end end end
end
for k,t in pairs({Shirt=Enum.AvatarAssetType.Shirt,Pants=Enum.AvatarAssetType.Pants,Hair=Enum.AvatarAssetType.HairAccessory,Hat=Enum.AvatarAssetType.Hat,Face=Enum.AvatarAssetType.FaceAccessory}) do fill(t,k) end
local function pick(k) local l=pools[k] if l and #l>0 then return l[RNG:NextInteger(1,#l)] end end
local skins={Color3.fromRGB(255,224,189),Color3.fromRGB(234,192,134),Color3.fromRGB(198,134,66),Color3.fromRGB(141,85,36),Color3.fromRGB(92,56,32),Color3.fromRGB(255,205,148)}
local tops={Color3.fromRGB(220,60,60),Color3.fromRGB(60,120,220),Color3.fromRGB(60,180,90),Color3.fromRGB(240,190,40),Color3.fromRGB(150,80,200),Color3.fromRGB(40,40,50),Color3.fromRGB(240,240,240)}
local function desc()
 local d=Instance.new("HumanoidDescription") local c=skins[RNG:NextInteger(1,#skins)]
 d.HeadColor=c d.LeftArmColor=c d.RightArmColor=c
 d.TorsoColor=tops[RNG:NextInteger(1,#tops)] local lc=tops[RNG:NextInteger(1,#tops)] d.LeftLegColor=lc d.RightLegColor=lc
 d.Shirt=pick("Shirt") or 0 d.Pants=pick("Pants") or 0
 local h=pick("Hair") if h then d.HairAccessory=tostring(h) end
 if RNG:NextNumber()<0.5 then d.HatAccessory=tostring(pick("Hat") or "") end if RNG:NextNumber()<0.3 then d.FaceAccessory=tostring(pick("Face") or "") end
 d.HeightScale=RNG:NextNumber(0.9,1.05) d.WidthScale=RNG:NextNumber(0.9,1.05)
 return d
end
local A={walk="rbxassetid://507777826",idle="rbxassetid://507766388",wave="rbxassetid://507770239",cheer="rbxassetid://507770677"}
local sp=workspace:FindFirstChildWhichIsA("SpawnLocation",true) local center=sp and sp.Position or Vector3.new(0,5,0)
local folder=workspace:FindFirstChild("LifeNPCs") or Instance.new("Folder") folder.Name="LifeNPCs" folder.Parent=workspace
local npcs={}
local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude rp.FilterDescendantsInstances={folder}
local function ground(pos) local r=workspace:Raycast(pos+Vector3.new(0,60,0),Vector3.new(0,-200,0),rp) return r and r.Position end
local function spawnOne()
 local ok,m=pcall(function() return P:CreateHumanoidModelFromDescription(desc(),Enum.HumanoidRigType.R15) end)
 if not ok or not m then warn("NPC fail",m) return end
 local nameTxt=roles[RNG:NextInteger(1,#roles)].." "..first[RNG:NextInteger(1,#first)]
 m.Name=nameTxt local hum=m:FindFirstChildOfClass("Humanoid") hum.DisplayName=nameTxt hum.WalkSpeed=RNG:NextNumber(8,13) hum.NameDisplayDistance=40
 local g=ground(center+Vector3.new(RNG:NextNumber(-30,30),0,RNG:NextNumber(-30,30))) or center
 m:PivotTo(CFrame.new(g+Vector3.new(0,4,0))) m.Parent=folder
 local an=hum:FindFirstChildOfClass("Animator") or Instance.new("Animator",hum)
 local tr={} for k,id in pairs(A) do local a=Instance.new("Animation") a.AnimationId=id local ok2,t=pcall(function() return an:LoadAnimation(a) end) if ok2 then tr[k]=t end end
 hum.Running:Connect(function(v) if v>0.5 then if tr.idle then tr.idle:Stop() end if tr.walk and not tr.walk.IsPlaying then tr.walk:Play() end else if tr.walk then tr.walk:Stop() end if tr.idle and not tr.idle.IsPlaying then tr.idle:Play() end end end)
 if tr.idle then tr.idle:Play() end
 local rec={m=m,alive=true} table.insert(npcs,rec)
 task.spawn(function()
  while rec.alive and m.Parent do
   local root=m:FindFirstChild("HumanoidRootPart") if not root then break end
   local near for _,pl in ipairs(P:GetPlayers()) do local c=pl.Character local r=c and c:FindFirstChild("HumanoidRootPart") if r and (r.Position-root.Position).Magnitude<12 then near=r end end
   if near and RNG:NextNumber()<0.6 then
    hum:MoveTo(root.Position) root.CFrame=CFrame.lookAt(root.Position,Vector3.new(near.Position.X,root.Position.Y,near.Position.Z))
    if tr.wave and RNG:NextNumber()<0.5 then tr.wave:Play() end if RNG:NextNumber()<0.5 then say(m,talk[RNG:NextInteger(1,#talk)]) end task.wait(RNG:NextNumber(2,4))
   else
    local r=RNG:NextNumber()
    if r<0.65 then local tgt=ground(center+Vector3.new(RNG:NextNumber(-70,70),0,RNG:NextNumber(-70,70))) if tgt then walkTo(hum,root,tgt) end
    elseif r<0.75 then hum.Jump=true task.wait(1)
    elseif r<0.85 and tr.cheer then tr.cheer:Play() if RNG:NextNumber()<0.3 then say(m,talk[RNG:NextInteger(1,#talk)]) end task.wait(3)
    else task.wait(RNG:NextNumber(3,7)) end
   end
   task.wait(RNG:NextNumber(0.5,2))
  end
 end)
end
local function target() return math.clamp(8-#P:GetPlayers()*2,3,8) end
while true do
 for i=#npcs,1,-1 do if not npcs[i].m.Parent then table.remove(npcs,i) end end
 if #npcs<target() then spawnOne() elseif #npcs>target() then local r=table.remove(npcs) r.alive=false r.m:Destroy() end
 task.wait(3)
end
