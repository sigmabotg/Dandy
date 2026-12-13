-------------------------------------------------------------------------------
--! json library
--! cryptography library
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;local e;local l={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local P={["/"]="/"}for Q,R in pairs(l)do P[R]=Q end;local S=function(T)return"\\"..(l[T]or string.format("u%04x",T:byte()))end;local B=function(M)return"null"end;local v=function(M,z)local _={}z=z or{}if z[M]then error("circular reference")end;z[M]=true;if rawget(M,1)~=nil or next(M)==nil then local A=0;for Q in pairs(M)do if type(Q)~="number"then error("invalid table: mixed or invalid key types")end;A=A+1 end;if A~=#M then error("invalid table: sparse array")end;for a0,R in ipairs(M)do table.insert(_,e(R,z))end;z[M]=nil;return"["..table.concat(_,",").."]"else for Q,R in pairs(M)do if type(Q)~="string"then error("invalid table: mixed or invalid key types")end;table.insert(_,e(Q,z)..":"..e(R,z))end;z[M]=nil;return"{"..table.concat(_,",").."}"end end;local g=function(M)return'"'..M:gsub('[%z\1-\31\\"]',S)..'"'end;local a1=function(M)if M~=M or M<=-math.huge or M>=math.huge then error("unexpected number value '"..tostring(M).."'")end;return string.format("%.14g",M)end;local j={["nil"]=B,["table"]=v,["string"]=g,["number"]=a1,["boolean"]=tostring}e=function(M,z)local x=type(M)local a2=j[x]if a2 then return a2(M,z)end;error("unexpected type '"..x.."'")end;local a3=function(M)return e(M)end;local a4;local N=function(...)local _={}for a0=1,select("#",...)do _[select(a0,...)]=true end;return _ end;local L=N(" ","\t","\r","\n")local p=N(" ","\t","\r","\n","]","}",",")local a5=N("\\","/",'"',"b","f","n","r","t","u")local m=N("true","false","null")local a6={["true"]=true,["false"]=false,["null"]=nil}local a7=function(a8,a9,aa,ab)for a0=a9,#a8 do if aa[a8:sub(a0,a0)]~=ab then return a0 end end;return#a8+1 end;local ac=function(a8,a9,J)local ad=1;local ae=1;for a0=1,a9-1 do ae=ae+1;if a8:sub(a0,a0)=="\n"then ad=ad+1;ae=1 end end;error(string.format("%s at line %d col %d",J,ad,ae))end;local af=function(A)local a2=math.floor;if A<=0x7f then return string.char(A)elseif A<=0x7ff then return string.char(a2(A/64)+192,A%64+128)elseif A<=0xffff then return string.char(a2(A/4096)+224,a2(A%4096/64)+128,A%64+128)elseif A<=0x10ffff then return string.char(a2(A/262144)+240,a2(A%262144/4096)+128,a2(A%4096/64)+128,A%64+128)end;error(string.format("invalid unicode codepoint '%x'",A))end;local ag=function(ah)local ai=tonumber(ah:sub(1,4),16)local aj=tonumber(ah:sub(7,10),16)if aj then return af((ai-0xd800)*0x400+aj-0xdc00+0x10000)else return af(ai)end end;local ak=function(a8,a0)local _=""local al=a0+1;local Q=al;while al<=#a8 do local am=a8:byte(al)if am<32 then ac(a8,al,"control character in string")elseif am==92 then _=_..a8:sub(Q,al-1)al=al+1;local T=a8:sub(al,al)if T=="u"then local an=a8:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",al+1)or a8:match("^%x%x%x%x",al+1)or ac(a8,al-1,"invalid unicode escape in string")_=_..ag(an)al=al+#an else if not a5[T]then ac(a8,al-1,"invalid escape char '"..T.."' in string")end;_=_..P[T]end;Q=al+1 elseif am==34 then _=_..a8:sub(Q,al-1)return _,al+1 end;al=al+1 end;ac(a8,a0,"expected closing quote for string")end;local ao=function(a8,a0)local am=a7(a8,a0,p)local ah=a8:sub(a0,am-1)local A=tonumber(ah)if not A then ac(a8,a0,"invalid number '"..ah.."'")end;return A,am end;local ap=function(a8,a0)local am=a7(a8,a0,p)local aq=a8:sub(a0,am-1)if not m[aq]then ac(a8,a0,"invalid literal '"..aq.."'")end;return a6[aq],am end;local ar=function(a8,a0)local _={}local A=1;a0=a0+1;while 1 do local am;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="]"then a0=a0+1;break end;am,a0=a4(a8,a0)_[A]=am;A=A+1;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="]"then break end;if as~=","then ac(a8,a0,"expected ']' or ','")end end;return _,a0 end;local at=function(a8,a0)local _={}a0=a0+1;while 1 do local au,M;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="}"then a0=a0+1;break end;if a8:sub(a0,a0)~='"'then ac(a8,a0,"expected string for key")end;au,a0=a4(a8,a0)a0=a7(a8,a0,L,true)if a8:sub(a0,a0)~=":"then ac(a8,a0,"expected ':' after key")end;a0=a7(a8,a0+1,L,true)M,a0=a4(a8,a0)_[au]=M;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="}"then break end;if as~=","then ac(a8,a0,"expected '}' or ','")end end;return _,a0 end;local av={['"']=ak,["0"]=ao,["1"]=ao,["2"]=ao,["3"]=ao,["4"]=ao,["5"]=ao,["6"]=ao,["7"]=ao,["8"]=ao,["9"]=ao,["-"]=ao,["t"]=ap,["f"]=ap,["n"]=ap,["["]=ar,["{"]=at}a4=function(a8,a9)local as=a8:sub(a9,a9)local a2=av[as]if a2 then return a2(a8,a9)end;ac(a8,a9,"unexpected character '"..as.."'")end;local aw=function(a8)if type(a8)~="string"then error("expected argument of type string, got "..type(a8))end;local _,a9=a4(a8,a7(a8,1,L,true))a9=a7(a8,a9,L,true)if a9<=#a8 then ac(a8,a9,"trailing garbage")end;return _ end;
local lEncode, lDecode, lDigest = a3, aw, Z;
-------------------------------------------------------------------------------

-------------------------------------------------------------------------------
--! platoboost library

local service = 17861;
local secret = "669479b6-e495-47d1-abbc-a553edb03c36";
local useNonce = true;
local onMessage = function(message) end;

repeat task.wait(1) until game:IsLoaded();

local requestSending = false;
local fSetClipboard, fRequest, fStringChar, fToString, fStringSub, fOsTime, fMathRandom, fMathFloor, fGetHwid = setclipboard or toclipboard, request or http_request or syn_request, string.char, tostring, string.sub, os.time, math.random, math.floor, gethwid or function() return game:GetService("Players").LocalPlayer.UserId end
local cachedLink, cachedTime = "", 0;

local host = "https://api.platoboost.com";
local hostResponse = fRequest({ Url = host .. "/public/connectivity", Method = "GET" });
if hostResponse.StatusCode ~= 200 or hostResponse.StatusCode ~= 429 then
    host = "https://api.platoboost.net";
end

function cacheLink()
    if cachedTime + (10*60) < fOsTime() then
        local response = fRequest({
            Url = host .. "/public/start",
            Method = "POST",
            Body = lEncode({ service = service, identifier = lDigest(fGetHwid()) }),
            Headers = { ["Content-Type"] = "application/json" }
        });
        if response.StatusCode == 200 then
            local decoded = lDecode(response.Body);
            if decoded.success == true then
                cachedLink = decoded.data.url;
                cachedTime = fOsTime();
                return true, cachedLink;
            else
                onMessage(decoded.message);
                return false, decoded.message;
            end
        elseif response.StatusCode == 429 then
            local msg = "you are being rate limited, please wait 20 seconds and try again.";
            onMessage(msg);
            return false, msg;
        end
        local msg = "Failed to cache link.";
        onMessage(msg);
        return false, msg;
    else
        return true, cachedLink;
    end
end

cacheLink();

local generateNonce = function()
    local str = ""
    for _ = 1, 16 do
        str = str .. fStringChar(fMathFloor(fMathRandom() * (122 - 97 + 1)) + 97)
    end
    return str
end

for _ = 1, 5 do
    local oNonce = generateNonce();
    task.wait(0.2)
    if generateNonce() == oNonce then
        local msg = "platoboost nonce error.";
        onMessage(msg);
        error(msg);
    end
end

local copyLink = function()
    local success, link = cacheLink();
    if success then
        fSetClipboard(link);
    end
end

local redeemKey = function(key)
    local nonce = generateNonce();
    local endpoint = host .. "/public/redeem/" .. fToString(service);
    local body = { identifier = lDigest(fGetHwid()), key = key }
    if useNonce then body.nonce = nonce; end
    local response = fRequest({
        Url = endpoint,
        Method = "POST",
        Body = lEncode(body),
        Headers = { ["Content-Type"] = "application/json" }
    });
    if response.StatusCode == 200 then
        local decoded = lDecode(response.Body);
        if decoded.success == true then
            if decoded.data.valid == true then
                if useNonce then
                    if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. secret) then
                        return true;
                    else
                        onMessage("failed to verify integrity.");
                        return false;
                    end
                else
                    return true;
                end
            else
                onMessage("key is invalid.");
                return false;
            end
        else
            if fStringSub(decoded.message, 1, 27) == "unique constraint violation" then
                onMessage("you already have an active key, please wait for it to expire before redeeming it.");
                return false;
            else
                onMessage(decoded.message);
                return false;
            end
        end
    elseif response.StatusCode == 429 then
        onMessage("you are being rate limited, please wait 20 seconds and try again.");
        return false;
    else
        onMessage("server returned an invalid status code, please try again later.");
        return false;
    end
end

local verifyKey = function(key)
    if requestSending == true then
        onMessage("a request is already being sent, please slow down.");
        return false;
    else
        requestSending = true;
    end
    local nonce = generateNonce();
    local endpoint = host .. "/public/whitelist/" .. fToString(service) .. "?identifier=" .. lDigest(fGetHwid()) .. "&key=" .. key;
    if useNonce then endpoint = endpoint .. "&nonce=" .. nonce; end
    local response = fRequest({ Url = endpoint, Method = "GET" });
    requestSending = false;
    if response.StatusCode == 200 then
        local decoded = lDecode(response.Body);
        if decoded.success == true then
            if decoded.data.valid == true then
                if useNonce then
                    if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. secret) then
                        return true;
                    else
                        onMessage("failed to verify integrity.");
                        return false;
                    end
                else
                    return true;
                end
            else
                if fStringSub(key, 1, 4) == "KEY_" then
                    return redeemKey(key);
                else
                    onMessage("key is invalid.");
                    return false;
                end
            end
        else
            onMessage(decoded.message);
            return false;
        end
    elseif response.StatusCode == 429 then
        onMessage("you are being rate limited, please wait 20 seconds and try again.");
        return false;
    else
        onMessage("server returned an invalid status code, please try again later.");
        return false;
    end
end

-------------------------------------------------------------------------------
--// SIGMABOTG v1.0 | RAYFIELD UI + DANDY'S WORLD (MOBILE + PC)
-------------------------------------------------------------------------------
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local SKULL_ICON_ID = 7734058599
local KEY_FILE = "sigmabotg_v1_key.txt"

local function getGuiContainer()
	if gethui then return gethui() end
	return CoreGui
end

local function startSigmabotgHub()
	local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

	local Window = Rayfield:CreateWindow({
		Name = "sigmabotg v1.0 | Dandy's World",
		Icon = SKULL_ICON_ID,
		LoadingTitle = "sigmabotg v1.0",
		LoadingSubtitle = "Dandy's World • Stealth Mobile",
		Theme = "Default",
		DisableRayfieldPrompts = false,
		DisableBuildWarnings = false,
		ConfigurationSaving = {
			Enabled = true,
			FolderName = "sigmabotg_DW_Rayfield",
			FileName = "sigmabotg_Config"
		},
		KeySystem = false
	})

	-- Nút nổi Mobile (Đen pha Xám + Icon Đầu Lâu + Kéo Thả)
	local function createMobileToggle()
		local parentGui = getGuiContainer()
		local oldBtn = parentGui:FindFirstChild("sigmabotg_MobileToggle")
		if oldBtn then oldBtn:Destroy() end

		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Name = "sigmabotg_MobileToggle"
		ScreenGui.ResetOnSpawn = false
		ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		ScreenGui.Parent = parentGui

		local Button = Instance.new("ImageButton")
		Button.Name = "ToggleBtn"
		Button.Size = UDim2.new(0, 54, 0, 54)
		Button.Position = UDim2.new(0, 16, 0.5, -27)
		Button.BackgroundColor3 = Color3.fromRGB(14, 14, 17)
		Button.BackgroundTransparency = 0.08
		Button.Image = "rbxassetid://" .. tostring(SKULL_ICON_ID)
		Button.ImageColor3 = Color3.fromRGB(210, 210, 220)
		Button.ScaleType = Enum.ScaleType.Fit
		Button.Parent = ScreenGui

		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(1, 0)
		Corner.Parent = Button

		local Stroke = Instance.new("UIStroke")
		Stroke.Color = Color3.fromRGB(78, 78, 88)
		Stroke.Thickness = 2
		Stroke.Parent = Button

		local dragging, dragInput, dragStart, startPos, moved = false, nil, nil, nil, false
		Button.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				dragging, moved, dragStart, startPos = true, false, input.Position, Button.Position
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then dragging = false end
				end)
			end
		end)
		Button.InputChanged:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
				dragInput = input
			end
		end)
		UserInputService.InputChanged:Connect(function(input)
			if input == dragInput and dragging then
				local delta = input.Position - dragStart
				if delta.Magnitude > 6 then moved = true end
				Button.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			end
		end)
		Button.MouseButton1Click:Connect(function()
			if moved then return end
			pcall(function() Rayfield:SetVisibility(not Rayfield:IsVisible()) end)
		end)
	end
	createMobileToggle()

	local State = {
		TwistedESP = false, TwistedTracers = false, MachineESP = false,
		ItemESP = false, PlayerESP = false, ElevatorESP = false,
		Fullbright = false, CustomFOV = false, FOVValue = 90, FPSBoost = false,
		TPWalk = false, TPWalkSpeed = 12, MobileFly = false, FlySpeed = 35,
		Noclip = false, InfJump = false, AutoSprint = false,
		ItemAura = false, ItemAuraRange = 24, IgnoreFakeItems = true,
		InstantInteract = false, AutoSkillCheck = false, TwistedAlert = false, AlertDistance = 30,
		UseTweenTP = true, TweenSpeed = 95, AntiAFK = true,
	}

	local OriginalLighting = {
		Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
		FogEnd = Lighting.FogEnd, GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient,
	}

	local TracerLines = {}
	local function clearTracers()
		for _, line in pairs(TracerLines) do pcall(function() line:Remove() end) end
		TracerLines = {}
	end

	local function isFakeItem(obj)
		if not obj then return false end
		if string.find(string.lower(obj.Name), "fake") then return true end
		for _, desc in ipairs(obj:GetDescendants()) do
			if string.find(string.lower(desc.Name), "fake") then return true end
			if desc:IsA("ProximityPrompt") then
				if string.find(string.lower(desc.ObjectText or ""), "fake") or string.find(string.lower(desc.ActionText or ""), "fake") then
					return true
				end
			end
		end
		return false
	end

	local function triggerPrompt(prompt)
		if not prompt or not prompt:IsA("ProximityPrompt") or not prompt.Enabled then return end
		if fireproximityprompt then
			pcall(fireproximityprompt, prompt)
		else
			pcall(function()
				prompt.HoldDuration = 0
				prompt:InputHoldBegin()
				task.wait()
				prompt:InputHoldEnd()
			end)
		end
	end

	local function addHighlight(obj, name, fillColor, outlineColor, labelText)
		if not obj or not obj.Parent then return end
		local hl = obj:FindFirstChild(name)
		if not hl then
			hl = Instance.new("Highlight")
			hl.Name, hl.Adornee = name, obj
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillTransparency, hl.OutlineTransparency = 0.58, 0
			hl.Parent = obj
		end
		hl.FillColor, hl.OutlineColor = fillColor, outlineColor or fillColor
		if labelText then
			local adornee = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
			local bb = obj:FindFirstChild(name .. "_Tag")
			if adornee and not bb then
				bb = Instance.new("BillboardGui")
				bb.Name, bb.Adornee = name .. "_Tag", adornee
				bb.Size, bb.StudsOffset, bb.AlwaysOnTop = UDim2.new(0, 150, 0, 34), Vector3.new(0, 3, 0), true
				bb.Parent = obj
				local tl = Instance.new("TextLabel")
				tl.Name, tl.Size, tl.BackgroundTransparency = "Label", UDim2.new(1, 0, 1, 0), 1
				tl.Text, tl.TextColor3, tl.TextStrokeTransparency, tl.TextScaled, tl.Font = labelText, fillColor, 0.25, true, Enum.Font.GothamBold
				tl.Parent = bb
			elseif bb and bb:FindFirstChild("Label") then
				bb.Label.Text, bb.Label.TextColor3 = labelText, fillColor
			end
		end
	end

	local function clearESPByName(tagName)
		for _, desc in ipairs(workspace:GetDescendants()) do
			if desc.Name == tagName or desc.Name == (tagName .. "_Tag") then desc:Destroy() end
		end
	end

	local function getCurrentRooms()
		local currentRoom = workspace:FindFirstChild("CurrentRoom")
		return currentRoom and currentRoom:GetChildren() or {}
	end

	local function stealthTeleport(targetCFrame)
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp or not targetCFrame then return end
		if State.UseTweenTP then
			local dist = (targetCFrame.Position - hrp.Position).Magnitude
			local duration = math.clamp(dist / math.max(State.TweenSpeed, 20), 0.1, 3.5)
			TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = targetCFrame }):Play()
		else
			hrp.CFrame = targetCFrame
		end
	end

	Rayfield:Notify({ Title = "sigmabotg v1.0", Content = "Xác thực Platoboost thành công! Chạm icon đầu lâu để ẩn/hiện menu.", Duration = 5, Image = "skull" })

	-- TAB 1: ESP & QUAN SÁT
	local ESPTab = Window:CreateTab("ESP & Quan sát", "eye")
	ESPTab:CreateSection("Định vị đối tượng")
	ESPTab:CreateToggle({ Name = "Twisted ESP (Quái + Khoảng cách)", CurrentValue = false, Flag = "TwistedESP", Callback = function(v) State.TwistedESP = v; if not v then clearESPByName("SBG_TwistedESP") end end })
	ESPTab:CreateToggle({ Name = "Twisted Tracers (Đường kẻ tới Quái)", CurrentValue = false, Flag = "TwistedTracers", Callback = function(v) State.TwistedTracers = v; if not v then clearTracers() end end })
	ESPTab:CreateToggle({ Name = "Machine ESP (Máy Ichor)", CurrentValue = false, Flag = "MachineESP", Callback = function(v) State.MachineESP = v; if not v then clearESPByName("SBG_MachineESP") end end })
	ESPTab:CreateToggle({ Name = "Item / Tape / Capsule ESP (Báo Fake)", CurrentValue = false, Flag = "ItemESP", Callback = function(v) State.ItemESP = v; if not v then clearESPByName("SBG_ItemESP") end end })
	ESPTab:CreateToggle({ Name = "Player ESP (Đồng đội)", CurrentValue = false, Flag = "PlayerESP", Callback = function(v) State.PlayerESP = v; if not v then clearESPByName("SBG_PlayerESP") end end })
	ESPTab:CreateToggle({ Name = "Elevator ESP (Thang máy)", CurrentValue = false, Flag = "ElevatorESP", Callback = function(v) State.ElevatorESP = v; if not v then clearESPByName("SBG_ElevatorESP") end end })
	ESPTab:CreateSection("Ánh sáng, Camera & Hiệu năng")
	ESPTab:CreateToggle({ Name = "Fullbright & Chống Blackout", CurrentValue = false, Flag = "FullbrightToggle", Callback = function(v) State.Fullbright = v; if not v then Lighting.Brightness = OriginalLighting.Brightness; Lighting.ClockTime = OriginalLighting.ClockTime; Lighting.FogEnd = OriginalLighting.FogEnd; Lighting.GlobalShadows = OriginalLighting.GlobalShadows; Lighting.Ambient = OriginalLighting.Ambient end end })
	ESPTab:CreateToggle({ Name = "Mở rộng góc nhìn (Custom FOV)", CurrentValue = false, Flag = "CustomFOVToggle", Callback = function(v) State.CustomFOV = v; if not v and Camera then Camera.FieldOfView = 70 end end })
	ESPTab:CreateSlider({ Name = "Độ rộng FOV", Range = {70, 120}, Increment = 1, Suffix = " FOV", CurrentValue = 90, Flag = "FOVSlider", Callback = function(v) State.FOVValue = v end })
	ESPTab:CreateToggle({ Name = "Tăng FPS (Giảm lag Mobile)", CurrentValue = false, Flag = "FPSBoostToggle", Callback = function(v) State.FPSBoost = v; if v then Lighting.GlobalShadows = false; for _, o in ipairs(workspace:GetDescendants()) do if o:IsA("ParticleEmitter") or o:IsA("Trail") then o.Enabled = false end end end end })

	-- TAB 2: LÁCH ANTI-CHEAT
	local MoveTab = Window:CreateTab("Lách Anti-Cheat", "skull")
	MoveTab:CreateSection("TPWalk (Không sửa Humanoid.WalkSpeed)")
	MoveTab:CreateToggle({ Name = "Bật TPWalk (Chạy lách Anti-Cheat)", CurrentValue = false, Flag = "TPWalkToggle", Callback = function(v) State.TPWalk = v end })
	MoveTab:CreateSlider({ Name = "Tốc độ TPWalk cộng thêm", Range = {2, 45}, Increment = 1, Suffix = " Studs/s", CurrentValue = 12, Flag = "TPWalkSlider", Callback = function(v) State.TPWalkSpeed = v end })
	MoveTab:CreateSection("Bay lượn & Né tránh")
	MoveTab:CreateToggle({ Name = "Mobile Fly (Bay theo hướng Camera)", CurrentValue = false, Flag = "MobileFlyToggle", Callback = function(v) State.MobileFly = v; local c = LocalPlayer.Character; local h = c and c:FindFirstChildOfClass("Humanoid"); local r = c and c:FindFirstChild("HumanoidRootPart"); if h then h.PlatformStand = v end; if not v and r then r.AssemblyLinearVelocity = Vector3.zero end end })
	MoveTab:CreateSlider({ Name = "Tốc độ Fly", Range = {15, 100}, Increment = 1, Suffix = " Speed", CurrentValue = 35, Flag = "FlySpeedSlider", Callback = function(v) State.FlySpeed = v end })
	MoveTab:CreateToggle({ Name = "Noclip (Đi xuyên tường)", CurrentValue = false, Flag = "NoclipToggle", Callback = function(v) State.Noclip = v; if not v and LocalPlayer.Character then for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end end end })
	MoveTab:CreateToggle({ Name = "Infinite Jump (Nhảy vô hạn)", CurrentValue = false, Flag = "InfJumpToggle", Callback = function(v) State.InfJump = v end })
	MoveTab:CreateToggle({ Name = "Auto Sprint (Tự động giữ chạy)", CurrentValue = false, Flag = "AutoSprintToggle", Callback = function(v) State.AutoSprint = v; if not v then pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game) end) end end })

	-- TAB 3: AURA & TỰ ĐỘNG
	local AutoTab = Window:CreateTab("Aura & Tự động", "sparkles")
	AutoTab:CreateSection("Item Aura thông minh")
	AutoTab:CreateToggle({ Name = "Item Aura (Tự động nhặt)", CurrentValue = false, Flag = "ItemAuraToggle", Callback = function(v) State.ItemAura = v end })
	AutoTab:CreateToggle({ Name = "Ngoại trừ Item có chữ 'fake'", CurrentValue = true, Flag = "IgnoreFakeToggle", Callback = function(v) State.IgnoreFakeItems = v end })
	AutoTab:CreateSlider({ Name = "Bán kính Item Aura", Range = {10, 45}, Increment = 1, Suffix = " Studs", CurrentValue = 24, Flag = "ItemAuraRangeSlider", Callback = function(v) State.ItemAuraRange = v end })
	AutoTab:CreateSection("Hỗ trợ thao tác & Cảnh báo")
	AutoTab:CreateToggle({ Name = "Instant Interact (Nhặt/Sửa tức thì)", CurrentValue = false, Flag = "InstantInteractToggle", Callback = function(v) State.InstantInteract = v; if v then for _, p in ipairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") then p.HoldDuration = 0 end end end end })
	AutoTab:CreateToggle({ Name = "Auto Skill Check (Sửa máy)", CurrentValue = false, Flag = "AutoSkillCheckToggle", Callback = function(v) State.AutoSkillCheck = v end })
	AutoTab:CreateToggle({ Name = "Cảnh báo Twisted ở gần", CurrentValue = false, Flag = "TwistedAlertToggle", Callback = function(v) State.TwistedAlert = v end })
	AutoTab:CreateSlider({ Name = "Khoảng cách cảnh báo", Range = {15, 65}, Increment = 1, Suffix = " Studs", CurrentValue = 30, Flag = "AlertDistSlider", Callback = function(v) State.AlertDistance = v end })

	-- TAB 4: DỊCH CHUYỂN
	local TPTab = Window:CreateTab("Dịch chuyển", "compass")
	TPTab:CreateSection("Cấu hình Dịch chuyển")
	TPTab:CreateToggle({ Name = "Dùng TweenTP (Lướt mượt né Anti-Cheat)", CurrentValue = true, Flag = "TweenTPToggle", Callback = function(v) State.UseTweenTP = v end })
	TPTab:CreateSlider({ Name = "Tốc độ lướt TweenTP", Range = {30, 180}, Increment = 5, Suffix = " Speed", CurrentValue = 95, Flag = "TweenSpeedSlider", Callback = function(v) State.TweenSpeed = v end })
	TPTab:CreateSection("Điểm đến nhanh")
	TPTab:CreateButton({ Name = "TP tới Máy Ichor chưa xong gần nhất", Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local closestPos, closestDist = nil, math.huge
		for _, room in ipairs(getCurrentRooms()) do
			local gens = room:FindFirstChild("Generators")
			if gens then
				for _, gen in ipairs(gens:GetChildren()) do
					local stats = gen:FindFirstChild("Stats")
					local completed = stats and stats:FindFirstChild("Completed")
					if not (completed and completed.Value == true) then
						local part = gen:IsA("Model") and (gen.PrimaryPart or gen:FindFirstChildWhichIsA("BasePart")) or gen
						if part then
							local dist = (part.Position - hrp.Position).Magnitude
							if dist < closestDist then closestDist, closestPos = dist, part.CFrame + Vector3.new(0, 3, 4) end
						end
					end
				end
			end
		end
		if closestPos then stealthTeleport(closestPos) else Rayfield:Notify({ Title = "sigmabotg", Content = "Không còn máy nào chưa xong!", Duration = 3, Image = "skull" }) end
	end })
	TPTab:CreateButton({ Name = "TP tới Item thật gần nhất (Bỏ Fake)", Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local closestPos, closestDist = nil, math.huge
		for _, room in ipairs(getCurrentRooms()) do
			local items = room:FindFirstChild("Items")
			if items then
				for _, item in ipairs(items:GetChildren()) do
					if not isFakeItem(item) then
						local part = item:IsA("Model") and (item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart")) or item
						if part and part:IsA("BasePart") then
							local dist = (part.Position - hrp.Position).Magnitude
							if dist < closestDist then closestDist, closestPos = dist, part.CFrame + Vector3.new(0, 3, 0) end
						end
					end
				end
			end
		end
		if closestPos then stealthTeleport(closestPos) else Rayfield:Notify({ Title = "sigmabotg", Content = "Không tìm thấy Item thật nào!", Duration = 3, Image = "skull" }) end
	end })
	TPTab:CreateButton({ Name = "TP về Thang máy (Elevator)", Callback = function()
		local elevator = workspace:FindFirstChild("Elevator", true) or workspace:FindFirstChild("Elevators", true)
		if elevator then
			local target = elevator:IsA("Model") and (elevator.PrimaryPart or elevator:FindFirstChildWhichIsA("BasePart")) or elevator
			if target and target:IsA("BasePart") then stealthTeleport(target.CFrame + Vector3.new(0, 4, 0)); return end
		end
		Rayfield:Notify({ Title = "sigmabotg", Content = "Chưa tìm thấy Thang máy ở tầng này!", Duration = 3, Image = "skull" })
	end })
	TPTab:CreateButton({ Name = "Né khẩn cấp (+25 Studs lên cao)", Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, 25, 0) end
	end })

	-- TAB 5: CÀI ĐẶT
	local SettingsTab = Window:CreateTab("Cài đặt", "settings")
	SettingsTab:CreateSection("Hệ thống & Tiện ích")
	SettingsTab:CreateToggle({ Name = "Chống Kick AFK (Anti-AFK)", CurrentValue = true, Flag = "AntiAFKToggle", Callback = function(v) State.AntiAFK = v end })
	SettingsTab:CreateButton({ Name = "Xóa toàn bộ ESP & Tracers", Callback = function()
		clearESPByName("SBG_TwistedESP"); clearESPByName("SBG_MachineESP"); clearESPByName("SBG_ItemESP"); clearESPByName("SBG_PlayerESP"); clearESPByName("SBG_ElevatorESP"); clearTracers()
	end })
	SettingsTab:CreateButton({ Name = "Rejoin Server (Vào lại phòng)", Callback = function()
		pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
	end })

	-- VÒNG LẶP ESP & CẢNH BÁO
	local lastAlertTime = 0
	task.spawn(function()
		while task.wait(0.7) do
			local rooms = getCurrentRooms()
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if State.TwistedESP or State.TwistedAlert then
				local nearestMonster, nearestDist = nil, math.huge
				for _, room in ipairs(rooms) do
					local monsters = room:FindFirstChild("Monsters")
					if monsters then
						for _, m in ipairs(monsters:GetChildren()) do
							if m:IsA("Model") then
								local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
								local dist = (hrp and part) and math.floor((part.Position - hrp.Position).Magnitude) or 0
								if dist < nearestDist then nearestDist, nearestMonster = dist, m.Name end
								if State.TwistedESP then
									addHighlight(m, "SBG_TwistedESP", Color3.fromRGB(220, 55, 65), Color3.fromRGB(200, 200, 210), hrp and (m.Name .. " [" .. dist .. "m]") or m.Name)
								end
							end
						end
					end
				end
				if State.TwistedAlert and nearestMonster and nearestDist <= State.AlertDistance and (tick() - lastAlertTime > 4) then
					lastAlertTime = tick()
					Rayfield:Notify({ Title = "Cảnh báo Twisted!", Content = nearestMonster .. " chỉ cách bạn " .. nearestDist .. " studs!", Duration = 3, Image = "skull" })
				end
			end
			if State.MachineESP then
				for _, room in ipairs(rooms) do
					local gens = room:FindFirstChild("Generators")
					if gens then
						for _, gen in ipairs(gens:GetChildren()) do
							local stats = gen:FindFirstChild("Stats")
							local completed = stats and stats:FindFirstChild("Completed")
							local isDone = completed and completed.Value == true
							addHighlight(gen, "SBG_MachineESP", isDone and Color3.fromRGB(75, 220, 120) or Color3.fromRGB(255, 175, 45), Color3.fromRGB(255, 255, 255), isDone and "Máy (Xong)" or "Máy Ichor")
						end
					end
				end
			end
			if State.ItemESP then
				for _, room in ipairs(rooms) do
					local items = room:FindFirstChild("Items")
					if items then
						for _, it in ipairs(items:GetChildren()) do
							local fake = isFakeItem(it)
							addHighlight(it, "SBG_ItemESP", fake and Color3.fromRGB(120, 120, 130) or Color3.fromRGB(255, 230, 70), Color3.fromRGB(255, 255, 255), fake and ("[FAKE] " .. it.Name) or it.Name)
						end
					end
				end
			end
			if State.PlayerESP then
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr ~= LocalPlayer and plr.Character then
						addHighlight(plr.Character, "SBG_PlayerESP", Color3.fromRGB(140, 180, 225), Color3.fromRGB(255, 255, 255), plr.DisplayName)
					end
				end
			end
			if State.ElevatorESP then
				local elevator = workspace:FindFirstChild("Elevator", true) or workspace:FindFirstChild("Elevators", true)
				if elevator then addHighlight(elevator, "SBG_ElevatorESP", Color3.fromRGB(190, 190, 200), Color3.fromRGB(255, 255, 255), "Thang máy") end
			end
		end
	end)

	-- VÒNG LẶP ITEM AURA & SKILL CHECK
	task.spawn(function()
		while task.wait(0.2) do
			if State.ItemAura then
				local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					for _, room in ipairs(getCurrentRooms()) do
						local items = room:FindFirstChild("Items")
						if items then
							for _, item in ipairs(items:GetChildren()) do
								if not (State.IgnoreFakeItems and isFakeItem(item)) then
									local part = item:IsA("Model") and (item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart")) or item
									if part and part:IsA("BasePart") and (part.Position - hrp.Position).Magnitude <= State.ItemAuraRange then
										for _, desc in ipairs(item:GetDescendants()) do
											if desc:IsA("ProximityPrompt") then triggerPrompt(desc) end
										end
									end
								end
							end
						end
					end
				end
			end
			if State.AutoSkillCheck then
				pcall(function()
					local pg = LocalPlayer:FindFirstChild("PlayerGui")
					local sg = pg and (pg:FindFirstChild("SkillCheckPromptGui", true) or pg:FindFirstChild("SkillCheck", true))
					if sg and sg.Visible then
						local marker = sg:FindFirstChild("Marker", true) or sg:FindFirstChild("Line", true)
						local gold = sg:FindFirstChild("GoldArea", true) or sg:FindFirstChild("SuccessArea", true)
						if marker and gold then
							local mPos = marker.AbsolutePosition.X
							local gStart = gold.AbsolutePosition.X
							if mPos >= gStart and mPos <= (gStart + gold.AbsoluteSize.X) then
								local vim = game:GetService("VirtualInputManager")
								vim:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
								task.wait(0.03)
								vim:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
							end
						end
					end
				end)
			end
		end
	end)

	-- VÒNG LẶP TPWALK, MOBILE FLY, TRACERS, FOV
	RunService.Heartbeat:Connect(function(dt)
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if State.TPWalk and hum and hrp and not State.MobileFly and hum.MoveDirection.Magnitude > 0 then
			hrp.CFrame = hrp.CFrame + (hum.MoveDirection * State.TPWalkSpeed * dt)
		end
		if State.MobileFly and hum and hrp and Camera then
			hrp.AssemblyLinearVelocity = Vector3.zero
			if hum.MoveDirection.Magnitude > 0 then
				hrp.CFrame = hrp.CFrame + ((hum.MoveDirection + Vector3.new(0, Camera.CFrame.LookVector.Y, 0)).Unit * State.FlySpeed * dt)
			end
		end
		if State.AutoSprint and hum and hum.MoveDirection.Magnitude > 0 then
			pcall(function() game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game) end)
		end
		if State.CustomFOV and Camera then Camera.FieldOfView = State.FOVValue end
		if State.Fullbright then
			Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows, Lighting.Ambient = 2, 14, 100000, false, Color3.fromRGB(185, 185, 190)
		end
	end)

	RunService.RenderStepped:Connect(function()
		if not State.TwistedTracers or not Drawing or not Camera then return end
		local activeMonsters = {}
		for _, room in ipairs(getCurrentRooms()) do
			local monsters = room:FindFirstChild("Monsters")
			if monsters then
				for _, m in ipairs(monsters:GetChildren()) do
					if m:IsA("Model") then
						local part = m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart")
						if part then
							activeMonsters[m] = part
							if not TracerLines[m] then
								local line = Drawing.new("Line")
								line.Thickness, line.Color, line.Transparency = 1.6, Color3.fromRGB(220, 65, 75), 0.85
								TracerLines[m] = line
							end
							local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
							local line = TracerLines[m]
							if onScreen then
								line.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
								line.To = Vector2.new(screenPos.X, screenPos.Y)
								line.Visible = true
							else
								line.Visible = false
							end
						end
					end
				end
			end
		end
		for m, line in pairs(TracerLines) do
			if not activeMonsters[m] then pcall(function() line:Remove() end); TracerLines[m] = nil end
		end
	end)

	RunService.Stepped:Connect(function()
		if State.Noclip and LocalPlayer.Character then
			for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
			end
		end
	end)

	UserInputService.JumpRequest:Connect(function()
		if State.InfJump and LocalPlayer.Character then
			local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
		end
	end)

	workspace.DescendantAdded:Connect(function(obj)
		if State.InstantInteract and obj:IsA("ProximityPrompt") then obj.HoldDuration = 0 end
	end)

	LocalPlayer.Idled:Connect(function()
		if State.AntiAFK then
			pcall(function() local vu = game:GetService("VirtualUser"); vu:CaptureController(); vu:ClickButton2(Vector2.new()) end)
		end
	end)

	Rayfield:LoadConfiguration()
end

-- KIỂM TRA KEY ĐÃ LƯU
local savedKey = (isfile and isfile(KEY_FILE)) and readfile(KEY_FILE) or ""
if savedKey ~= "" then
	local ok, valid = pcall(function() return verifyKey(savedKey) end)
	if ok and valid == true then startSigmabotgHub(); return end
end

-- GIAO DIỆN NHẬP KEY PLATOBOOST (ĐEN PHA XÁM - MOBILE)
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name, KeyGui.ResetOnSpawn, KeyGui.ZIndexBehavior = "sigmabotg_PlatoboostKey", false, Enum.ZIndexBehavior.Sibling
KeyGui.Parent = getGuiContainer()

local Frame = Instance.new("Frame")
Frame.Size, Frame.Position, Frame.BackgroundColor3 = UDim2.new(0, 330, 0, 210), UDim2.new(0.5, -165, 0.5, -105), Color3.fromRGB(16, 16, 20)
Frame.Parent = KeyGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke")
Stroke.Color, Stroke.Thickness, Stroke.Parent = Color3.fromRGB(80, 80, 92), 1.6, Frame

local SkullIcon = Instance.new("ImageLabel")
SkullIcon.Size, SkullIcon.Position, SkullIcon.BackgroundTransparency = UDim2.new(0, 26, 0, 26), UDim2.new(0, 14, 0, 12), 1
SkullIcon.Image, SkullIcon.ImageColor3, SkullIcon.Parent = "rbxassetid://" .. tostring(SKULL_ICON_ID), Color3.fromRGB(215, 215, 225), Frame

local Title = Instance.new("TextLabel")
Title.Size, Title.Position, Title.BackgroundTransparency = UDim2.new(1, -55, 0, 28), UDim2.new(0, 46, 0, 11), 1
Title.Text, Title.TextXAlignment, Title.TextColor3, Title.Font, Title.TextSize, Title.Parent = "sigmabotg v1.0 • Key System", Enum.TextXAlignment.Left, Color3.fromRGB(230, 230, 240), Enum.Font.GothamBold, 15, Frame

local Status = Instance.new("TextLabel")
Status.Size, Status.Position, Status.BackgroundTransparency = UDim2.new(1, -28, 0, 24), UDim2.new(0, 14, 0, 44), 1
Status.Text, Status.TextXAlignment, Status.TextColor3, Status.Font, Status.TextSize, Status.Parent = "Bấm 'Lấy Key' để copy link Platoboost", Enum.TextXAlignment.Left, Color3.fromRGB(150, 150, 165), Enum.Font.Gotham, 12, Frame

onMessage = function(msg) if Status and Status.Parent then Status.Text = tostring(msg) end end

local Box = Instance.new("TextBox")
Box.Size, Box.Position, Box.BackgroundColor3, Box.TextColor3 = UDim2.new(1, -28, 0, 40), UDim2.new(0, 14, 0, 78), Color3.fromRGB(28, 28, 34), Color3.fromRGB(240, 240, 245)
Box.PlaceholderText, Box.PlaceholderColor3, Box.Text, Box.ClearTextOnFocus, Box.Font, Box.TextSize, Box.Parent = "Dán Key Platoboost tại đây...", Color3.fromRGB(120, 120, 132), "", false, Enum.Font.Gotham, 14, Frame
Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 8)

local GetBtn = Instance.new("TextButton")
GetBtn.Size, GetBtn.Position, GetBtn.BackgroundColor3, GetBtn.TextColor3 = UDim2.new(0.44, 0, 0, 40), UDim2.new(0.045, 0, 0, 136), Color3.fromRGB(44, 44, 52), Color3.fromRGB(235, 235, 242)
GetBtn.Text, GetBtn.Font, GetBtn.TextSize, GetBtn.Parent = "Lấy Key", Enum.Font.GothamBold, 14, Frame
Instance.new("UICorner", GetBtn).CornerRadius = UDim.new(0, 8)

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size, CheckBtn.Position, CheckBtn.BackgroundColor3, CheckBtn.TextColor3 = UDim2.new(0.44, 0, 0, 40), UDim2.new(0.515, 0, 0, 136), Color3.fromRGB(72, 72, 84), Color3.fromRGB(255, 255, 255)
CheckBtn.Text, CheckBtn.Font, CheckBtn.TextSize, CheckBtn.Parent = "Xác nhận", Enum.Font.GothamBold, 14, Frame
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 8)

GetBtn.MouseButton1Click:Connect(function()
	Status.Text = "Đang lấy link Platoboost..."
	pcall(copyLink)
	Status.Text = "Đã copy link! Dán vào trình duyệt để lấy Key."
end)

CheckBtn.MouseButton1Click:Connect(function()
	local inputKey = Box.Text
	if inputKey == "" then Status.Text = "Vui lòng nhập Key!"; return end
	Status.Text = "Đang xác thực với Platoboost..."
	local ok, valid = pcall(function() return verifyKey(inputKey) end)
	if ok and valid == true then
		if writefile then pcall(writefile, KEY_FILE, inputKey) end
		KeyGui:Destroy()
		startSigmabotgHub()
	else
		Status.Text = "Key không hợp lệ hoặc đã hết hạn!"
	end
end)