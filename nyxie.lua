-- NYXIE / visual settings for your own Roblox Studio experience.
-- Place in StarterPlayer > StarterPlayerScripts as a LocalScript.
local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local RunService = game:GetService('RunService')
local Lighting = game:GetService('Lighting')
local StarterGui = game:GetService('StarterGui')
local UserInputService = game:GetService('UserInputService')
local player = Players.LocalPlayer
local pg = player:WaitForChild('PlayerGui')
local function new(class, parent, props)
 local o = Instance.new(class)
 for k,v in pairs(props or {}) do o[k]=v end
 o.Parent=parent
 return o
end
local function c(r,g,b) return Color3.fromRGB(r,g,b) end
local function round(o,n) new('UICorner',o,{CornerRadius=UDim.new(0,n)}) end
local function stroke(o,color,alpha) return new('UIStroke',o,{Color=color,Transparency=alpha,Thickness=1}) end
local function tween(o,t,props) local a=TweenService:Create(o,TweenInfo.new(t,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),props); a:Play(); return a end
local function label(p,s,size,pos,sz,col,font)
 return new('TextLabel',p,{BackgroundTransparency=1,Text=s,TextSize=size,Position=pos,Size=sz,TextColor3=col or c(235,240,255),Font=font or Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left})
end
local function button(p,s,pos,sz)
 local b=new('TextButton',p,{Position=pos,Size=sz,BackgroundColor3=c(32,38,56),BackgroundTransparency=.15,Text=s,TextColor3=c(235,240,255),TextSize=13,Font=Enum.Font.GothamMedium,AutoButtonColor=false}); round(b,11); return b
end
local gui=new('ScreenGui',pg,{Name='NyxieVisualSettings',ResetOnSpawn=false,DisplayOrder=12,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
local accent=c(153,132,255)
local themes={Aurora=c(153,132,255),Ocean=c(80,205,255),Rose=c(255,111,166),Mint=c(85,230,181),Mono=c(210,220,235)}
local themeTargets={}
local function themed(o,prop) table.insert(themeTargets,{o,prop}); o[prop]=accent end
local panel=new('Frame',gui,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(.90,0,.84,0),BackgroundColor3=c(15,18,29),BackgroundTransparency=.06,ClipsDescendants=true,ZIndex=3}); round(panel,21)
new('UISizeConstraint',panel,{MaxSize=Vector2.new(570,440)})
local border=stroke(panel,accent,.35); themed(border,'Color')
new('UIGradient',panel,{Color=ColorSequence.new(c(255,255,255),c(125,135,180)),Rotation=115})
local head=new('Frame',panel,{Size=UDim2.new(1,0,0,68),BackgroundTransparency=1,Active=true})
local logo=new('Frame',head,{Position=UDim2.fromOffset(15,15),Size=UDim2.fromOffset(35,35),BackgroundColor3=accent}); round(logo,12); themed(logo,'BackgroundColor3')
local mark=label(logo,'N',20,UDim2.fromScale(0,0),UDim2.fromScale(1,1),c(17,19,30),Enum.Font.GothamBold); mark.TextXAlignment=Enum.TextXAlignment.Center
label(head,'NYXIE',21,UDim2.fromOffset(61,11),UDim2.new(1,-155,0,25),nil,Enum.Font.GothamBold)
label(head,'VISUAL SUITE   /   01',10,UDim2.fromOffset(62,37),UDim2.new(1,-155,0,17),c(158,170,200))
local close=button(head,'–',UDim2.new(1,-51,0,15),UDim2.fromOffset(36,35)); close.TextSize=22
local tabs=new('Frame',panel,{Position=UDim2.fromOffset(12,65),Size=UDim2.new(1,-24,0,35),BackgroundTransparency=1})
new('UIListLayout',tabs,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder})
local scroll=new('ScrollingFrame',panel,{Position=UDim2.fromOffset(12,110),Size=UDim2.new(1,-24,1,-144),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=accent,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollingDirection=Enum.ScrollingDirection.Y}); themed(scroll,'ScrollBarImageColor3')
local layout=new('UIListLayout',scroll,{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder})
local footer=label(panel,'LOCAL VISUALS  /  MADE BY NYXIE',10,UDim2.new(0,15,1,-28),UDim2.new(1,-30,0,20),c(155,165,190))
local launcher=button(gui,'N',UDim2.new(0,12,.5,-22),UDim2.fromOffset(44,44)); launcher.TextSize=22; launcher.ZIndex=3; launcher.Visible=false; themed(launcher,'BackgroundColor3'); launcher.TextColor3=c(18,20,30)
local scale=new('UIScale',panel,{Scale=1})
local function show(open)
 if open then launcher.Visible=false; panel.Visible=true; scale.Scale=.94; tween(scale,.22,{Scale=1})
 else panel.Visible=false; launcher.Visible=true end
end
close.Activated:Connect(function() show(false) end); launcher.Activated:Connect(function() show(true) end)
local dragging,start,original,dragInput
head.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragging=true; start=i.Position; original=panel.Position; dragInput=i; i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragging=false end end) end end)
UserInputService.InputChanged:Connect(function(i) if dragging and (i==dragInput or i.UserInputType==Enum.UserInputType.MouseMovement) then local d=i.Position-start; local cam=workspace.CurrentCamera; local v=cam and cam.ViewportSize or Vector2.new(800,600); local half=panel.AbsoluteSize/2; local x=math.clamp(original.X.Scale*v.X+original.X.Offset+d.X,math.min(half.X,v.X/2),math.max(v.X-half.X,v.X/2)); local y=math.clamp(original.Y.Scale*v.Y+original.Y.Offset+d.Y,math.min(half.Y,v.Y/2),math.max(v.Y-half.Y,v.Y/2)); panel.Position=UDim2.fromOffset(x,y) end end)
local bloom=new('BloomEffect',Lighting,{Name='NyxieBloom',Enabled=false,Intensity=.4,Size=20,Threshold=1.2})
local color=new('ColorCorrectionEffect',Lighting,{Name='NyxieColor',Enabled=false})
local blur=new('BlurEffect',Lighting,{Name='NyxieBlur',Enabled=false,Size=3})
local hud=new('Frame',gui,{Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(160,88),BackgroundColor3=c(15,18,29),BackgroundTransparency=.20,Visible=false,ZIndex=2}); round(hud,13); themed(stroke(hud,accent,.45),'Color')
local hudName=label(hud,'NYXIE',13,UDim2.fromOffset(10,6),UDim2.new(1,-20,0,18),accent,Enum.Font.GothamBold); themed(hudName,'TextColor3')
local stats=label(hud,'',12,UDim2.fromOffset(10,26),UDim2.new(1,-20,1,-30),c(224,232,249)); stats.TextYAlignment=Enum.TextYAlignment.Top
local cross=new('Frame',gui,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromOffset(5,5),Visible=false,BackgroundColor3=accent,ZIndex=2}); round(cross,3); themed(cross,'BackgroundColor3')
local vignette=new('Frame',gui,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=1})
for _,side in ipairs({0,1}) do local f=new('Frame',vignette,{Size=UDim2.new(1,0,.13,0),Position=UDim2.fromScale(0,side==0 and 0 or .87),BackgroundColor3=c(0,0,0),BorderSizePixel=0}); new('UIGradient',f,{Rotation=90,Transparency=NumberSequence.new(side==0 and .35 or 1,side==0 and 1 or .35)}) end
local s={Bloom=false,SoftBlur=false,Vignette=false,Dot=false,HUD=false,FPS=true,Speed=true,Clock=true,Streamer=false,HideChat=false,HideList=false,Tint='Original',Theme='Aurora',Opacity=94,FOV=70}
local initialFOV=workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70; s.FOV=initialFOV
local coreDefaults={}
for _,k in ipairs({Enum.CoreGuiType.Chat,Enum.CoreGuiType.PlayerList}) do local ok,v=pcall(function() return StarterGui:GetCoreGuiEnabled(k) end); if ok then coreDefaults[k]=v end end
local function core(k,hide) pcall(function() if hide then StarterGui:SetCoreGuiEnabled(k,false) elseif coreDefaults[k]~=nil then StarterGui:SetCoreGuiEnabled(k,coreDefaults[k]) end end) end
local function apply()
 bloom.Enabled=s.Bloom; blur.Enabled=s.SoftBlur; vignette.Visible=s.Vignette; cross.Visible=s.Dot; hud.Visible=s.HUD
 hudName.Text=s.Streamer and 'STREAMER / NYXIE' or 'NYXIE / '..player.DisplayName
 hudName.TextTruncate=Enum.TextTruncate.AtEnd
 core(Enum.CoreGuiType.Chat,s.HideChat or s.Streamer); core(Enum.CoreGuiType.PlayerList,s.HideList or s.Streamer)
 color.Enabled=s.Tint~='Original'; color.TintColor=c(255,255,255); color.Saturation=0; color.Contrast=0; color.Brightness=0
 if s.Tint=='Cinema' then color.TintColor=c(207,225,255); color.Contrast=.12; color.Saturation=-.18
 elseif s.Tint=='Warm' then color.TintColor=c(255,223,191); color.Saturation=.12
 elseif s.Tint=='Noir' then color.Saturation=-1; color.Contrast=.15
 elseif s.Tint=='Pastel' then color.TintColor=c(245,226,255); color.Saturation=-.18; color.Brightness=.04 end
 panel.BackgroundTransparency=1-s.Opacity/100
 accent=themes[s.Theme]; for _,v in ipairs(themeTargets) do if v[1].Parent then v[1][v[2]]=accent end end
end
local function updateFOV() if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=s.FOV end end
local total,frames=0,0
local connection=RunService.RenderStepped:Connect(function(dt)
 total+=dt; frames+=1; if total<.3 then return end
 local fps=math.floor(frames/total+.5); total=0; frames=0
 if not s.HUD then return end
 local char=player.Character; local root=char and char:FindFirstChild('HumanoidRootPart'); local velocity=root and root.AssemblyLinearVelocity or Vector3.zero
 local lines={}; if s.FPS then table.insert(lines,'FPS   '..fps) end; if s.Speed then table.insert(lines,string.format('SPEED   %.1f',Vector3.new(velocity.X,0,velocity.Z).Magnitude)) end; if s.Clock then table.insert(lines,os.date('%H:%M:%S')) end; stats.Text=table.concat(lines,'\n')
end)
local current='Visuals'; local tabButtons={}
local function row(title,desc)
 local r=new('Frame',scroll,{Size=UDim2.new(1,-5,0,52),BackgroundColor3=c(34,40,58),BackgroundTransparency=.3}); round(r,12)
 label(r,title,13,UDim2.fromOffset(12,6),UDim2.new(1,-95,0,18),nil,Enum.Font.GothamMedium)
 local d=label(r,desc,10,UDim2.fromOffset(12,25),UDim2.new(1,-95,0,18),c(159,171,199)); d.TextTruncate=Enum.TextTruncate.AtEnd; return r
end
local function toggle(key,title,desc)
 local r=row(title,desc); local b=button(r,'',UDim2.new(1,-57,.5,-12),UDim2.fromOffset(45,24)); round(b,12)
 local dot=new('Frame',b,{Size=UDim2.fromOffset(18,18),BackgroundColor3=c(246,247,255)}); round(dot,9)
 local function paint(animate) local p=UDim2.fromOffset(s[key] and 24 or 3,3); local bg=s[key] and accent or c(67,74,95); if animate then tween(dot,.18,{Position=p}); tween(b,.18,{BackgroundColor3=bg}) else dot.Position=p; b.BackgroundColor3=bg end end
 paint(false); b.Activated:Connect(function() s[key]=not s[key]; apply(); paint(true) end)
end
local function cycle(key,title,desc,options)
 local r=row(title,desc); local b=button(r,tostring(s[key]),UDim2.new(1,-91,.5,-15),UDim2.fromOffset(80,30)); b.TextSize=11
 b.Activated:Connect(function() local i=table.find(options,s[key]) or 0; s[key]=options[i%#options+1]; b.Text=tostring(s[key]); apply(); if key=='FOV' then updateFOV() end end)
end
local function rebuild()
 for _,o in ipairs(scroll:GetChildren()) do if o~=layout then o:Destroy() end end; scroll.CanvasPosition=Vector2.zero
 for k,b in pairs(tabButtons) do b.BackgroundColor3=k==current and accent or c(32,38,56); b.TextColor3=k==current and c(17,19,30) or c(235,240,255) end
 if current=='Visuals' then
 toggle('Bloom','Bloom','Soft highlights'); toggle('SoftBlur','Soft focus','Subtle camera blur'); toggle('Vignette','Cinematic edges','Dark top and bottom'); toggle('Dot','Center dot','Minimal camera marker'); cycle('Tint','Color grade','Tap to change palette',{'Original','Cinema','Warm','Noir','Pastel'}); cycle('FOV','Field of view','Camera framing',{60,70,80,90,100})
 elseif current=='HUD' then toggle('HUD','Overlay','Compact live statistics'); toggle('FPS','Frame rate','Frames per second'); toggle('Speed','Speed','Horizontal speed in studs/s'); toggle('Clock','Clock','Local time')
 elseif current=='Privacy' then toggle('Streamer','Streamer mode','Generic HUD name and default UI privacy'); toggle('HideChat','Hide chat','Default Roblox chat only'); toggle('HideList','Hide player list','Default Roblox player list only')
 else cycle('Theme','Accent theme','Tap to switch colors',{'Aurora','Ocean','Rose','Mint','Mono'}); cycle('Opacity','Glass opacity','Panel transparency',{94,85,75,65}); local r=row('Reset visuals','Restore local defaults'); local b=button(r,'RESET',UDim2.new(1,-91,.5,-15),UDim2.fromOffset(80,30)); b.Activated:Connect(function() for _,k in ipairs({'Bloom','SoftBlur','Vignette','Dot','HUD','Streamer','HideChat','HideList'}) do s[k]=false end; s.FPS=true; s.Speed=true; s.Clock=true; s.Tint='Original'; s.Theme='Aurora'; s.Opacity=94; s.FOV=initialFOV; apply(); updateFOV(); rebuild() end)
 end
end
for i,name in ipairs({'Visuals','HUD','Privacy','Settings'}) do local b=button(tabs,name,UDim2.new(),UDim2.new(.25,-4,1,0)); b.LayoutOrder=i; b.TextSize=11; tabButtons[name]=b; b.Activated:Connect(function() current=name; rebuild() end) end
-- Rebuild the Settings page after an accent change so active tab also updates.
local previousAccent=accent
local themeConnection=RunService.Heartbeat:Connect(function() if accent~=previousAccent then previousAccent=accent; if tabButtons[current] then tabButtons[current].BackgroundColor3=accent end end end)
gui.Destroying:Connect(function() connection:Disconnect(); themeConnection:Disconnect(); bloom:Destroy(); blur:Destroy(); color:Destroy(); core(Enum.CoreGuiType.Chat,false); core(Enum.CoreGuiType.PlayerList,false); if workspace.CurrentCamera then workspace.CurrentCamera.FieldOfView=initialFOV end end)
apply(); rebuild()
