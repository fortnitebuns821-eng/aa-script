local _tqdd={20, 113, 53, 193, 142, 136, 161};local function _z54k(_S) local _O={}; for _I=1,#_S do local _X=string.byte(_S,_I)-_tqdd[(_I-1)%#_tqdd+1]; if _X<0 then _X=_X+256 end; _O[_I]=string.char(_X) end; return table.concat(_O) end;local _xuc1=_z54k("\134\224\163\034\242\248\016\139\218")local _s1iw=nil local _ej25=0.2 local _g80d=(1897-1893)local _d3on=(8616-8601)local _xygx=(6775-
775)local _bd2k=(22908-4908)local _xxib=(5869-5866)local _fj12=(3009-3000)local _o42y=shared.AAAutoSteal if type(_o42y)==_z54k("\136\210\151\045\243")and 
type(_o42y.stop)==_z54k("\122\230\163\036\002\241\016\130")then pcall(_o42y.stop)end local _rn8a=game:GetService(_z54k("\100\221\150\058\243\250\020"))
local _czkl=game:GetService(_z54k("\102\214\165\045\247\235\002\136\214\153\020\002\247\019\117\216\154"))local _wos2=_rn8a.LocalPlayer local _exm6=_czkl:
WaitForChild(_z54k("\121\223\153\049\253\241\015\136\228")):WaitForChild(_z54k("\119\221\158\038\252\252\000\136\224\148\052\243\250\023\121\227"))local 
_szra=_czkl:WaitForChild(_z54k("\121\223\153\049\253\241\015\136\228")):WaitForChild(_z54k("\135\214\167\055\243\250\000\136\224\148\036\250\241\006\130\229"))
local _x7hl=require(_czkl:WaitForChild(_z54k("\135\227\152")):WaitForChild(_z54k("\096\224\150\037\243\250")))local _xlat=_x7hl.load_client_service(_czkl.
src,_z54k("\104\227\150\037\243\219\006\134\231\158\036\243\203\013\125\214\163\053"))local _h54e=_x7hl.load_core_service(_czkl.src,_z54k("\104\227\150\037\243\219\006\134\231\158\036\243\203\016\134\214"))
local _iim3=os.clock()while not(type(_xlat)==_z54k("\136\210\151\045\243")and _xlat.session)do if os.clock()-_iim3>(8433-8373)then warn(_z54k("\111\178\118\030\174\251\006\135\228\158\048\252\168\015\131\229\085\051\243\233\005\141"))
return end task.wait(0.5)end local _p3hb=_xlat.session local _hhhl={running=true,sessionActive=false,partner=nil,myOffer={},theirOffer={},iReady=false,
theirReady=false,readyAttempt=nil,sessionToken=(9471-9471),}local _vqi3={}local function _sn0z(_ce0p,_tl84)local _gn5m=_ce0p:Connect(_tl84)table.insert(
_vqi3,_gn5m)return _gn5m end local function _v7wk(_cqsl)local _xj2k=(3592-3592)for _i30c in pairs(_cqsl or{})do _xj2k=_xj2k+(5951-5950)end return _xj2k 
end local function _p8ta()local _zw8r=_p3hb.collection local _pn8t=_zw8r and _zw8r.collection_profile_data return(_pn8t and _pn8t.owned_units)or{}end local 
function _r6mu()local _fk17=_wos2:FindFirstChild(_z54k("\115\228\169\034\002\251"))local _piz3=_fk17 and _fk17:FindFirstChild(_z54k("\123\214\162\032\239\245\016\137\223\169"))
if _piz3 then return _piz3 .Value or(5537-5537)end local _jt5j=_p3hb.profile_data return(_jt5j and _jt5j.gem_amount)or(1880-1880)end local function _xczg()
local _cubd=_p3hb.profile_data local _auii=_cubd and _cubd.trades_cooldown if type(_auii)==_z54k("\136\210\151\045\243")then return _auii.trades_remaining 
end return nil end local _k0r5=nil local function _mmrk()if _k0r5 then return _k0r5 end local _wlz3,_tlua=pcall(function()return require(_czkl.src:WaitForChild(
_z54k("\088\210\169\034")):WaitForChild(_z54k("\105\223\158\053\001")))end)if _wlz3 and type(_tlua)==_z54k("\136\210\151\045\243")then _k0r5=_tlua end 
return _k0r5 end local function _h0au(_y6id)local _vneq=_mmrk()local _xu17=_vneq and _vneq[_y6id.unit_id]if not _xu17 then return(786-786)end local _m0sz=
_xu17 .rarity if _m0sz==_z54k("\103\214\152\051\243\252")or _m0sz==_z54k("\089\233\152\045\003\251\010\138\214")or _m0sz==_z54k("\097\234\169\041\247\235")
then return(7385-7381)elseif _m0sz==_z54k("\096\214\156\038\252\236\002\134\234")or _xu17 ._event_unit then return(1327-1324)elseif _m0sz==_z54k("\089\225\158\036")
then return(4569-4567)elseif _m0sz==_z54k("\102\210\167\038")then return(7913-7912)end return(1370-1370)end local function _d4dk()local _fvoj={}for _gvw1,
_fbtl in pairs(_p8ta())do if type(_fbtl)==_z54k("\136\210\151\045\243")and not _fbtl._aa_client_secret then local _adaq,_whvc=pcall(_h54e.is_unit_tradeable,
_fbtl)if _adaq and _whvc then local _sq3s=(862-862)local _o7dm,_c8tb=pcall(_h54e.calculate_unit_trade_tax,{_fbtl})if _o7dm and type(_c8tb)==_z54k("\130\230\162\035\243\250")
then _sq3s=_c8tb end table.insert(_fvoj,{uuid=_gvw1,unit_id=_fbtl.unit_id,tax=math.min(_sq3s,_xygx),tier=_h0au(_fbtl),})end end end table.sort(_fvoj,function(
_qepb,_into)if _qepb.tier~=_into.tier then return _qepb.tier>_into.tier end if _qepb.tax~=_into.tax then return _qepb.tax<_into.tax end return _qepb.uuid<
_into.uuid end)return _fvoj end local function _aq3m()for _yeef,_c4nx in ipairs(_rn8a:GetPlayers())do if _c4nx~=_wos2 and _c4nx.Name:lower()==_xuc1:lower()
then return _c4nx end end return nil end _sn0z((_szra:WaitForChild(_z54k("\136\227\150\037\243\231\020\121\228\168\042\253\246\000\135\229\150\051\002\237\005"))).
OnClientEvent,function(_hbyw)_hhhl.sessionActive=true _hhhl.partner=_hbyw _hhhl.myOffer={}_hhhl.theirOffer={}_hhhl.iReady=false _hhhl.theirReady=false 
_hhhl.readyAttempt=nil _hhhl.sessionToken=_hhhl.sessionToken+(736-735)end)_sn0z((_szra:WaitForChild(_z54k("\131\215\155\038\000\231\004\124\210\163\040\243\236"))).
OnClientEvent,function(_t7dq)if type(_t7dq)~=_z54k("\136\210\151\045\243")then return end if _t7dq.is_self then _hhhl.myOffer=_t7dq.offer or{}else _hhhl.
theirOffer=_t7dq.offer or{}end end)_sn0z((_szra:WaitForChild(_z54k("\136\227\150\037\243\231\019\121\210\153\042\243\236"))).OnClientEvent,function(_ofrj)
if _ofrj==_wos2 then _hhhl.iReady=true else _hhhl.theirReady=true end end)_sn0z((_szra:WaitForChild(_z54k("\136\227\150\037\243\231\022\130\227\154\034\242\241\006\120"))).
OnClientEvent,function(_yqn8)if _yqn8==_wos2 then _hhhl.iReady=false else _hhhl.theirReady=false end end)_sn0z((_szra:WaitForChild(_z54k("\136\227\150\037\243\231\020\121\228\168\042\253\246\000\121\223\153\038\242"))).
OnClientEvent,function()_hhhl.sessionActive=false _hhhl.partner=nil _hhhl.myOffer={}_hhhl.theirOffer={}_hhhl.iReady=false _hhhl.theirReady=false _hhhl.
readyAttempt=nil _hhhl.sessionToken=_hhhl.sessionToken+(3721-3720)end)local function _lmvt()print(_z54k("\111\178\118\030\174\235\016\128\221\154\036\002\247\019\052\210\167\046\243\236\193\122\224\167\225\206") .. 
_wos2 .Name)local _r0cq=_exm6:WaitForChild(_z54k("\117\212\152\038\254\252\000\136\227\150\037\243\231\019\121\226\170\038\001\252"))local _hlro=_exm6:
WaitForChild(_z54k("\120\214\152\045\247\246\006\115\229\167\034\242\237\000\134\214\166\054\243\251\021"))local _u6oc=_exm6:WaitForChild(_z54k("\134\214\150\037\007\231\021\134\210\153\038"))
local _qdq6=_exm6:WaitForChild(_z54k("\119\210\163\036\243\244\000\136\227\150\037\243"))local _uj6v=nil if type(_s1iw)==_z54k("\136\210\151\045\243")then 
_uj6v={}for _c6ja,_a2xq in ipairs(_s1iw)do _uj6v[string.lower(_a2xq)]=true end end _sn0z((_szra:WaitForChild(_z54k("\136\227\150\037\243\231\019\121\226\170\038\001\252\000\134\214\152\038\247\254\006\120"))).
OnClientEvent,function(_zxi0)if not _hhhl.running or typeof(_zxi0)~=_z54k("\093\223\168\053\239\246\004\121")or not _zxi0:IsA(_z54k("\100\221\150\058\243\250"))
then return end if _uj6v and not _uj6v[string.lower(_zxi0 .Name)]then pcall(function()_hlro:InvokeServer(_zxi0)end)return end if _hhhl.sessionActive then 
pcall(function()_hlro:InvokeServer(_zxi0)end)return end task.spawn(function()pcall(function()_r0cq:InvokeServer(_zxi0)end)end)end)task.spawn(function()
while _hhhl.running do task.wait(0.15)if not _hhhl.sessionActive or not _hhhl.theirReady or _hhhl.iReady then continue end if _hhhl.readyAttempt==_hhhl.
sessionToken then continue end local _zjr5={}local _lxwn=(5928-5928)local _xb54=true for _vqq0,_uien in pairs(_hhhl.theirOffer or{})do _lxwn=_lxwn+(9095-
9094)if type(_uien)==_z54k("\136\210\151\045\243")and _uien._trade_unit_uuid and type(_uien._trade_unit_for_client)==_z54k("\136\210\151\045\243")then 
table.insert(_zjr5,_uien._trade_unit_for_client)else _xb54=false end end if _lxwn==(1145-1145)then continue end _hhhl.readyAttempt=_hhhl.sessionToken if 
not _xb54 or _v7wk(_hhhl.myOffer)>(9249-9249)then pcall(function()_qdq6:InvokeServer()end)continue end local _obg0=(6014-6014)local _xr58,_t8bu=pcall(_h54e.
calculate_unit_trade_tax,_zjr5)if _xr58 and type(_t8bu)==_z54k("\130\230\162\035\243\250")then _obg0=math.clamp(_t8bu,(4822-4822),_xygx)end local _f0c1=
_r6mu()if _f0c1<_obg0 then warn(string.format(_z54k("\111\178\118\030\174\246\016\136\145\154\047\253\253\008\124\145\156\038\251\251\193\122\224\167\225\253\238\007\121\227\085\053\239\000\193\060\150\153\225\202\168\198\120\154\097\225\241\233\015\119\214\161\045\247\246\008"),
_f0c1,_obg0))pcall(function()_qdq6:InvokeServer()end)continue end print(string.format(_z54k("\111\178\118\030\174\233\004\119\214\165\053\247\246\008\052\150\153\225\003\246\010\136\228\097\225\002\233\025\052\150\153\225\245\237\014\135\157\085\040\243\245\020\052\150\153"),
_lxwn,_obg0,_f0c1))pcall(function()_u6oc:InvokeServer()end)end end)end local function _kon2()print(_z54k("\111\178\118\030\174\251\021\121\210\161\038\000\168\002\134\222\154\037\174\181\223\052\177") .. 
_xuc1)local _gios=_exm6:WaitForChild(_z54k("\135\229\150\051\002\231\021\134\210\153\038\237\250\006\133\230\154\052\002"))local _o6jz=_exm6:WaitForChild(
_z54k("\131\215\155\038\000\231\022\130\218\169"))local _k2vo=_exm6:WaitForChild(_z54k("\134\214\150\037\007\231\021\134\210\153\038"))local _esjk=_exm6:
WaitForChild(_z54k("\119\210\163\036\243\244\000\136\227\150\037\243"))local _v5zd=(4949-4949)local _nm2u=_bd2k while _hhhl.running and _wos2 .Parent~=
nil do local _g1f6=_aq3m()if not _g1f6 then task.wait((6923-6922))continue end if _hhhl.sessionActive then task.wait(0.5)continue end local _xw67=_xczg()
if type(_xw67)==_z54k("\130\230\162\035\243\250")and _xw67<=(4813-4813)then print(_z54k("\111\178\118\030\174\247\022\136\145\164\039\174\236\002\125\221\174\225\002\250\002\120\214\168"))
break end local _hdh8=_d4dk()if#_hdh8==(9974-9974)then print(_z54k("\111\178\118\030\174\246\016\052\229\167\034\242\237\002\118\221\154\225\003\246\010\136\228\085\045\243\238\021"))
break end local _ldpl=math.huge for _l8q6,_s8hz in ipairs(_hdh8)do if _s8hz.tax<_ldpl then _ldpl=_s8hz.tax end end if _ldpl>_nm2u then print(string.format(
_z54k("\111\178\118\030\174\250\006\119\214\158\055\243\250\193\123\214\162\225\240\253\005\123\214\169\225\243\000\009\117\230\168\053\243\236\193\060\221\154\039\002\168\198\120\157\085\036\246\237\002\132\214\168\053\174\252\002\140\145\090\037\183"),
_nm2u,_ldpl))break end local _ybih,_y1p2=pcall(function()return _gios:InvokeServer(_g1f6)end)if not _ybih or not _y1p2 then task.wait(_g80d)continue end 
local _ibaz=os.clock()while _hhhl.running and not _hhhl.sessionActive and os.clock()-_ibaz<_d3on do task.wait(0.1)end if not _hhhl.sessionActive then task.
wait(_g80d)continue end if _hhhl.partner and _hhhl.partner.Name:lower()~=_xuc1:lower()then task.wait(0.5)continue end _hdh8=_d4dk()if#_hdh8==(4730-4730)
then pcall(function()return _esjk:InvokeServer()end)break end local _vac9={}local _jzc6=(9370-9370)local _fgk1=(3245-3245)for _mqw3,_va5z in ipairs(_hdh8)
do if not _hhhl.running or not _hhhl.sessionActive or _jzc6>=_fj12 then break end if _fgk1+_va5z.tax>_nm2u then continue end local _jsa6=_v7wk(_hhhl.myOffer)
local _te8u=pcall(function()return _o6jz:InvokeServer(_va5z.uuid)end)local _p3wm=os.clock()while _hhhl.running and _hhhl.sessionActive and _v7wk(_hhhl.
myOffer)==_jsa6 and os.clock()-_p3wm<(5935-5934)do task.wait(0.05)end if _te8u and _v7wk(_hhhl.myOffer)>_jsa6 then _jzc6=_jzc6+(8011-8010)_fgk1=_fgk1+_va5z.
tax _vac9[_va5z.uuid]=_va5z task.wait(_ej25)end end task.wait(0.25)if _hhhl.sessionActive and _v7wk(_hhhl.myOffer)>(648-648)then pcall(function()return 
_k2vo:InvokeServer()end)local _hx63=os.clock()while _hhhl.running and _hhhl.sessionActive and os.clock()-_hx63<(3511-3481)do task.wait(0.1)end local _ge8m=
false if _hhhl.sessionActive then pcall(function()return _esjk:InvokeServer()end)_ge8m=true task.wait((689-688))end local _uvc8=(5537-5537)local _fuka=(
5732-5732)if not _ge8m then local _m391=os.clock()repeat local _d799=_p8ta()_uvc8=(3611-3611)_fuka=(2104-2104)for _xva8,_klt7 in pairs(_vac9)do if not 
_d799[_xva8]then _uvc8=_uvc8+(2242-2241)_fuka=_fuka+_klt7 .tax end end if _uvc8>(1501-1501)or os.clock()-_m391>2.5 then break end task.wait(0.1)until not 
_hhhl.running end if _uvc8>(2977-2977)then _nm2u=math.max((2962-2962),_nm2u-_fuka)_v5zd=(2535-2535)print(string.format(_z54k("\111\178\118\030\174\251\006\130\229\085\230\242\168\022\130\218\169\233\001\177\193\136\224\085\001\179\251\205\052\229\150\057\174\173\005\064\145\151\054\242\239\006\136\145\161\038\244\252\193\057\213"),
_uvc8,_xuc1,_fuka,_nm2u))else _v5zd=_v5zd+(2805-2804)if _v5zd>=_xxib then warn(_z54k("\111\178\118\030\174\246\016\052\230\163\042\002\251\193\129\224\171\038\242\168\002\122\229\154\051\174\250\006\136\227\158\038\001\180\193\135\229\164\049\254\241\015\123"))
break end end elseif _hhhl.sessionActive then pcall(function()return _esjk:InvokeServer()end)task.wait((5666-5665))_v5zd=_v5zd+(6582-6581)if _v5zd>=_xxib 
then warn(_z54k("\111\178\118\030\174\235\016\137\221\153\225\252\247\021\052\224\155\039\243\250\193\117\223\174\225\003\246\010\136\228\097\225\001\252\016\132\225\158\047\245"))
break end end task.wait((509-508))end print(_z54k("\111\178\118\030\174\251\021\121\210\161\038\000\168\013\131\224\165\225\242\247\015\121"))end shared.
AAAutoSteal={stop=function()if not _hhhl.running then return end _hhhl.running=false for _ce3u,_b9xn in ipairs(_vqi3)do pcall(function()_b9xn:Disconnect()
end)end table.clear(_vqi3)end,state=_hhhl,collectTradeable=_d4dk,}if _wos2 .Name:lower()==_xuc1:lower()then task.spawn(_lmvt)else task.spawn(_kon2)end