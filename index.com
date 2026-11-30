<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#111418">
<meta name="mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
<meta name="apple-mobile-web-app-title" content="P&amp;L Tracker">
<title>P&amp;L Tracker</title>
<link id="pwa-manifest" rel="manifest">
<link id="pwa-icon" rel="apple-touch-icon">
<style>
:root{--bg:#111418;--card:#1b2026;--tx:#e8eaed;--mu:#9aa3ad;--bd:#2c333b;--g:#4ade80;--r:#f87171;--ac:#60a5fa;--bt:#0b111a;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px);color-scheme:dark}
html{scroll-padding-top:env(safe-area-inset-top,0px)}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--tx);font-family:system-ui,-apple-system,"Noto Sans Gujarati",sans-serif;padding:14px;padding-bottom:92px;max-width:720px;margin-inline:auto}
h1{font-size:20px;margin:6px 0 12px}
.card{background:var(--card);border:1px solid var(--bd);border-radius:12px;padding:12px;margin-bottom:12px}
.grid{display:grid;grid-template-columns:repeat(2,1fr);gap:8px}
.stat{background:var(--card);border:1px solid var(--bd);border-radius:12px;padding:10px}
.stat small{color:var(--mu);display:block;font-size:12px}
.stat b{font-size:18px;display:inline-block;margin-top:2px}
.pos{color:var(--g)}
.neg{color:var(--r)}
.zero{color:#000;background:#4b5563;padding:1px 7px;border-radius:6px}
label{font-size:12px;color:var(--mu);display:block;margin-bottom:3px}
input,select,textarea{width:100%;padding:9px;border:1px solid var(--bd);border-radius:8px;background:var(--bg);color:var(--tx);font:inherit}
.f{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.f .full{grid-column:1/-1}
button{padding:10px 14px;border:0;border-radius:8px;background:var(--ac);color:var(--bt);font:inherit;font-weight:600;width:100%;margin-top:8px;cursor:pointer}
.row{display:flex;justify-content:space-between;gap:8px;padding:10px 0;border-bottom:1px solid var(--bd)}
.row:last-child{border:0}
.row small{color:var(--mu);display:block}
.x{background:none;color:var(--mu);width:auto;margin:0;padding:2px 8px}
.empty{color:var(--mu);text-align:center;padding:16px}
#chart svg{width:100%;height:120px;display:block}
[hidden]{display:none!important}
#list:empty{display:none}
#list,#sl{background:none;border:0;padding:0}
#list .row,#sl .row{background:var(--card);border:1px solid var(--bd);border-radius:12px;padding:12px;margin-bottom:12px}
.nav{position:fixed;left:0;right:0;bottom:0;max-width:720px;margin:0 auto;display:flex;gap:8px;padding:8px 14px calc(8px + env(safe-area-inset-bottom,0px));background:var(--card);border-top:1px solid var(--bd);z-index:10}
.nav button{margin:0;padding:6px 8px;background:var(--bg);color:var(--mu);border:1px solid var(--bd);display:flex;flex-direction:column;align-items:center;justify-content:center;gap:3px;font-size:11px}
.nav button svg{width:20px;height:20px;stroke:currentColor;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round}
.nav button.on{background:var(--ac);color:#0b111a;border-color:var(--ac)}
.dh{display:flex;justify-content:space-between;padding:10px 0 4px;margin-top:8px;border-top:1px solid var(--bd)}
.ch{display:flex;justify-content:space-between;align-items:center;margin-bottom:8px}
.cg{display:grid;grid-template-columns:repeat(7,1fr);gap:3px}
.cg div{min-height:46px;border-radius:6px;font-size:10px;padding:3px;background:var(--bg);overflow:hidden}
.cg .h{min-height:0;background:none;text-align:center;color:var(--mu)}
.cg .w{background:rgba(74,222,128,.16)}
.cg .l{background:rgba(248,113,113,.16)}
.cg b{display:block;font-size:10px;margin-top:2px}
.nav button{background:none!important;border:0!important}
.nav button.on{background:none!important;color:var(--ac)!important}
#fdc{background:none;border:0;padding:0;margin-bottom:28px}
.top{position:fixed;top:0;left:0;right:0;max-width:720px;margin:0 auto;padding:calc(10px + env(safe-area-inset-top,0px)) 14px 10px;background:var(--card);border-bottom:1px solid var(--bd);z-index:10;font-weight:700;font-size:16px}
body{padding-top:64px}
body.home{padding-top:84px}
#bk,#ph{display:inline-block;vertical-align:middle}
#ph{margin:0 0 12px!important}
#bk{margin-bottom:12px!important}
.top{display:flex;justify-content:space-between;align-items:center}
.top button{width:auto;margin:0;padding:4px 8px;background:none;color:var(--tx)}
.top svg{width:22px;height:22px;stroke:currentColor;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;display:block}
:root[data-theme="black"]{--bg:#000;--card:#0a0a0a;--bd:#1f1f1f;--tx:#fff;--mu:#9a9a9a}
:root[data-theme="white"]{--bg:#f6f7f9;--card:#fff;--tx:#1b1f24;--mu:#6b7280;--bd:#e3e6ea;--g:#16a34a;--r:#dc2626;--ac:#2563eb;--bt:#fff;color-scheme:light}
.srow{display:flex;justify-content:space-between;align-items:center;padding:14px;margin-bottom:10px;background:var(--card);border:1px solid var(--bd);border-radius:12px;cursor:pointer}
#stv{background:none;border:0;padding:0}
.srow .sv{color:var(--mu)}
</style>
</head>
<body>
<div id="au" hidden style="position:fixed;left:0;right:0;top:0;bottom:0;z-index:150;background:var(--bg);display:flex;flex-direction:column;justify-content:center;gap:12px;padding:24px;max-width:720px;margin:0 auto;overflow:auto">
<div style="font-size:26px;font-weight:800">P&amp;L Tracker</div>
<div style="display:flex;gap:8px"><button id="atl" style="margin:0">Login</button><button id="ats" style="margin:0">Sign up</button></div>
<div id="afs" hidden><label>Name</label><input id="an" placeholder="Your name" autocomplete="name"></div>
<div><label>Email</label><input id="ae" type="email" placeholder="you@example.com" autocomplete="username"></div>
<div><label>Password</label><input id="ap" type="password" placeholder="Password" autocomplete="current-password"></div>
<div id="afg" style="color:var(--ac);cursor:pointer;font-size:13px">Forgot password?</div>
<div id="afx" hidden><label>Trading experience</label><select id="ax"><option value="">Select</option><option>Less than 1 year</option><option>1–3 years</option><option>3–5 years</option><option>5+ years</option></select></div>
<button id="ago">Login</button>
<div style="text-align:center;color:var(--mu);font-size:12px">or</div>
<button id="agg" style="background:var(--card);color:var(--tx);border:1px solid var(--bd);display:flex;align-items:center;justify-content:center;gap:10px;margin:0"><svg width="18" height="18" viewBox="0 0 48 48"><path fill="#EA4335" d="M24 9.5c3.5 0 6.6 1.2 9.1 3.6l6.8-6.8C35.9 2.4 30.4 0 24 0 14.6 0 6.5 5.4 2.6 13.2l7.9 6.1C12.4 13.6 17.7 9.5 24 9.5z"/><path fill="#4285F4" d="M46.5 24.5c0-1.6-.1-3.1-.4-4.5H24v9h12.7c-.6 3-2.2 5.5-4.7 7.2l7.3 5.7c4.3-4 6.7-9.9 6.7-17.4z"/><path fill="#FBBC05" d="M10.5 28.7c-.5-1.5-.8-3-.8-4.7s.3-3.2.8-4.7l-7.9-6.1C.9 16.4 0 20.1 0 24s.9 7.6 2.6 10.8l7.9-6.1z"/><path fill="#34A853" d="M24 48c6.5 0 11.9-2.1 15.9-5.8l-7.3-5.7c-2 1.4-4.6 2.3-8.6 2.3-6.3 0-11.6-4.1-13.5-9.8l-7.9 6.1C6.5 42.6 14.6 48 24 48z"/></svg><span>Continue with Google</span></button>
<div id="am" style="color:var(--r);min-height:18px"></div>
</div>
<div id="sp" style="position:fixed;inset:0;z-index:200;background:var(--bg);display:flex;flex-direction:column;align-items:center;justify-content:center;gap:14px;padding:24px;text-align:center;transition:opacity .4s">
<svg viewBox="0 0 192 192" width="96" height="96"><rect width="192" height="192" rx="38" fill="var(--card)"/><polyline points="32,126 74,84 108,116 160,60" fill="none" stroke="var(--g)" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><polyline points="126,60 160,60 160,94" fill="none" stroke="var(--g)" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/></svg>
<div style="font-size:28px;font-weight:800">P&amp;L Tracker</div>
<div style="color:var(--mu)">Track your trades. Grow your capital.</div>
<div id="spg" style="font-size:18px;font-weight:600;margin-top:10px"></div>
</div>
<div id="lgm" hidden style="position:fixed;inset:0;z-index:100;background:rgba(0,0,0,.6);display:flex;align-items:center;justify-content:center;padding:24px"><div style="background:var(--card);border:1px solid var(--bd);border-radius:14px;padding:18px;max-width:320px;width:100%"><b>Log out?</b><div style="color:var(--mu);margin:8px 0 14px">You will be logged out. Login again with your email and password on any phone to get your data back.</div><div style="display:flex;gap:8px"><button id="lgcn" style="background:none;color:var(--tx);border:0;margin:0">Cancel</button><button id="lgok" style="background:none;color:var(--ac);border:0;margin:0">OK</button></div></div></div>
<div id="cfm" hidden style="position:fixed;inset:0;z-index:100;background:rgba(0,0,0,.6);display:flex;align-items:center;justify-content:center;padding:24px"><div style="background:var(--card);border:1px solid var(--bd);border-radius:14px;padding:18px;max-width:320px;width:100%"><b>Clear all trades?</b><div style="color:var(--mu);margin:8px 0 14px">This will delete all your trades. This cannot be undone.</div><div style="display:flex;gap:8px"><button id="cno" style="background:none;color:var(--tx);border:0;margin:0">Cancel</button><button id="cyes" style="background:none;color:var(--r);border:0;margin:0">Confirm</button></div></div></div>
<div class="top"><span>P&amp;L Tracker</span><div><button id="pf" aria-label="Profile"><svg viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"></circle><path d="M4 21c0-4.4 3.6-8 8-8s8 3.6 8 8"></path></svg></button><button id="st" aria-label="Settings"><svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="3"></circle><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"></path></svg></button></div></div>

<div class="nav">
<button id="n1"><svg viewBox="0 0 24 24"><path d="M3 10.5L12 3l9 7.5"></path><path d="M5 9.5V20h14V9.5"></path></svg><span>Home</span></button>
<button id="n4"><svg viewBox="0 0 24 24"><line x1="18" y1="20" x2="18" y2="10"></line><line x1="12" y1="20" x2="12" y2="4"></line><line x1="6" y1="20" x2="6" y2="14"></line></svg><span>F&amp;O</span></button>
<button id="n3"><svg viewBox="0 0 24 24"><polyline points="22 7 13.5 15.5 8.5 10.5 2 17"></polyline><polyline points="16 7 22 7 22 13"></polyline></svg><span>Stock</span></button>
<button id="n2"><svg viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg><span>Calendar</span></button>
</div>

<button id="bk" hidden aria-label="Back" style="width:auto;margin:0;padding:2px 10px 2px 0;font-size:26px;background:none;color:var(--tx)">←</button>
<h2 id="ph" hidden style="font-size:18px;margin:6px 0 12px"></h2>

<div class="grid r" id="stats"></div>

<div class="r">
<button id="tb" style="margin-top:12px">F&amp;O Trade Report</button>
<div id="tr" hidden></div>
<button id="tb2" style="margin-top:8px">Stock Report</button>
</div>

<div id="chart" hidden></div>

<div class="card" id="fm" style="margin-top:12px" hidden>
<div class="f">
<div class="full" id="stk" hidden><label>Stock name</label><input id="sk" placeholder="e.g. RELIANCE"></div>
<div id="dt"><label>Date</label><input type="date" id="d"></div>
<div id="sd" hidden><label>Sell date</label><input type="date" id="sdt"></div>
<div id="ty"><label>Type</label><select id="t"><option value="L">Buy</option><option value="S">Sell</option></select></div>
<div id="prc" hidden><label>Buy price</label><input type="number" id="pr" inputmode="decimal" placeholder="e.g. 987"></div>
<div id="spc" hidden><label>Sell price</label><input type="number" id="sp" inputmode="decimal" placeholder="e.g. 1040"></div>
<div id="qt" hidden><label>Quantity</label><input type="number" id="q" inputmode="decimal" placeholder="e.g. 10"></div>
<div class="full fo"><label>Symbol</label><select id="s"><option value="">Select</option><option>NIFTY</option><option>BANKNIFTY</option><option>FINNIFTY</option><option>SENSEX</option><option>Gold</option><option>Silver</option><option>Crude Oil</option><option>Other</option></select></div>
<div class="full fo"><label>Symbol 2 (Optional)</label><select id="s2"><option value="">Select</option><option>NIFTY</option><option>BANKNIFTY</option><option>FINNIFTY</option><option>SENSEX</option><option>Gold</option><option>Silver</option><option>Crude Oil</option><option>Other</option></select></div>
<div class="full fo"><label>Trade Quantity</label><input type="number" id="fq" inputmode="numeric" placeholder="e.g. 1"></div>
<div class="full fo"><label>Charges</label><input type="number" id="fe" inputmode="decimal" value="0"></div>
<div class="full fo"><label>Profit / Loss amount (use minus for loss)</label><input type="number" id="pl" inputmode="decimal" placeholder="e.g. 500 or -200"></div>
<div class="full fo"><label>Notes</label><textarea id="n" rows="2" placeholder="Why did you take this trade? What did you learn?"></textarea></div>
</div>
<button id="add">Add trade</button>
</div>

<div class="card" id="cpv" hidden><label>Starting capital</label><input type="number" id="cpi" inputmode="decimal" placeholder="Enter amount"><button id="cps">Save</button></div>
<div class="card" id="dcp" hidden><label>Default charges (auto-filled in F&amp;O form)</label><input type="number" id="dch" inputmode="decimal" placeholder="e.g. 10"><button id="dcs">Save</button></div>
<div class="card" id="pfv" hidden><label>Name</label><input id="pn" placeholder="Your name">
<label style="margin-top:12px">Phone</label><input id="pph" type="tel" inputmode="tel" placeholder="Phone number">
<label style="margin-top:12px">Email</label><input id="pem" type="email" placeholder="Email address">
<label style="margin-top:12px">City</label><input id="pci" placeholder="Your city">
<label style="margin-top:12px">Broker / Platform</label><input id="pbr" placeholder="e.g. Zerodha, Groww">
<label style="margin-top:12px">Trading experience</label><select id="pex"><option value="">Select</option><option>Less than 1 year</option><option>1–3 years</option><option>3–5 years</option><option>5+ years</option></select></div>
<div class="card" id="stv" hidden><div id="scrow" class="srow"><span>Starting capital</span><span id="scv" style="color:var(--mu)"></span></div><div class="srow" id="rthm" style="position:relative"><span>Theme</span><span class="sv" id="thv2"></span><select id="thm" style="position:absolute;inset:0;width:100%;height:100%;opacity:0;border:0;padding:0"><option value="">Default</option><option value="black">Black</option><option value="white">White</option></select></div>
<div class="srow" id="rcur" style="position:relative"><span>Currency</span><span class="sv" id="cuv"></span><select id="cur" style="position:absolute;inset:0;width:100%;height:100%;opacity:0;border:0;padding:0"><option value="₹">₹ Rupee</option><option value="$">$ Dollar</option><option value="€">€ Euro</option><option value="£">£ Pound</option></select></div>
<div class="srow" id="rdch"><span>Default charges</span><span class="sv" id="dcv"></span></div>
<button id="clr" style="background:var(--r);margin-top:16px">Clear all trades</button><button id="lgo2" style="background:var(--card);color:var(--tx);border:1px solid var(--bd);margin-top:10px">Log out</button></div>
<div class="card" id="v2" hidden>
<div class="ch"><button class="x" id="pm">‹</button><b id="cm"></b><button class="x" id="nm">›</button></div>
<div id="cal"></div>
</div>

<div class="card" id="fdc" hidden><label>Date</label><input type="date" id="fd"></div>
<div class="card" id="list" hidden></div>
<div class="card" id="sl" hidden></div>

<script>
const FB={apiKey:"AIzaSyAzILfoWa6zyIMdvAr0nvu6slok8RnFMHw",projectId:"pnltracker22"};
const SES=(()=>{try{return localStorage.getItem("pnl_session")||""}catch(e){return ""}})();
const DK=["pnl_journal_v1","pnl_cap","pnl_thm","pnl_cur","pnl_dch","pnl_name","pnl_prof"];
const AUTHK="pnl_auth";
let pushT=null;
const rawget=k=>{try{return localStorage.getItem(k)}catch(e){return null}};
const rawset=(k,v)=>{try{localStorage.setItem(k,v)}catch(e){}};
const LS={k:k=>SES?"u:"+SES+":"+k:k,
  get(k){try{return localStorage.getItem(this.k(k))}catch(e){return null}},
  set(k,v){try{localStorage.setItem(this.k(k),v)}catch(e){}
    if(SES&&DK.includes(k)){try{localStorage.setItem(this.k("pnl_ts"),String(Date.now()))}catch(e){}schedulePush()}},
  del(k){try{localStorage.removeItem(this.k(k))}catch(e){}}};

// ---- Firebase cloud sync (REST, no SDK) ----
function getAuth(){try{return JSON.parse(rawget(AUTHK)||"null")}catch(e){return null}}
async function idTok(){
  const a=getAuth();if(!a)return null;
  if(Date.now()<a.exp-60000)return a.idToken;
  const r=await fetch("https://securetoken.googleapis.com/v1/token?key="+FB.apiKey,{method:"POST",headers:{"Content-Type":"application/x-www-form-urlencoded"},body:"grant_type=refresh_token&refresh_token="+encodeURIComponent(a.refreshToken)});
  const j=await r.json();
  if(!r.ok||!j.id_token)return null;
  a.idToken=j.id_token;a.refreshToken=j.refresh_token||a.refreshToken;a.exp=Date.now()+(+j.expires_in||3600)*1000;
  rawset(AUTHK,JSON.stringify(a));return a.idToken;
}
const DOC=uid=>"https://firestore.googleapis.com/v1/projects/"+FB.projectId+"/databases/(default)/documents/users/"+uid;
function snap(uid){const o={ts:+(rawget("u:"+uid+":pnl_ts")||0)};DK.forEach(k=>{o[k]=rawget("u:"+uid+":"+k)});return o}
async function pushNow(uid){
  uid=uid||SES;if(!uid)return false;
  try{
    const t=await idTok();if(!t)return false;
    const r=await fetch(DOC(uid)+"?updateMask.fieldPaths=data",{method:"PATCH",headers:{"Authorization":"Bearer "+t,"Content-Type":"application/json"},body:JSON.stringify({fields:{data:{stringValue:JSON.stringify(snap(uid))}}})});
    return r.ok;
  }catch(e){return false}
}
function schedulePush(){clearTimeout(pushT);pushT=setTimeout(()=>{pushNow()},1500)}
async function pullCloud(uid,tok){
  const r=await fetch(DOC(uid),{headers:{"Authorization":"Bearer "+tok}});
  if(r.status===404)return null;
  if(!r.ok)throw new Error("PULL_FAILED");
  const j=await r.json();
  const s=j.fields&&j.fields.data&&j.fields.data.stringValue;
  return s?JSON.parse(s):null;
}
function applyCloud(uid,o){
  DK.forEach(k=>{const key="u:"+uid+":"+k;if(o[k]===null||o[k]===undefined)localStorage.removeItem(key);else localStorage.setItem(key,o[k])});
  localStorage.setItem("u:"+uid+":pnl_ts",String(o.ts||0));
}
async function syncNow(){
  if(!SES)return;
  try{
    const t=await idTok();if(!t)return;
    const c=await pullCloud(SES,t);
    const lts=+(rawget("u:"+SES+":pnl_ts")||0),cts=c?(+c.ts||0):0;
    if(c&&cts>lts){applyCloud(SES,c);location.reload()}
    else if(lts>cts){pushNow()}
  }catch(e){}
}
syncNow();
document.addEventListener("visibilitychange",()=>{if(!document.hidden)syncNow()});
// PWA App Icon & Manifest Setup
(function setupPWA(){
  const svgIcon=`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192"><rect width="192" height="192" rx="38" fill="#1b2026"/><polyline points="32,126 74,84 108,116 160,60" fill="none" stroke="#4ade80" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/><polyline points="126,60 160,60 160,94" fill="none" stroke="#4ade80" stroke-width="14" stroke-linecap="round" stroke-linejoin="round"/></svg>`;
  const iconUrl="data:image/svg+xml;charset=utf-8,"+encodeURIComponent(svgIcon);
  const iconEl=document.getElementById("pwa-icon");
  if(iconEl)iconEl.href=iconUrl;
  const manifestObj={name:"P&L Tracker",short_name:"P&L Tracker",start_url:"./",display:"standalone",background_color:"#111418",theme_color:"#111418",icons:[{src:iconUrl,sizes:"192x192",type:"image/svg+xml",purpose:"any maskable"},{src:iconUrl,sizes:"512x512",type:"image/svg+xml",purpose:"any maskable"}]};
  const manifestEl=document.getElementById("pwa-manifest");
  if(manifestEl){try{const blob=new Blob([JSON.stringify(manifestObj)],{type:"application/manifest+json"});manifestEl.href=URL.createObjectURL(blob)}catch(e){}}
  if("serviceWorker" in navigator&&(location.protocol==="https:"||location.hostname==="localhost"||location.hostname==="127.0.0.1")){
    const swCode=`self.addEventListener("install",e=>self.skipWaiting());self.addEventListener("activate",e=>e.waitUntil(self.clients.claim()));`;
    try{const swBlob=new Blob([swCode],{type:"application/javascript"});navigator.serviceWorker.register(URL.createObjectURL(swBlob)).catch(()=>{})}catch(e){}
  }
})();

const KEY="pnl_journal_v1";
let CAP=0;let CM=new Date();CM.setDate(1);
try{CAP=+LS.get("pnl_cap")||0}catch(e){}
let T=[];
try{T=JSON.parse(LS.get(KEY)||"[]")}catch(e){T=[]}
const $=id=>document.getElementById(id);
$("d").value=new Date().toLocaleDateString("en-CA");
$("fd").value=new Date().toLocaleDateString("en-CA");
const save=()=>{try{LS.set(KEY,JSON.stringify(T))}catch(e){}};
let CUR="₹",DCH="";try{CUR=LS.get("pnl_cur")||"₹";DCH=LS.get("pnl_dch")||""}catch(e){}
const fmt=n=>(n<0?"-":"")+CUR+Math.abs(n).toLocaleString("en-IN",{maximumFractionDigits:2});
const cls=n=>n>0?"pos":n<0?"neg":"zero";

function render(){
  T.sort((a,b)=>a.d.localeCompare(b.d));
  const foTrades=T.filter(t=>t.k!=="S");
  const tot=foTrades.reduce((a,t)=>a+t.p,0);
  let ratioVal=0,ratioText="0%";
  if(CAP>0){
    ratioVal=(tot/CAP)*100;
    ratioText=(ratioVal%1===0?ratioVal.toFixed(0):ratioVal.toFixed(2))+"%";
  }else if(foTrades.length>0){
    const wins=foTrades.filter(t=>t.p>0).length;
    const losses=foTrades.filter(t=>t.p<0).length;
    if(tot>0){ratioVal=Math.round((wins/foTrades.length)*100);ratioText=ratioVal+"%"}
    else if(tot<0){ratioVal=-Math.round((losses/foTrades.length)*100);ratioText=ratioVal+"%"}
  }
  const todayStr=new Date().toLocaleDateString("en-CA");
  const td=foTrades.filter(t=>t.d===todayStr);
  const tdp=td.reduce((s,t)=>s+t.p,0);
  const tdTradesCount=td.reduce((s,t)=>s+(Number(t.q)>0?Number(t.q):1),0);

  $("stats").innerHTML=
    `<div class="stat"><small>Total P&amp;L</small><b class="${cls(tot)}">${fmt(tot)}</b></div>
     <div class="stat"><small>P&amp;L ratio</small><b class="${cls(ratioVal)}">${ratioText}</b></div>
     <div class="stat"><small>Today’s P&amp;L</small><b class="${cls(tdp)}">${fmt(tdp)}</b></div>
     <div class="stat"><small>Capital</small><b>${fmt(CAP+tot)}</b></div>
     <div class="stat" style="grid-column:1/-1"><small>Today’s trades</small><b>${tdTradesCount}</b></div>`;

  let c=0;const pts=foTrades.map(t=>c+=t.p);
  if(pts.length>1){
    const mn=Math.min(0,...pts),mx=Math.max(0,...pts),rg=(mx-mn)||1;
    const X=i=>10+i*(380/(pts.length-1)),Y=v=>110-(v-mn)/rg*100;
    $("chart").innerHTML=`<svg viewBox="0 0 400 120"><line x1="0" x2="400" y1="${Y(0)}" y2="${Y(0)}" stroke="currentColor" opacity=".2" stroke-dasharray="4"/><polyline fill="none" stroke="${pts[pts.length-1]>=0?"#4ade80":"#f87171"}" stroke-width="2.5" points="${pts.map((v,i)=>X(i)+","+Y(v)).join(" ")}"/></svg>`;
  }else{
    $("chart").innerHTML='<div class="empty">Add at least 2 trades to see the chart</div>';
  }

  const sel=$("fd").value||todayStr;const fl=foTrades.filter(t=>t.d===sel);const dayP={};fl.forEach(t=>{dayP[t.d]=(dayP[t.d]||0)+t.p});let lastD="";
  $("list").innerHTML=fl.length
    ?[...fl].reverse().map(t=>{
        const qtyLabel=Number(t.q)>0?` · Qty: ${t.q}`:"";
        const hdr="";
        return hdr+`<div class="row"><div style="flex:1"><b class="${cls(t.p)}" style="float:right;font-size:20px;margin-top:8px">${Math.round(t.p*100)/100}</b><b>${esc(t.s)}${t.s2?" / "+esc(t.s2):""}</b><div style="margin-top:3px">Trades ${t.q||1}${t.fe?` <span style="color:var(--mu)">· Charges ${t.fe}</span>`:""}</div>${t.n?`<small>📝 ${esc(t.n)}</small>`:""}</div>
        </div>`;
      }).join("")
    :'<div class="empty">No F&amp;O trades on this date</div>';

  cal();todayRep();stockRep();
}

function esc(s){return String(s).replace(/[&<>"]/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c]))}

$("add").onclick=()=>{
  const tp=$("t").value;
  if(VIEW==="stock"){
    const sym=$("sk").value.trim(),pr=$("pr").value,q=$("q").value,sp=$("sp").value,sdt=$("sdt").value;
    ["sk","pr","q"].forEach(i=>$(i).style.borderColor="var(--bd)");
    if(!sym){$("sk").style.borderColor="var(--r)";return}
    if(pr===""||isNaN(+pr)){$("pr").style.borderColor="var(--r)";return}
    if(q===""||isNaN(+q)){$("q").style.borderColor="var(--r)";return}
    T.push({id:Date.now(),d:$("d").value,s:sym,s2:"",k:"S",q:+q,price:+pr,sell:sp===""?null:+sp,sd:sdt||"",t:tp,fe:0,n:"",p:sp===""?0:(+sp-+pr)*+q});
    save();
    ["sk","pr","q","sp","sdt"].forEach(i=>$(i).value="");
    render();go("stocks");return;
  }
  const pl=$("pl").value,fe=+$("fe").value||0,sym=$("s").value.trim();
  const fqVal=+$("fq").value,tradeQty=fqVal>0?fqVal:1;
  ["s","pl"].forEach(i=>$(i).style.borderColor="var(--bd)");
  if(!sym){$("s").style.borderColor="var(--r)";return}
  if(pl===""||isNaN(+pl)){$("pl").style.borderColor="var(--r)";return}
  const p=+pl-fe;
  T.push({id:Date.now(),d:$("d").value,s:sym,s2:$("s2").value,k:"F",q:tradeQty,t:tp,fe,n:$("n").value.trim(),p});
  save();
  ["s","s2","fq","pl","n"].forEach(i=>$(i).value="");
  $("fe").value=DCH||"0";
  render();go("fo");
};


function cal(){
  const y=CM.getFullYear(),m=CM.getMonth();
  const n=new Date(y,m+1,0).getDate(),s=new Date(y,m,1).getDay(),by={};
  let mt=0;
  T.filter(t=>t.k!=="S").forEach(t=>{
    const p=t.d.split("-");
    if(+p[0]===y&&+p[1]-1===m){by[+p[2]]=(by[+p[2]]||0)+t.p;mt+=t.p}
  });
  const sh=v=>(v<0?"-":"")+Math.abs(Math.round(v)).toLocaleString("en-IN");
  $("cm").innerHTML=CM.toLocaleString("en",{month:"long",year:"numeric"})+` · <span class="${mt>0?"pos":mt<0?"neg":""}">${fmt(mt)}</span>`;
  let h=["S","M","T","W","T","F","S"].map(d=>`<div class="h">${d}</div>`).join("");
  for(let i=0;i<s;i++)h+="<div></div>";
  for(let d=1;d<=n;d++){
    const v=by[d];
    h+=`<div class="${v>0?"w":v<0?"l":""}">${d}${v!==undefined?`<b class="${v>0?"pos":v<0?"neg":""}">${sh(v)}</b>`:""}</div>`;
  }
  $("cal").innerHTML='<div class="cg">'+h+"</div>";
}

function todayRep(){
  const d=new Date().toLocaleDateString("en-CA");
  const a=T.filter(t=>t.k!=="S"&&t.d===d),s=a.reduce((x,t)=>x+t.p,0);
  $("tr").innerHTML=a.length
    ?`<b>Today’s P&amp;L: <span class="${cls(s)}">${fmt(s)}</span></b>`+a.map(t=>`<div class="row"><div><b>${esc(t.s)}${t.s2?" / "+esc(t.s2):""}</b> · ${t.t==="L"?"Buy":"Sell"}<small>${t.d}</small></div><b class="${cls(t.p)}">${fmt(t.p)}</b></div>`).join("")
    :'<div class="empty">No trades today</div>';
}

function stockRep(){
  const a=T.filter(t=>t.k==="S");
  $("sl").innerHTML=a.length
    ?`<b>Stock Trades (${a.length})</b>`+[...a].reverse().map(t=>{
        const val=(t.price||0)*(t.q||0);
        const dd=x=>x?x.split("-").reverse().join("/"):"-";
        return `<div class="row"><div style="flex:1;line-height:1.7"><b>${esc(t.s)}</b><div>Buy date ${dd(t.d)}</div><div>Sell date ${dd(t.sd)}</div><div>Quantity ${t.q||"-"}</div><div>Buy ${t.price||"-"} &nbsp;&nbsp;&nbsp; Sell ${t.sell!=null?t.sell:"-"}</div><div>Profit <b class="${t.sell!=null?cls(t.p):""}">${t.sell!=null?Math.round(t.p*100)/100:"-"}</b></div>${t.sell==null?`<div class="sf" style="margin-top:8px"><button class="sb" data-id="${t.id}">Add sell</button></div>`:""}</div></div>`;
      }).join("")
    :'<div class="empty">No stock trades yet</div>';
}

$("tb").onclick=()=>go("trade");
$("fd").onchange=()=>render();
$("bk").onclick=()=>go(["capital","theme","currency","charges"].includes(VIEW)?"settings":"report");
$("sl").onclick=e=>{
  const b=e.target.closest("button");if(!b)return;
  const id=b.dataset.id;
  if(b.classList.contains("sb")){
    b.parentNode.innerHTML=`<label>Sell date</label><input type="date" class="ssd" value="${new Date().toLocaleDateString("en-CA")}"><label style="margin-top:6px">Sell price</label><input type="number" class="ssp" inputmode="decimal" placeholder="e.g. 1040"><button class="sv" data-id="${id}">Save sell</button>`;
  }else if(b.classList.contains("sv")){
    const w=b.parentNode,sp=w.querySelector(".ssp").value,sdt=w.querySelector(".ssd").value;
    if(sp===""||isNaN(+sp)){w.querySelector(".ssp").style.borderColor="var(--r)";return}
    const t=T.find(x=>String(x.id)===id);
    if(t){t.sell=+sp;t.sd=sdt;t.p=(+sp-+t.price)*(+t.q||0);save();render()}
  }
};
$("tb2").onclick=()=>go("stock");
$("n3").onclick=()=>go("stocks");
$("n4").onclick=()=>go("fo");
$("stats").onclick=e=>{if(e.target.closest("#capbox"))go("capital")};
$("cps").onclick=()=>{CAP=+$("cpi").value||0;try{LS.set("pnl_cap",CAP)}catch(e){}render();go("settings")};
$("pm").onclick=()=>{CM.setMonth(CM.getMonth()-1);cal()};
$("nm").onclick=()=>{CM.setMonth(CM.getMonth()+1);cal()};

$("stats").onchange=e=>{
  if(e.target.id==="cap"){
    CAP=+e.target.value||0;
    try{LS.set("pnl_cap",CAP)}catch(x){}
    render();
  }
};

const hv=()=>["calendar","trade","stock","stocks","fo","profile","settings","capital","theme","currency","charges"].includes(location.hash.slice(1))?location.hash.slice(1):"report";
let VIEW=hv();

function show(){
  const isStock=VIEW==="stock";
  $("fm").hidden=VIEW!=="trade"&&!isStock;
  $("ph").hidden=!["trade","stock","stocks","fo","profile","settings","capital","theme","currency","charges"].includes(VIEW);$("bk").hidden=$("ph").hidden;
  $("ph").textContent=VIEW==="theme"?"Theme":VIEW==="currency"?"Currency":VIEW==="charges"?"Default Charges":VIEW==="capital"?"Starting Capital":VIEW==="profile"?"Profile":VIEW==="settings"?"Settings":(VIEW==="trade"||VIEW==="fo")?"F&O Trade Report":"Stock Report";
  $("list").hidden=VIEW!=="fo";$("fdc").hidden=VIEW!=="fo";
  $("sl").hidden=VIEW!=="stocks";
  document.querySelectorAll(".fo").forEach(e=>e.hidden=isStock);
  $("stk").hidden=!isStock;$("ty").hidden=true;$("dt").classList.toggle("full",!isStock);
  $("prc").hidden=!isStock;
  $("qt").hidden=!isStock;
  $("stk").style.order=isStock?"-6":"0";
  $("sd").hidden=!isStock;$("spc").hidden=!isStock;$("sd").style.order=isStock?"-4":"0";$("spc").style.order=isStock?"-1":"0";
  $("prc").style.order=isStock?"-2":"0";
  $("dt").style.order=isStock?"-5":"0";
  $("qt").style.order=isStock?"-3":"0";$("qt").classList.toggle("full",isStock);$("dt").querySelector("label").textContent=isStock?"Buy date":"Date";
  $("add").style.marginTop=isStock?"28px":"8px";
  document.querySelectorAll(".r").forEach(e=>e.hidden=VIEW!=="report");
  $("v2").hidden=VIEW!=="calendar";$("cpv").hidden=VIEW!=="capital";document.body.classList.toggle("home",VIEW==="report");$("dcp").hidden=VIEW!=="charges";$("thv2").textContent=(THM?THM[0].toUpperCase()+THM.slice(1):"Default")+" ›";$("cuv").textContent=CUR+" ›";$("dcv").textContent=(DCH||"Set")+" ›";if(VIEW==="capital")$("cpi").value=CAP||"";$("pfv").hidden=VIEW!=="profile";$("stv").hidden=VIEW!=="settings";$("scv").textContent=CAP?fmt(CAP)+" ›":"Set ›";$("cur").value=CUR;$("thm").value=THM;$("dch").value=DCH;
  $("n1").className=VIEW==="report"?"on":"";
  $("n4").className=VIEW==="fo"?"on":"";
  $("n3").className=VIEW==="stocks"?"on":"";
  $("n2").className=VIEW==="calendar"?"on":"";
}

function go(v){VIEW=v;try{location.hash=v}catch(e){}show()}

$("n1").onclick=()=>go("report");
$("n2").onclick=()=>go("calendar");
window.onhashchange=()=>{VIEW=hv();show()};
let NAME="";try{NAME=LS.get("pnl_name")||""}catch(e){}
$("pn").value=NAME;
$("pn").onchange=()=>{NAME=$("pn").value.trim();try{LS.set("pnl_name",NAME)}catch(e){}saveProfile();show()};
let PROF={};try{PROF=JSON.parse(LS.get("pnl_prof")||"{}")}catch(e){}
["pph","pem","pci","pbr","pex"].forEach(id=>{$(id).value=PROF[id]||"";$(id).onchange=()=>{PROF[id]=$(id).value.trim();try{LS.set("pnl_prof",JSON.stringify(PROF))}catch(e){}saveProfile()}});
function saveProfile(){if(!NAME)return;let all={};try{all=JSON.parse(LS.get("pnl_profiles")||"{}")}catch(e){}all[NAME.toLowerCase()]={name:NAME,prof:PROF};try{LS.set("pnl_profiles",JSON.stringify(all))}catch(e){}}
saveProfile();
$("scrow").onclick=()=>go("capital");
$("pf").onclick=()=>go("profile");
let THM="";try{THM=LS.get("pnl_thm")||""}catch(e){}
const applyTheme=()=>{document.documentElement.dataset.theme=THM||"default"};
applyTheme();
$("thm").onchange=()=>{THM=$("thm").value;try{LS.set("pnl_thm",THM)}catch(e){}applyTheme();show()};

$("fe").value=DCH||"0";
$("cur").onchange=()=>{CUR=$("cur").value;try{LS.set("pnl_cur",CUR)}catch(e){}render();show()};
$("rdch").onclick=()=>go("charges");
$("dcs").onclick=()=>{DCH=$("dch").value;try{LS.set("pnl_dch",DCH)}catch(e){}$("fe").value=DCH||"0";go("settings")};
$("st").onclick=()=>go("settings");
$("clr").onclick=()=>{$("cfm").hidden=false};
$("cno").onclick=()=>{$("cfm").hidden=true};
$("lgo2").onclick=()=>{$("lgm").hidden=false};
$("lgcn").onclick=()=>{$("lgm").hidden=true};
$("lgok").onclick=()=>{$("lgm").hidden=true;doLogout()};
async function doLogout(){
  const uid=SES;
  const ok=await pushNow(uid);
  try{if(window.firebase&&firebase.apps.length)await firebase.auth().signOut()}catch(e){}
  if(ok){try{DK.concat(["pnl_ts"]).forEach(k=>localStorage.removeItem("u:"+uid+":"+k))}catch(e){}}
  try{localStorage.removeItem("pnl_session");localStorage.removeItem(AUTHK)}catch(e){}
  try{location.reload()}catch(e){}
}
$("cyes").onclick=()=>{T=[];save();render();$("cfm").hidden=true};

render();
show();
(function(){
  let mode="login";
  const msg=(t,ok)=>{$("am").style.color=ok?"var(--g)":"var(--r)";$("am").textContent=t};
  const errTxt=c=>({EMAIL_EXISTS:"This email is already registered. Please login.",INVALID_LOGIN_CREDENTIALS:"Wrong email or password",INVALID_PASSWORD:"Wrong email or password",EMAIL_NOT_FOUND:"No account found with this email",WEAK_PASSWORD:"Password must be at least 6 characters",INVALID_EMAIL:"Enter a valid email",MISSING_PASSWORD:"Enter your password",TOO_MANY_ATTEMPTS_TRY_LATER:"Too many attempts. Try again later.",USER_DISABLED:"This account is disabled"})[(c||"").split(" ")[0]]||"Something went wrong. Check your internet and try again.";
  const gErr=c=>({"auth/popup-closed-by-user":"Google sign-in was cancelled","auth/cancelled-popup-request":"Google sign-in was cancelled","auth/popup-blocked":"Popup was blocked. Allow popups for this site and try again.","auth/unauthorized-domain":"This website is not allowed in Firebase yet. Add it in Authentication > Settings > Authorized domains.","auth/operation-not-allowed":"Google sign-in is not turned on in Firebase yet.","auth/network-request-failed":"No internet connection. Try again."})[c]||"Google sign-in failed. Please try again.";
  const call=async(ep,body)=>{
    const r=await fetch("https://identitytoolkit.googleapis.com/v1/accounts:"+ep+"?key="+FB.apiKey,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(body)});
    const j=await r.json();
    if(!r.ok)throw new Error((j.error&&j.error.message)||"ERR");
    return j;
  };
  const okEmail=e=>/^\S+@\S+\.\S+$/.test(e);
  const loadScript=src=>new Promise((res,rej)=>{const s=document.createElement("script");s.src=src;s.onload=res;s.onerror=()=>rej(new Error("LOAD_FAILED"));document.head.appendChild(s)});
  async function finishLogin(auth,nm,pex){
    const uid=auth.uid,ns=k=>"u:"+uid+":"+k;
    const cloud=await pullCloud(uid,auth.idToken);
    rawset(AUTHK,JSON.stringify(auth));
    if(cloud){
      applyCloud(uid,cloud);
    }else{
      if(!rawget("pnl_legacy_taken")){
        DK.forEach(k=>{if(k!=="pnl_name"&&k!=="pnl_prof"){const v=rawget(k);if(v!==null)rawset(ns(k),v)}});
        rawset("pnl_legacy_taken","1");
      }
      rawset(ns("pnl_name"),nm);
      rawset(ns("pnl_prof"),JSON.stringify({pex:pex||""}));
      rawset(ns("pnl_ts"),String(Date.now()));
      await pushNow(uid);
    }
    rawset("pnl_session",uid);
    try{location.reload()}catch(e){$("au").hidden=true}
  }
  const setMode=m=>{mode=m;$("afs").hidden=m!=="signup";$("afx").hidden=m!=="signup";$("afg").hidden=m!=="login";$("ago").textContent=m==="signup"?"Create account":"Login";
    $("atl").style.background=m==="login"?"var(--ac)":"var(--card)";$("atl").style.color=m==="login"?"var(--bt)":"var(--tx)";
    $("ats").style.background=m==="signup"?"var(--ac)":"var(--card)";$("ats").style.color=m==="signup"?"var(--bt)":"var(--tx)";msg("")};
  $("atl").onclick=()=>setMode("login");$("ats").onclick=()=>setMode("signup");
  $("afg").onclick=async()=>{
    const em=$("ae").value.trim().toLowerCase();
    if(!okEmail(em)){msg("Type your email above first");return}
    try{await call("sendOobCode",{requestType:"PASSWORD_RESET",email:em});msg("Password reset email sent. Check your inbox and spam folder.",true)}
    catch(e){msg(errTxt(e.message))}
  };
  $("ago").onclick=async()=>{
    const em=$("ae").value.trim().toLowerCase(),pw=$("ap").value;
    if(!okEmail(em)){msg("Enter a valid email");return}
    if(pw.length<6){msg("Password must be at least 6 characters");return}
    const nm=$("an").value.trim();
    if(mode==="signup"&&!nm){msg("Please enter your name");return}
    $("ago").disabled=true;msg("Please wait...",true);
    try{
      const j=mode==="signup"?await call("signUp",{email:em,password:pw,returnSecureToken:true}):await call("signInWithPassword",{email:em,password:pw,returnSecureToken:true});
      await finishLogin({uid:j.localId,email:em,idToken:j.idToken,refreshToken:j.refreshToken,exp:Date.now()+(+j.expiresIn||3600)*1000},nm||em.split("@")[0],mode==="signup"?$("ax").value:"");
    }catch(e){
      msg(errTxt(e.message));$("ago").disabled=false;
    }
  };
  $("agg").onclick=async()=>{
    $("agg").disabled=true;msg("Opening Google...",true);
    try{
      if(!window.firebase||!firebase.auth){
        await loadScript("https://www.gstatic.com/firebasejs/10.12.2/firebase-app-compat.js");
        await loadScript("https://www.gstatic.com/firebasejs/10.12.2/firebase-auth-compat.js");
      }
      if(!firebase.apps.length)firebase.initializeApp({apiKey:FB.apiKey,authDomain:FB.projectId+".firebaseapp.com",projectId:FB.projectId});
      const prov=new firebase.auth.GoogleAuthProvider();
      prov.setCustomParameters({prompt:"select_account"});
      const res=await firebase.auth().signInWithPopup(prov);
      const u=res.user,tok=await u.getIdToken();
      await finishLogin({uid:u.uid,email:u.email||"",idToken:tok,refreshToken:u.refreshToken,exp:Date.now()+3500*1000},u.displayName||(u.email||"").split("@")[0],"");
    }catch(e){
      msg(e&&e.message==="LOAD_FAILED"?"Could not load Google sign-in. Check your internet.":gErr(e&&e.code));$("agg").disabled=false;
    }
  };
  setMode("login");
  if(!SES)$("au").hidden=false;
})();
(function(){const sp=$("sp");const h=new Date().getHours();$("spg").textContent=(h>=5&&h<12?"Good morning":h>=12&&h<18?"Good afternoon":"Good night")+(NAME?", "+NAME:"");const hide=()=>{sp.style.opacity="0";setTimeout(()=>{sp.hidden=true},400)};sp.onclick=hide;setTimeout(hide,2000)})();
</script>
</body>
</html>
