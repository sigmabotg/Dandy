-------------------------------------------------------------------------------
--! json library
--! cryptography library
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;local e;local l={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local P={["/"]="/"}for Q,R in pairs(l)do P[R]=Q end;local S=function(T)return"\\"..(l[T]or string.format("u%04x",T:byte()))end;local B=function(M)return"null"end;local v=function(M,z)local _={}z=z or{}if z[M]then error("circular reference")end;z[M]=true;if rawget(M,1)~=nil or next(M)==nil then local A=0;for Q in pairs(M)do if type(Q)~="number"then error("invalid table: mixed or invalid key types")end;A=A+1 end;if A~=#M then error("invalid table: sparse array")end;for a0,R in ipairs(M)do table.insert(_,e(R,z))end;z[M]=nil;return"["..table.concat(_,",").."]"else for Q,R in pairs(M)do if type(Q)~="string"then error("invalid table: mixed or invalid key types")end;table.insert(_,e(Q,z)..":"..e(R,z))end;z[M]=nil;return"{"..table.concat(_,",").."}"end end;local g=function(M)return'"'..M:gsub('[%z\1-\31\\"]',S)..'"'end;local a1=function(M)if M~=M or M<=-math.huge or M>=math.huge then error("unexpected number value '"..tostring(M).."'")end;return string.format("%.14g",M)end;local j={["nil"]=B,["table"]=v,["string"]=g,["number"]=a1,["boolean"]=tostring}e=function(M,z)local x=type(M)local a2=j[x]if a2 then return a2(M,z)end;error("unexpected type '"..x.."'")end;local a3=function(M)return e(M)end;local a4;local N=function(...)local _={}for a0=1,select("#",...)do _[select(a0,...)]=true end;return _ end;local L=N(" ","\t","\r","\n")local p=N(" ","\t","\r","\n","]","}",",")local a5=N("\\","/",'"',"b","f","n","r","t","u")local m=N("true","false","null")local a6={["true"]=true,["false"]=false,["null"]=nil}local a7=function(a8,a9,aa,ab)for a0=a9,#a8 do if aa[a8:sub(a0,a0)]~=ab then return a0 end end;return#a8+1 end;local ac=function(a8,a9,J)local ad=1;local ae=1;for a0=1,a9-1 do ae=ae+1;if a8:sub(a0,a0)=="\n"then ad=ad+1;ae=1 end end;error(string.format("%s at line %d col %d",J,ad,ae))end;local af=function(A)local a2=math.floor;if A<=0x7f then return string.char(A)elseif A<=0x7ff then return string.char(a2(A/64)+192,A%64+128)elseif A<=0xffff then return string.char(a2(A/4096)+224,a2(A%4096/64)+128,A%64+128)elseif A<=0x10ffff then return string.char(a2(A/262144)+240,a2(A%262144/4096)+128,a2(A%4096/64)+128,A%64+128)end;error(string.format("invalid unicode codepoint '%x'",A))end;local ag=function(ah)local ai=tonumber(ah:sub(1,4),16)local aj=tonumber(ah:sub(7,10),16)if aj then return af((ai-0xd800)*0x400+aj-0xdc00+0x10000)else return af(ai)end end;local ak=function(a8,a0)local _=""local al=a0+1;local Q=al;while al<=#a8 do local am=a8:byte(al)if am<32 then ac(a8,al,"control character in string")elseif am==92 then _=_..a8:sub(Q,al-1)al=al+1;local T=a8:sub(al,al)if T=="u"then local an=a8:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",al+1)or a8:match("^%x%x%x%x",al+1)or ac(a8,al-1,"invalid unicode escape in string")_=_..ag(an)al=al+#an else if not a5[T]then ac(a8,al-1,"invalid escape char '"..T.."' in string")end;_=_..P[T]end;Q=al+1 elseif am==34 then _=_..a8:sub(Q,al-1)return _,al+1 end;al=al+1 end;ac(a8,a0,"expected closing quote for string")end;local ao=function(a8,a0)local am=a7(a8,a0,p)local ah=a8:sub(a0,am-1)local A=tonumber(ah)if not A then ac(a8,a0,"invalid number '"..ah.."'")end;return A,am end;local ap=function(a8,a0)local am=a7(a8,a0,p)local aq=a8:sub(a0,am-1)if not m[aq]then ac(a8,a0,"invalid literal '"..aq.."'")end;return a6[aq],am end;local ar=function(a8,a0)local _={}local A=1;a0=a0+1;while 1 do local am;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="]"then a0=a0+1;break end;am,a0=a4(a8,a0)_[A]=am;A=A+1;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="]"then break end;if as~=","then ac(a8,a0,"expected ']' or ','")end end;return _,a0 end;local at=function(a8,a0)local _={}a0=a0+1;while 1 do local au,M;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="}"then a0=a0+1;break end;if a8:sub(a0,a0)~='"'then ac(a8,a0,"expected string for key")end;au,a0=a4(a8,a0)a0=a7(a8,a0,L,true)if a8:sub(a0,a0)~=":"then ac(a8,a0,"expected ':' after key")end;a0=a7(a8,a0+1,L,true)M,a0=a4(a8,a0)_[au]=M;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="}"then break end;if as~=","then ac(a8,a0,"expected '}' or ','")end end;return _,a0 end;local av={['"']=ak,["0"]=ao,["1"]=ao,["2"]=ao,["3"]=ao,["4"]=ao,["5"]=ao,["6"]=ao,["7"]=ao,["8"]=ao,["9"]=ao,["-"]=ao,["t"]=ap,["f"]=ap,["n"]=ap,["["]=ar,["{"]=at}a4=function(a8,a9)local as=a8:sub(a9,a9)local a2=av[as]if a2 then return a2(a8,a9)end;ac(a8,a9,"unexpected character '"..as.."'")end;local aw=function(a8)if type(a8)~="string"then error("expected argument of type string, got "..type(a8))end;local _,a9=a4(a8,a7(a8,1,L,true))a9=a7(a8,a9,L,true)if a9<=#a8 then ac(a8,a9,"trailing garbage")end;return _ end;
local lEncode, lDecode, lDigest = a3, aw, Z;
-------------------------------------------------------------------------------

-------------------------------------------------------------------------------
--! platoboost library

--! configuration
local service = 17861;  -- your service id, this is used to identify your service.
local secret = "669479b6-e495-47d1-abbc-a553edb03c36";  -- make sure to obfuscate this if you want to ensure security.
local useNonce = true;  -- use a nonce to prevent replay attacks and request tampering.

--! callbacks
local onMessage = function(message) end;

--! wait for game to load
repeat task.wait(1) until game:IsLoaded();

--! functions
local requestSending = false;
local fSetClipboard, fRequest, fStringChar, fToString, fStringSub, fOsTime, fMathRandom, fMathFloor, fGetHwid = setclipboard or toclipboard, request or http_request or syn_request, string.char, tostring, string.sub, os.time, math.random, math.floor, gethwid or function() return game:GetService("Players").LocalPlayer.UserId end
local cachedLink, cachedTime = "", 0;

--! pick host
local host = "https://api.platoboost.com";
local hostResponse = fRequest({
    Url = host .. "/public/connectivity",
    Method = "GET"
});
if hostResponse.StatusCode ~= 200 or hostResponse.StatusCode ~= 429 then
    host = "https://api.platoboost.net";
end

--!optimize 2
function cacheLink()
    if cachedTime + (10*60) < fOsTime() then
        local response = fRequest({
            Url = host .. "/public/start",
            Method = "POST",
            Body = lEncode({
                service = service,
                identifier = lDigest(fGetHwid())
            }),
            Headers = {
                ["Content-Type"] = "application/json"
            }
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

--!optimize 2
local generateNonce = function()
    local str = ""
    for _ = 1, 16 do
        str = str .. fStringChar(fMathFloor(fMathRandom() * (122 - 97 + 1)) + 97)
    end
    return str
end

--!optimize 1
for _ = 1, 5 do
    local oNonce = generateNonce();
    task.wait(0.2)
    if generateNonce() == oNonce then
        local msg = "platoboost nonce error.";
        onMessage(msg);
        error(msg);
    end
end

--!optimize 2
local copyLink = function()
    local success, link = cacheLink();
    
    if success then
        fSetClipboard(link);
    end
end

--!optimize 2
local redeemKey = function(key)
    local nonce = generateNonce();
    local endpoint = host .. "/public/redeem/" .. fToString(service);

    local body = {
        identifier = lDigest(fGetHwid()),
        key = key
    }

    if useNonce then
        body.nonce = nonce;
    end

    local response = fRequest({
        Url = endpoint,
        Method = "POST",
        Body = lEncode(body),
        Headers = {
            ["Content-Type"] = "application/json"
        }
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

--!optimize 2
local verifyKey = function(key)
    if requestSending == true then
        onMessage("a request is already being sent, please slow down.");
        return false;
    else
        requestSending = true;
    end

    local nonce = generateNonce();
    local endpoint = host .. "/public/whitelist/" .. fToString(service) .. "?identifier=" .. lDigest(fGetHwid()) .. "&key=" .. key;

    if useNonce then
        endpoint = endpoint .. "&nonce=" .. nonce;
    end

    local response = fRequest({
        Url = endpoint,
        Method = "GET",
    });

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

--!optimize 2
local getFlag = function(name)
    local nonce = generateNonce();
    local endpoint = host .. "/public/flag/" .. fToString(service) .. "?name=" .. name;

    if useNonce then
        endpoint = endpoint .. "&nonce=" .. nonce;
    end

    local response = fRequest({
        Url = endpoint,
        Method = "GET",
    });

    if response.StatusCode == 200 then
        local decoded = lDecode(response.Body);

        if decoded.success == true then
            if useNonce then
                if decoded.data.hash == lDigest(fToString(decoded.data.value) .. "-" .. nonce .. "-" .. secret) then
                    return decoded.data.value;
                else
                    onMessage("failed to verify integrity.");
                    return nil;
                end
            else
                return decoded.data.value;
            end
        else
            onMessage(decoded.message);
            return nil;
        end
    else
        return nil;
    end
end
-------------------------------------------------------------------------------
--// ==========================================
--// SIGMABOTG v1.0 | KEY SYSTEM (PLATOBOOST) + DANDY'S WORLD MOBILE HUB
--// ==========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local SKULL_ICON_ID = "7734058599"
local KEY_FILE = "sigmabotg_v1_key.txt"

local function getGuiContainer()
	if gethui then
		return gethui()
	end
	return CoreGui
end

--// ==========================================
--// KHỞI TẠO MENU CHÍNH SIGMABOTG v1.0
--// ==========================================
local function startSigmabotgHub()
	local Luna = loadstring(game:HttpGet("https://raw.nebulasoftworks.xyz/luna", true))()

	local existingGuis = {}
	for _, gui in ipairs(getGuiContainer():GetChildren()) do
		existingGuis[gui] = true
	end

	local Window = Luna:CreateWindow({
		Name = "sigmabotg",
		Subtitle = "v1.0 • Dandy's World Mobile",
		LogoID = SKULL_ICON_ID,
		LoadingEnabled = true,
		LoadingTitle = "sigmabotg v1.0",
		LoadingSubtitle = "Dandy's World • Stealth Edition",
		ConfigSettings = {
			RootFolder = nil,
			ConfigFolder = "sigmabotg_DW_v1"
		},
		KeySystem = false
	})

	local LunaGui = nil
	task.spawn(function()
		for _ = 1, 30 do
			for _, gui in ipairs(getGuiContainer():GetChildren()) do
				if not existingGuis[gui] and gui:IsA("ScreenGui") then
					LunaGui = gui
					return
				end
			end
			task.wait(0.1)
		end
	end)

	--// NÚT NỔI MOBILE (Đen pha Xám + Icon Đầu Lâu + Kéo Thả)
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
		Button.Image = "rbxassetid://" .. SKULL_ICON_ID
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
				dragging = true
				moved = false
				dragStart = input.Position
				startPos = Button.Position

				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then
						dragging = false
					end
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
				if delta.Magnitude > 6 then
					moved = true
				end
				Button.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end)

		Button.MouseButton1Click:Connect(function()
			if moved then return end
			if LunaGui then
				LunaGui.Enabled = not LunaGui.Enabled
			else
				pcall(function()
					local vim = game:GetService("VirtualInputManager")
					vim:SendKeyEvent(true, Enum.KeyCode.K, false, game)
					task.wait(0.05)
					vim:SendKeyEvent(false, Enum.KeyCode.K, false, game)
				end)
			end
		end)
	end

	createMobileToggle()

	--// TRẠNG THÁI & HÀM HỖ TRỢ
	local State = {
		TwistedESP = false,
		TwistedTracers = false,
		MachineESP = false,
		ItemESP = false,
		PlayerESP = false,
		ElevatorESP = false,
		Fullbright = false,
		CustomFOV = false,
		FOVValue = 90,
		FPSBoost = false,

		TPWalk = false,
		TPWalkSpeed = 12,
		MobileFly = false,
		FlySpeed = 35,
		Noclip = false,
		InfJump = false,
		AutoSprint = false,

		ItemAura = false,
		ItemAuraRange = 24,
		IgnoreFakeItems = true,
		InstantInteract = false,
		AutoSkillCheck = false,
		TwistedAlert = false,
		AlertDistance = 30,

		UseTweenTP = true,
		TweenSpeed = 95,
		AntiAFK = true,
	}

	local OriginalLighting = {
		Brightness = Lighting.Brightness,
		ClockTime = Lighting.ClockTime,
		FogEnd = Lighting.FogEnd,
		GlobalShadows = Lighting.GlobalShadows,
		Ambient = Lighting.Ambient,
	}

	local TracerLines = {}
	local function clearTracers()
		for _, line in pairs(TracerLines) do
			pcall(function() line:Remove() end)
		end
		TracerLines = {}
	end

	local function isFakeItem(obj)
		if not obj then return false end
		if string.find(string.lower(obj.Name), "fake") then
			return true
		end
		for _, desc in ipairs(obj:GetDescendants()) do
			if string.find(string.lower(desc.Name), "fake") then
				return true
			end
			if desc:IsA("ProximityPrompt") then
				local objText = string.lower(desc.ObjectText or "")
				local actText = string.lower(desc.ActionText or "")
				if string.find(objText, "fake") or string.find(actText, "fake") then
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
			hl.Name = name
			hl.Adornee = obj
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillTransparency = 0.58
			hl.OutlineTransparency = 0
			hl.Parent = obj
		end
		hl.FillColor = fillColor
		hl.OutlineColor = outlineColor or fillColor

		if labelText then
			local adornee = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
			local bb = obj:FindFirstChild(name .. "_Tag")
			if adornee and not bb then
				bb = Instance.new("BillboardGui")
				bb.Name = name .. "_Tag"
				bb.Adornee = adornee
				bb.Size = UDim2.new(0, 150, 0, 34)
				bb.StudsOffset = Vector3.new(0, 3, 0)
				bb.AlwaysOnTop = true
				bb.Parent = obj

				local tl = Instance.new("TextLabel")
				tl.Name = "Label"
				tl.Size = UDim2.new(1, 0, 1, 0)
				tl.BackgroundTransparency = 1
				tl.Text = labelText
				tl.TextColor3 = fillColor
				tl.TextStrokeTransparency = 0.25
				tl.TextScaled = true
				tl.Font = Enum.Font.GothamBold
				tl.Parent = bb
			elseif bb and bb:FindFirstChild("Label") then
				bb.Label.Text = labelText
				bb.Label.TextColor3 = fillColor
			end
		end
	end

	local function clearESPByName(tagName)
		for _, desc in ipairs(workspace:GetDescendants()) do
			if desc.Name == tagName or desc.Name == (tagName .. "_Tag") then
				desc:Destroy()
			end
		end
	end

	local function getCurrentRooms()
		local currentRoom = workspace:FindFirstChild("CurrentRoom")
		if not currentRoom then return {} end
		return currentRoom:GetChildren()
	end

	local function stealthTeleport(targetCFrame)
		local char = LocalPlayer.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if not hrp or not targetCFrame then return end

		if State.UseTweenTP then
			local dist = (targetCFrame.Position - hrp.Position).Magnitude
			local duration = math.clamp(dist / math.max(State.TweenSpeed, 20), 0.1, 3.5)
			local tween = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = targetCFrame })
			tween:Play()
		else
			hrp.CFrame = targetCFrame
		end
	end

	--// THÔNG BÁO & CÁC TAB
	Luna:Notification({
		Title = "sigmabotg v1.0",
		Icon = "skull",
		ImageSource = "Lucide",
		Content = "Xác thực Platoboost thành công! Chạm icon đầu lâu bên trái để ẩn/hiện menu."
	})

	Window:CreateHomeTab({
		SupportedExecutors = { "Delta", "Codex", "Arceus X", "Hydrogen", "Fluxus", "Wave", "Synapse Z" },
		DiscordInvite = "",
		Icon = 1
	})

	-- TAB 1: ESP & QUAN SÁT
	local ESPTab = Window:CreateTab({ Name = "ESP & Quan sát", Icon = "eye", ImageSource = "Lucide", ShowTitle = true })
	ESPTab:CreateSection("Định vị đối tượng")

	ESPTab:CreateToggle({
		Name = "Twisted ESP (Quái + Khoảng cách)",
		Description = "Hiện viền đỏ, tên và khoảng cách Twisted",
		CurrentValue = false,
		Callback = function(Value)
			State.TwistedESP = Value
			if not Value then clearESPByName("SBG_TwistedESP") end
		end
	}, "TwistedESP")

	ESPTab:CreateToggle({
		Name = "Twisted Tracers (Đường kẻ tới Quái)",
		Description = "Kẻ đường chỉ hướng tới Twisted",
		CurrentValue = false,
		Callback = function(Value)
			State.TwistedTracers = Value
			if not Value then clearTracers() end
		end
	}, "TwistedTracers")

	ESPTab:CreateToggle({
		Name = "Machine ESP (Máy Ichor)",
		Description = "Cam = chưa xong | Xanh lá = đã hoàn thành",
		CurrentValue = false,
		Callback = function(Value)
			State.MachineESP = Value
			if not Value then clearESPByName("SBG_MachineESP") end
		end
	}, "MachineESP")

	ESPTab:CreateToggle({
		Name = "Item / Tape / Capsule ESP",
		Description = "Vàng = Item thật | Xám = [FAKE]",
		CurrentValue = false,
		Callback = function(Value)
			State.ItemESP = Value
			if not Value then clearESPByName("SBG_ItemESP") end
		end
	}, "ItemESP")

	ESPTab:CreateToggle({
		Name = "Player ESP (Đồng đội)",
		Description = "Hiện vị trí & tên các Toon khác",
		CurrentValue = false,
		Callback = function(Value)
			State.PlayerESP = Value
			if not Value then clearESPByName("SBG_PlayerESP") end
		end
	}, "PlayerESP")

	ESPTab:CreateToggle({
		Name = "Elevator ESP (Thang máy)",
		Description = "Đánh dấu vị trí Thang máy màu xám bạc",
		CurrentValue = false,
		Callback = function(Value)
			State.ElevatorESP = Value
			if not Value then clearESPByName("SBG_ElevatorESP") end
		end
	}, "ElevatorESP")

	ESPTab:CreateSection("Ánh sáng, Camera & Hiệu năng")

	ESPTab:CreateToggle({
		Name = "Fullbright & Chống Blackout",
		Description = "Xóa bóng tối và sương mù khi cúp điện",
		CurrentValue = false,
		Callback = function(Value)
			State.Fullbright = Value
			if not Value then
				Lighting.Brightness = OriginalLighting.Brightness
				Lighting.ClockTime = OriginalLighting.ClockTime
				Lighting.FogEnd = OriginalLighting.FogEnd
				Lighting.GlobalShadows = OriginalLighting.GlobalShadows
				Lighting.Ambient = OriginalLighting.Ambient
			end
		end
	}, "FullbrightToggle")

	ESPTab:CreateToggle({
		Name = "Mở rộng góc nhìn (Custom FOV)",
		Description = "Tăng tầm nhìn trên màn hình Mobile",
		CurrentValue = false,
		Callback = function(Value)
			State.CustomFOV = Value
			if not Value and Camera then Camera.FieldOfView = 70 end
		end
	}, "CustomFOVToggle")

	ESPTab:CreateSlider({
		Name = "Độ rộng FOV",
		Range = {70, 120},
		Increment = 1,
		CurrentValue = 90,
		Callback = function(Value) State.FOVValue = Value end
	}, "FOVSlider")

	ESPTab:CreateToggle({
		Name = "Tăng FPS (Giảm lag Mobile)",
		Description = "Tắt bóng đổ & hiệu ứng nặng",
		CurrentValue = false,
		Callback = function(Value)
			State.FPSBoost = Value
			if Value then
				Lighting.GlobalShadows = false
				for _, v in ipairs(workspace:GetDescendants()) do
					if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
				end
			end
		end
	}, "FPSBoostToggle")

	-- TAB 2: LÁCH ANTI-CHEAT
	local MoveTab = Window:CreateTab({ Name = "Lách Anti-Cheat", Icon = "skull", ImageSource = "Lucide", ShowTitle = true })
	MoveTab:CreateSection("TPWalk (Không đụng Humanoid.WalkSpeed)")

	MoveTab:CreateToggle({
		Name = "Bật TPWalk (Chạy lách Anti-Cheat)",
		Description = "Dịch chuyển mượt theo CFrame khi đẩy Joystick/WASD",
		CurrentValue = false,
		Callback = function(Value) State.TPWalk = Value end
	}, "TPWalkToggle")

	MoveTab:CreateSlider({
		Name = "Tốc độ TPWalk cộng thêm",
		Range = {2, 45},
		Increment = 1,
		CurrentValue = 12,
		Callback = function(Value) State.TPWalkSpeed = Value end
	}, "TPWalkSlider")

	MoveTab:CreateSection("Bay lượn & Né tránh")

	MoveTab:CreateToggle({
		Name = "Mobile Fly (Bay theo hướng Camera)",
		Description = "Đẩy Joystick để bay theo góc nhìn",
		CurrentValue = false,
		Callback = function(Value)
			State.MobileFly = Value
			local char = LocalPlayer.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			if hum then hum.PlatformStand = Value end
			if not Value and hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
		end
	}, "MobileFlyToggle")

	MoveTab:CreateSlider({
		Name = "Tốc độ Fly",
		Range = {15, 100},
		Increment = 1,
		CurrentValue = 35,
		Callback = function(Value) State.FlySpeed = Value end
	}, "FlySpeedSlider")

	MoveTab:CreateToggle({
		Name = "Noclip (Đi xuyên tường)",
		Description = "Thoát kẹt góc khi bị Twisted đuổi",
		CurrentValue = false,
		Callback = function(Value)
			State.Noclip = Value
			if not Value and LocalPlayer.Character then
				for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
					if part:IsA("BasePart") then part.CanCollide = true end
				end
			end
		end
	}, "NoclipToggle")

	MoveTab:CreateToggle({
		Name = "Infinite Jump (Nhảy vô hạn)",
		Description = "Hỗ trợ nút nhảy cảm ứng Mobile",
		CurrentValue = false,
		Callback = function(Value) State.InfJump = Value end
	}, "InfJumpToggle")

	MoveTab:CreateToggle({
		Name = "Auto Sprint (Tự động giữ chạy)",
		Description = "Tự gửi tín hiệu Shift khi di chuyển",
		CurrentValue = false,
		Callback = function(Value)
			State.AutoSprint = Value
			if not Value then
				pcall(function()
					game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
				end)
			end
		end
	}, "AutoSprintToggle")

	-- TAB 3: AURA & TỰ ĐỘNG
	local AutoTab = Window:CreateTab({ Name = "Aura & Tự động", Icon = "sparkles", ImageSource = "Lucide", ShowTitle = true })
	AutoTab:CreateSection("Item Aura thông minh")

	AutoTab:CreateToggle({
		Name = "Item Aura (Tự động nhặt)",
		Description = "Tự nhặt mọi Item/Tape/Capsule trong phạm vi",
		CurrentValue = false,
		Callback = function(Value) State.ItemAura = Value end
	}, "ItemAuraToggle")

	AutoTab:CreateToggle({
		Name = "Ngoại trừ Item có chữ 'fake'",
		Description = "Bỏ qua đồ giả/bẫy có chữ fake bên trong",
		CurrentValue = true,
		Callback = function(Value) State.IgnoreFakeItems = Value end
	}, "IgnoreFakeToggle")

	AutoTab:CreateSlider({
		Name = "Bán kính Item Aura (Studs)",
		Range = {10, 45},
		Increment = 1,
		CurrentValue = 24,
		Callback = function(Value) State.ItemAuraRange = Value end
	}, "ItemAuraRangeSlider")

	AutoTab:CreateSection("Hỗ trợ thao tác & Cảnh báo")

	AutoTab:CreateToggle({
		Name = "Instant Interact (Nhặt/Sửa tức thì)",
		Description = "Giảm thời gian giữ nút về 0 trên cảm ứng",
		CurrentValue = false,
		Callback = function(Value)
			State.InstantInteract = Value
			if Value then
				for _, prompt in ipairs(workspace:GetDescendants()) do
					if prompt:IsA("ProximityPrompt") then prompt.HoldDuration = 0 end
				end
			end
		end
	}, "InstantInteractToggle")

	AutoTab:CreateToggle({
		Name = "Auto Skill Check (Sửa máy)",
		Description = "Tự căn khi thanh Skill Check chạy vào vùng chuẩn",
		CurrentValue = false,
		Callback = function(Value) State.AutoSkillCheck = Value end
	}, "AutoSkillCheckToggle")

	AutoTab:CreateToggle({
		Name = "Cảnh báo Twisted ở gần",
		Description = "Thông báo ngay khi quái áp sát",
		CurrentValue = false,
		Callback = function(Value) State.TwistedAlert = Value end
	}, "TwistedAlertToggle")

	AutoTab:CreateSlider({
		Name = "Khoảng cách cảnh báo (Studs)",
		Range = {15, 65},
		Increment = 1,
		CurrentValue = 30,
		Callback = function(Value) State.AlertDistance = Value end
	}, "AlertDistSlider")

	-- TAB 4: DỊCH CHUYỂN
	local TPTab = Window:CreateTab({ Name = "Dịch chuyển", Icon = "compass", ImageSource = "Lucide", ShowTitle = true })
	TPTab:CreateSection("Cấu hình Dịch chuyển")

	TPTab:CreateToggle({
		Name = "Dùng TweenTP (Lướt mượt)",
		Description = "Lướt tới mục tiêu để né Anti-Cheat",
		CurrentValue = true,
		Callback = function(Value) State.UseTweenTP = Value end
	}, "TweenTPToggle")

	TPTab:CreateSlider({
		Name = "Tốc độ lướt TweenTP",
		Range = {30, 180},
		Increment = 5,
		CurrentValue = 95,
		Callback = function(Value) State.TweenSpeed = Value end
	}, "TweenSpeedSlider")

	TPTab:CreateSection("Điểm đến nhanh")

	TPTab:CreateButton({
		Name = "TP tới Máy Ichor chưa xong gần nhất",
		Description = "Tự tìm máy chưa hoàn thành trong CurrentRoom",
		Callback = function()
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
								if dist < closestDist then
									closestDist = dist
									closestPos = part.CFrame + Vector3.new(0, 3, 4)
								end
							end
						end
					end
				end
			end
			if closestPos then stealthTeleport(closestPos)
			else Luna:Notification({ Title = "sigmabotg", Icon = "skull", ImageSource = "Lucide", Content = "Không còn máy nào chưa xong!" }) end
		end
	})

	TPTab:CreateButton({
		Name = "TP tới Item thật gần nhất (Bỏ Fake)",
		Description = "Tìm Item/Tape/Capsule không có chữ 'fake'",
		Callback = function()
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
								if dist < closestDist then
									closestDist = dist
									closestPos = part.CFrame + Vector3.new(0, 3, 0)
								end
							end
						end
					end
				end
			end
			if closestPos then stealthTeleport(closestPos)
			else Luna:Notification({ Title = "sigmabotg", Icon = "skull", ImageSource = "Lucide", Content = "Không tìm thấy Item thật nào!" }) end
		end
	})

	TPTab:CreateButton({
		Name = "TP về Thang máy (Elevator)",
		Description = "Chạy nhanh về thang máy khi mở cửa 30s",
		Callback = function()
			local elevator = workspace:FindFirstChild("Elevator", true) or workspace:FindFirstChild("Elevators", true)
			if elevator then
				local target = elevator:IsA("Model") and (elevator.PrimaryPart or elevator:FindFirstChildWhichIsA("BasePart")) or elevator
				if target and target:IsA("BasePart") then
					stealthTeleport(target.CFrame + Vector3.new(0, 4, 0))
					return
				end
			end
			Luna:Notification({ Title = "sigmabotg", Icon = "skull", ImageSource = "Lucide", Content = "Chưa tìm thấy Thang máy ở tầng này!" })
		end
	})

	TPTab:CreateButton({
		Name = "Né khẩn cấp (+25 Studs lên cao)",
		Description = "Nhảy lên cao tạm thời để cắt đuôi Twisted",
		Callback = function()
			local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			if hrp then hrp.CFrame = hrp.CFrame + Vector3.new(0, 25, 0) end
		end
	})

	-- TAB 5: CÀI ĐẶT
	local SettingsTab = Window:CreateTab({ Name = "Cài đặt", Icon = "settings", ImageSource = "Material", ShowTitle = true })
	SettingsTab:CreateSection("Tiện ích chung")

	SettingsTab:CreateToggle({
		Name = "Chống Kick AFK (Anti-AFK)",
		Description = "Giữ kết nối khi treo máy",
		CurrentValue = true,
		Callback = function(Value) State.AntiAFK = Value end
	}, "AntiAFKToggle")

	SettingsTab:CreateBind({
		Name = "Phím ẩn/hiện Menu (PC)",
		Description = "Trên Mobile dùng nút đầu lâu đen-xám bên trái",
		CurrentBind = "K",
		HoldToInteract = false,
		Callback = function() end,
		OnChangedCallback = function(Bind) Window.Bind = Bind end
	}, "WindowMenuBind")

	SettingsTab:CreateButton({
		Name = "Xóa toàn bộ ESP & Tracers",
		Description = "Dọn dẹp toàn bộ Highlight, nhãn tên và đường kẻ",
		Callback = function()
			clearESPByName("SBG_TwistedESP")
			clearESPByName("SBG_MachineESP")
			clearESPByName("SBG_ItemESP")
			clearESPByName("SBG_PlayerESP")
			clearESPByName("SBG_ElevatorESP")
			clearTracers()
		end
	})

	SettingsTab:CreateButton({
		Name = "Rejoin Server (Vào lại phòng)",
		Description = "Kết nối lại server hiện tại",
		Callback = function()
			pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
			end)
		end
	})

	SettingsTab:BuildThemeSection()
	SettingsTab:BuildConfigSection()

	--// VÒNG LẶP ESP & CẢNH BÁO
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
								if dist < nearestDist then
									nearestDist = dist
									nearestMonster = m.Name
								end
								if State.TwistedESP then
									local label = hrp and (m.Name .. " [" .. dist .. "m]") or m.Name
									addHighlight(m, "SBG_TwistedESP", Color3.fromRGB(220, 55, 65), Color3.fromRGB(200, 200, 210), label)
								end
							end
						end
					end
				end

				if State.TwistedAlert and nearestMonster and nearestDist <= State.AlertDistance and (tick() - lastAlertTime > 4) then
					lastAlertTime = tick()
					Luna:Notification({
						Title = "Cảnh báo Twisted!",
						Icon = "skull",
						ImageSource = "Lucide",
						Content = nearestMonster .. " chỉ cách bạn " .. nearestDist .. " studs!"
					})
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
							local col = isDone and Color3.fromRGB(75, 220, 120) or Color3.fromRGB(255, 175, 45)
							addHighlight(gen, "SBG_MachineESP", col, Color3.fromRGB(255, 255, 255), isDone and "Máy (Xong)" or "Máy Ichor")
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
							local col = fake and Color3.fromRGB(120, 120, 130) or Color3.fromRGB(255, 230, 70)
							local label = fake and ("[FAKE] " .. it.Name) or it.Name
							addHighlight(it, "SBG_ItemESP", col, Color3.fromRGB(255, 255, 255), label)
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
				if elevator then
					addHighlight(elevator, "SBG_ElevatorESP", Color3.fromRGB(190, 190, 200), Color3.fromRGB(255, 255, 255), "Thang máy")
				end
			end
		end
	end)

	--// VÒNG LẶP ITEM AURA & SKILL CHECK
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
					local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
					if not playerGui then return end
					local skillGui = playerGui:FindFirstChild("SkillCheckPromptGui", true) or playerGui:FindFirstChild("SkillCheck", true)
					if skillGui and skillGui.Visible then
						local marker = skillGui:FindFirstChild("Marker", true) or skillGui:FindFirstChild("Line", true)
						local gold = skillGui:FindFirstChild("GoldArea", true) or skillGui:FindFirstChild("SuccessArea", true)
						if marker and gold then
							local mPos = marker.AbsolutePosition.X
							local gStart = gold.AbsolutePosition.X
							local gEnd = gStart + gold.AbsoluteSize.X
							if mPos >= gStart and mPos <= gEnd then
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

	--// VÒNG LẶP TPWALK, MOBILE FLY, TRACERS, FOV
	RunService.Heartbeat:Connect(function(dt)
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local hrp = char and char:FindFirstChild("HumanoidRootPart")

		if State.TPWalk and hum and hrp and not State.MobileFly then
			if hum.MoveDirection.Magnitude > 0 then
				hrp.CFrame = hrp.CFrame + (hum.MoveDirection * State.TPWalkSpeed * dt)
			end
		end

		if State.MobileFly and hum and hrp and Camera then
			hrp.AssemblyLinearVelocity = Vector3.zero
			if hum.MoveDirection.Magnitude > 0 then
				local camLook = Camera.CFrame.LookVector
				local moveVec = (hum.MoveDirection + Vector3.new(0, camLook.Y, 0)).Unit
				hrp.CFrame = hrp.CFrame + (moveVec * State.FlySpeed * dt)
			end
		end

		if State.AutoSprint and hum and hum.MoveDirection.Magnitude > 0 then
			pcall(function()
				game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
			end)
		end

		if State.CustomFOV and Camera then
			Camera.FieldOfView = State.FOVValue
		end

		if State.Fullbright then
			Lighting.Brightness = 2
			Lighting.ClockTime = 14
			Lighting.FogEnd = 100000
			Lighting.GlobalShadows = false
			Lighting.Ambient = Color3.fromRGB(185, 185, 190)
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
								line.Thickness = 1.6
								line.Color = Color3.fromRGB(220, 65, 75)
								line.Transparency = 0.85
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
			if not activeMonsters[m] then
				pcall(function() line:Remove() end)
				TracerLines[m] = nil
			end
		end
	end)

	RunService.Stepped:Connect(function()
		if State.Noclip and LocalPlayer.Character then
			for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
				if part:IsA("BasePart") and part.CanCollide then
					part.CanCollide = false
				end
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
		if State.InstantInteract and obj:IsA("ProximityPrompt") then
			obj.HoldDuration = 0
		end
	end)

	LocalPlayer.Idled:Connect(function()
		if State.AntiAFK then
			pcall(function()
				local vu = game:GetService("VirtualUser")
				vu:CaptureController()
				vu:ClickButton2(Vector2.new())
			end)
		end
	end)

	Luna:LoadAutoloadConfig()
end

--// ==========================================
--// KIỂM TRA KEY ĐÃ LƯU TRƯỚC KHI HIỆN BẢNG KEY
--// ==========================================
local savedKey = (isfile and isfile(KEY_FILE)) and readfile(KEY_FILE) or ""
if savedKey ~= "" then
	local ok, valid = pcall(function()
		return verifyKey(savedKey)
	end)
	if ok and valid == true then
		startSigmabotgHub()
		return
	end
end

--// ==========================================
--// GIAO DIỆN NHẬP KEY PLATOBOOST (ĐEN PHA XÁM - MOBILE)
--// ==========================================
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "sigmabotg_PlatoboostKey"
KeyGui.ResetOnSpawn = false
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGui.Parent = getGuiContainer()

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 330, 0, 210)
Frame.Position = UDim2.new(0.5, -165, 0.5, -105)
Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Frame.Parent = KeyGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(80, 80, 92)
Stroke.Thickness = 1.6
Stroke.Parent = Frame

local SkullIcon = Instance.new("ImageLabel")
SkullIcon.Size = UDim2.new(0, 26, 0, 26)
SkullIcon.Position = UDim2.new(0, 14, 0, 12)
SkullIcon.BackgroundTransparency = 1
SkullIcon.Image = "rbxassetid://" .. SKULL_ICON_ID
SkullIcon.ImageColor3 = Color3.fromRGB(215, 215, 225)
SkullIcon.Parent = Frame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -55, 0, 28)
Title.Position = UDim2.new(0, 46, 0, 11)
Title.BackgroundTransparency = 1
Title.Text = "sigmabotg v1.0 • Key System"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(230, 230, 240)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = Frame

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -28, 0, 24)
Status.Position = UDim2.new(0, 14, 0, 44)
Status.BackgroundTransparency = 1
Status.Text = "Bấm 'Lấy Key' để copy link Platoboost"
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.TextColor3 = Color3.fromRGB(150, 150, 165)
Status.Font = Enum.Font.Gotham
Status.TextSize = 12
Status.Parent = Frame

onMessage = function(msg)
	if Status and Status.Parent then
		Status.Text = tostring(msg)
	end
end

local Box = Instance.new("TextBox")
Box.Size = UDim2.new(1, -28, 0, 40)
Box.Position = UDim2.new(0, 14, 0, 78)
Box.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
Box.TextColor3 = Color3.fromRGB(240, 240, 245)
Box.PlaceholderText = "Dán Key Platoboost tại đây..."
Box.PlaceholderColor3 = Color3.fromRGB(120, 120, 132)
Box.Text = ""
Box.ClearTextOnFocus = false
Box.Font = Enum.Font.Gotham
Box.TextSize = 14
Box.Parent = Frame
Instance.new("UICorner", Box).CornerRadius = UDim.new(0, 8)

local GetBtn = Instance.new("TextButton")
GetBtn.Size = UDim2.new(0.44, 0, 0, 40)
GetBtn.Position = UDim2.new(0.045, 0, 0, 136)
GetBtn.BackgroundColor3 = Color3.fromRGB(44, 44, 52)
GetBtn.TextColor3 = Color3.fromRGB(235, 235, 242)
GetBtn.Text = "Lấy Key"
GetBtn.Font = Enum.Font.GothamBold
GetBtn.TextSize = 14
GetBtn.Parent = Frame
Instance.new("UICorner", GetBtn).CornerRadius = UDim.new(0, 8)

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0.44, 0, 0, 40)
CheckBtn.Position = UDim2.new(0.515, 0, 0, 136)
CheckBtn.BackgroundColor3 = Color3.fromRGB(72, 72, 84)
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Text = "Xác nhận"
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 14
CheckBtn.Parent = Frame
Instance.new("UICorner", CheckBtn).CornerRadius = UDim.new(0, 8)

GetBtn.MouseButton1Click:Connect(function()
	Status.Text = "Đang lấy link Platoboost..."
	pcall(copyLink)
	Status.Text = "Đã copy link! Dán vào trình duyệt để lấy Key."
end)

CheckBtn.MouseButton1Click:Connect(function()
	local inputKey = Box.Text
	if inputKey == "" then
		Status.Text = "Vui lòng nhập Key!"
		return
	end
	Status.Text = "Đang xác thực với Platoboost..."
	local ok, valid = pcall(function()
		return verifyKey(inputKey)
	end)
	if ok and valid == true then
		if writefile then
			pcall(writefile, KEY_FILE, inputKey)
		end
		KeyGui:Destroy()
		startSigmabotgHub()
	else
		Status.Text = "Key không hợp lệ hoặc đã hết hạn!"
	end
end)