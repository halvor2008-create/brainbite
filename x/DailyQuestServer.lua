
local P=game:GetService("Players") local DS=game:GetService("DataStoreService")
local ok,st=pcall(function() return DS:GetDataStore("Daily_v1") end)
local function cur(p) local ls=p:FindFirstChild("leaderstats") if not ls then return end local fb,stg for _,v in ipairs(ls:GetChildren()) do if v:IsA("IntValue") or v:IsA("NumberValue") then local n=v.Name:lower() if n:find("cash") or n:find("coin") or n:find("money") or n:find("gold") or n:find("gem") or n:find("%$") then return v,false end if n:find("stage") then stg=v elseif not fb and not (n:find("rebirth") or n:find("rescue") or n:find("level") or n:find("wave") or n:find("depth") or n:find("iq")) then fb=v end end end if fb then return fb,false end return stg,true end
local function today() return math.floor(os.time()/86400) end
local data={}
local function save(p) local d=data[p] if ok and d then pcall(function() st:SetAsync(p.UserId,d) end) end end
local function lbl(par,y,h,txt,col,sz) local t=Instance.new("TextLabel") t.BackgroundTransparency=1 t.Size=UDim2.new(1,-16,0,h) t.Position=UDim2.new(0,8,0,y) t.Font=Enum.Font.GothamBold t.TextColor3=col or Color3.new(1,1,1) t.TextXAlignment=Enum.TextXAlignment.Left t.TextScaled=true t.Text=txt t.Parent=par return t end
P.PlayerAdded:Connect(function(p)
 local d
 if ok then local s2,v=pcall(function() return st:GetAsync(p.UserId) end) if s2 and type(v)=="table" then d=v end end
 d=d or {day=0,streak=0}
 local t=today() local newDay=false
 if d.day~=t then d.streak=(d.day==t-1) and (d.streak or 0)+1 or 1 d.day=t d.q={0,0,0} d.done={false,false,false} newDay=true end
 d.q=d.q or {0,0,0} d.done=d.done or {false,false,false} data[p]=d
 local g=Instance.new("ScreenGui") g.Name="DailyQuests" g.ResetOnSpawn=false
 local btn=Instance.new("TextButton") btn.Size=UDim2.new(0,150,0,34) btn.Position=UDim2.new(0,10,0.32,-40) btn.BackgroundColor3=Color3.fromRGB(255,140,0) btn.Font=Enum.Font.GothamBlack btn.TextScaled=true btn.TextColor3=Color3.new(1,1,1) btn.Text="📋 QUESTS" btn.Parent=g Instance.new("UICorner",btn)
 local f=Instance.new("Frame") f.Size=UDim2.new(0,240,0,160) f.Position=UDim2.new(0,10,0.32,0) f.BackgroundColor3=Color3.fromRGB(20,20,35) f.BackgroundTransparency=0.1 f.Parent=g Instance.new("UICorner",f)
 local sk=Instance.new("UIStroke",f) sk.Color=Color3.fromRGB(255,140,0) sk.Thickness=2
 local head=lbl(f,6,28,"",Color3.fromRGB(255,190,60))
 local rows={lbl(f,42,32,""),lbl(f,80,32,""),lbl(f,118,32,"")}
 btn.MouseButton1Click:Connect(function() f.Visible=not f.Visible end)
 g.Parent=p:WaitForChild("PlayerGui")
 local v,isStage
 for i=1,40 do v,isStage=cur(p) if v then break end task.wait(0.5) end
 local goal1=isStage and 5 or 500
 local names={isStage and ("Climb "..goal1.." stages") or ("Earn "..goal1),"Play 10 min","Play 25 min"}
 local goals={goal1,600,1500}
 local function reward(mult) if v and not isStage then local r=math.max(100,math.floor(v.Value*0.05))*mult v.Value=v.Value+r return " +"..r end return "" end
 local function draw() head.Text="🔥 Streak: "..d.streak.." days" for i=1,3 do rows[i].Text=(d.done[i] and "✅ " or "⬜ ")..names[i].."  "..math.min(math.floor(d.q[i]),goals[i]).."/"..goals[i] rows[i].TextColor3=d.done[i] and Color3.fromRGB(120,255,120) or Color3.new(1,1,1) end end
 if newDay and v and not isStage then local r=reward(math.min(d.streak,7)) head.Text="🔥 Day "..d.streak.." streak!"..r task.wait(4) end
 draw()
 local last=v and v.Value or 0
 while p.Parent do task.wait(5)
  if v and v.Parent then local gain=v.Value-last if gain>0 and gain<1e12 then d.q[1]=d.q[1]+gain end last=v.Value end
  d.q[2]=d.q[2]+5 d.q[3]=d.q[3]+5
  for i=1,3 do if not d.done[i] and d.q[i]>=goals[i] then d.done[i]=true local r=reward(i) if v then last=v.Value end rows[i].Text="🎉 DONE!"..r task.wait(2) end end
  if today()~=d.day then d.day=today() d.streak=d.streak+1 d.q={0,0,0} d.done={false,false,false} end
  draw()
  if math.floor(d.q[2])%60==0 then save(p) end
 end
end)
P.PlayerRemoving:Connect(function(p) save(p) data[p]=nil end)
game:BindToClose(function() for p in pairs(data) do save(p) end end)
