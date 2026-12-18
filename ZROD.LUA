<!DOCTYPE html>
<html lang="az">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
<title>TSB — Efsanəvi Savaş Menyu [RMOD57]</title>
<style>
  :root{
    --bg:#000; --panel:#07070a; --line:#14141c;
    --txt:#eaf2ff; --dim:#8b93a7;
    --rgb: conic-gradient(from 0deg,#ff004c,#ff8a00,#ffe600,#22ff5a,#00e5ff,#5b5bff,#c400ff,#ff004c);
  }
  *{box-sizing:border-box;-webkit-tap-highlight-color:transparent;}
  html,body{margin:0;height:100%;background:#000;overflow:hidden;font-family:"Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;color:var(--txt);}

  @keyframes spin{to{transform:rotate(360deg)}}
  @keyframes flow{to{background-position:300% 0}}
  @keyframes pulse{0%,100%{opacity:1}50%{opacity:.35}}

  .rgb-ring{
    position:relative;border-radius:26px;padding:3px;
    background:var(--rgb);background-size:200% 200%;
    animation:spin 6s linear infinite;
    box-shadow:0 0 18px rgba(255,0,110,.45),0 0 42px rgba(0,200,255,.35),0 0 70px rgba(140,0,255,.3);
  }
  .rgb-ring::before{
    content:"";position:absolute;inset:-6px;border-radius:32px;
    background:var(--rgb);filter:blur(16px);opacity:.75;z-index:-1;
    animation:spin 6s linear infinite reverse;
  }

  #tsbMenu{
    position:fixed;left:50%;top:50%;transform:translate(-50%,-50%);
    width:min(94vw,420px);max-height:92vh;z-index:99999;touch-action:none;
    transition:opacity .25s ease, transform .25s ease;
  }
  #tsbMenu.min .menu-core{height:64px;overflow:hidden;}
  #tsbMenu.hidden{opacity:0;pointer-events:none;transform:translate(-50%,-50%) scale(.85);}

  .menu-core{
    background:#000;border-radius:24px;display:flex;flex-direction:column;
    overflow:hidden;height:min(80vh,640px);
  }

  /* Başlıq */
  .bar{
    display:flex;align-items:center;gap:8px;padding:12px 14px;background:#000;
    border-bottom:1px solid var(--line);cursor:grab;user-select:none;flex:0 0 auto;
  }
  .bar:active{cursor:grabbing;}
  .brand{
    font-weight:900;font-size:20px;letter-spacing:3px;
    background:linear-gradient(90deg,#ff004c,#ffe600,#22ff5a,#00e5ff,#c400ff,#ff004c);
    background-size:300% 100%;-webkit-background-clip:text;background-clip:text;color:transparent;
    animation:flow 4s linear infinite;text-shadow:0 0 22px rgba(0,229,255,.35);
  }
  .keychip{
    font-size:10px;font-weight:900;letter-spacing:1.5px;
    color:#00e5ff;border:1px solid #00e5ff;border-radius:8px;padding:3px 7px;
    text-shadow:0 0 8px #00e5ff;box-shadow:0 0 10px rgba(0,229,255,.5) inset,0 0 8px rgba(0,229,255,.4);
    animation:pulse 2.2s ease-in-out infinite;
  }
  .badge{font-size:10px;color:var(--dim);border:1px solid var(--line);padding:2px 6px;border-radius:8px;}

  .winbtns{margin-left:auto;display:flex;gap:6px;}
  .wbtn{
    width:34px;height:34px;border-radius:11px;border:1px solid #1b1b26;
    background:#08080c;color:#cfd6e6;font-size:15px;font-weight:800;
    display:grid;place-items:center;cursor:pointer;transition:.15s;
  }
  .wbtn:active{transform:scale(.9);}
  .wbtn.close:hover{box-shadow:0 0 12px #ff004c;border-color:#ff004c;color:#ff4d7a;}
  .wbtn.mini:hover{box-shadow:0 0 12px #ffe600;border-color:#ffe600;color:#ffe600;}
  .wbtn.open:hover{box-shadow:0 0 12px #22ff5a;border-color:#22ff5a;color:#22ff5a;}

  .body{overflow-y:auto;padding:12px;gap:12px;display:flex;flex-direction:column;flex:1 1 auto;}
  .body::-webkit-scrollbar{width:6px;}
  .body::-webkit-scrollbar-thumb{background:linear-gradient(#ff004c,#00e5ff,#c400ff);border-radius:99px;}

  /* Kvadrat RGB bölmə */
  .rgb-square{
    aspect-ratio:1/1;width:100%;border-radius:20px;
    background:var(--rgb);background-size:200% 200%;animation:spin 5s linear infinite;
    box-shadow:0 0 28px rgba(255,0,110,.5),0 0 60px rgba(0,229,255,.35) inset;
    display:grid;place-items:center;position:relative;overflow:hidden;flex:0 0 auto;
  }
  .rgb-square::after{
    content:"";position:absolute;inset:4px;border-radius:16px;
    background:radial-gradient(circle at 50% 40%,rgba(0,0,0,.65),rgba(0,0,0,.9));
  }
  .sq-info{position:relative;z-index:2;text-align:center;padding:10px;}
  .sq-info h2{margin:0;font-size:22px;letter-spacing:2px;
    background:linear-gradient(90deg,#fff,#9ff,#fff);-webkit-background-clip:text;background-clip:text;color:transparent;}
  .sq-info p{margin:6px 0 0;font-size:12px;color:#9aa3b8;}
  .sq-key{margin-top:8px;font-size:11px;font-weight:900;letter-spacing:2px;color:#ffe600;text-shadow:0 0 10px #ffe600;}
  .status-dot{
    display:inline-block;width:9px;height:9px;border-radius:50%;
    background:#ff004c;box-shadow:0 0 10px #ff004c;margin-right:6px;vertical-align:middle;transition:.3s;
  }
  .status-dot.on{background:#22ff5a;box-shadow:0 0 12px #22ff5a,0 0 26px #22ff5a;}

  .sec-title{
    display:flex;align-items:center;gap:8px;font-size:12px;font-weight:800;letter-spacing:2px;
    color:#7ea0ff;text-transform:uppercase;margin:2px 0 -2px;
  }
  .sec-title::before{content:"";width:4px;height:16px;border-radius:4px;background:linear-gradient(#ff004c,#00e5ff);box-shadow:0 0 10px #00e5ff;}

  .row{display:flex;align-items:center;gap:10px;background:#050508;border:1px solid var(--line);border-radius:16px;padding:11px 12px;transition:.18s;}
  .row:active{transform:scale(.985);}
  .row .lbl{font-size:13.5px;font-weight:600;flex:1;line-height:1.25;}
  .row .sub{display:block;font-size:10.5px;color:var(--dim);font-weight:400;margin-top:2px;}

  .tg{width:52px;height:30px;border-radius:99px;background:#101018;border:1px solid #22222e;position:relative;flex:0 0 auto;cursor:pointer;transition:.25s;}
  .tg::after{content:"";position:absolute;top:3px;left:3px;width:22px;height:22px;border-radius:50%;background:#5a5a6a;transition:.25s;}
  .tg.on{background:linear-gradient(90deg,#00e5ff,#c400ff);border-color:#00e5ff;box-shadow:0 0 16px rgba(0,229,255,.65),0 0 30px rgba(196,0,255,.35);}
  .tg.on::after{left:27px;background:#fff;box-shadow:0 0 12px #fff;}

  .slider-row{background:#050508;border:1px solid var(--line);border-radius:16px;padding:11px 12px;}
  .slider-head{display:flex;justify-content:space-between;align-items:center;font-size:13px;font-weight:600;margin-bottom:9px;}
  .val{font-size:12px;font-weight:800;color:#00e5ff;text-shadow:0 0 8px #00e5ff;}
  input[type=range]{-webkit-appearance:none;width:100%;height:6px;border-radius:99px;
    background:linear-gradient(90deg,#ff004c,#ffe600,#22ff5a,#00e5ff,#c400ff);outline:none;}
  input[type=range]::-webkit-slider-thumb{-webkit-appearance:none;width:22px;height:22px;border-radius:50%;
    background:#000;border:2px solid #fff;box-shadow:0 0 12px #00e5ff,0 0 22px #c400ff;cursor:pointer;}

  .btn{border:none;border-radius:14px;padding:12px;font-size:13px;font-weight:800;letter-spacing:1px;
    background:linear-gradient(90deg,#ff004c,#c400ff,#00e5ff);background-size:200% 100%;color:#fff;cursor:pointer;
    animation:flow 3s linear infinite;box-shadow:0 0 16px rgba(196,0,255,.5);transition:.15s;}
  .btn:active{transform:scale(.96);box-shadow:0 0 24px rgba(0,229,255,.8);}

  /* KEY GİRİŞİ EKRANI */
  #keyGate{
    position:fixed;inset:0;z-index:100002;background:rgba(0,0,0,.96);
    display:grid;place-items:center;padding:20px;
  }
  #keyGate.hide{display:none;}
  .key-box{
    width:min(92vw,360px);border-radius:22px;padding:26px 20px;text-align:center;
    background:var(--rgb);background-size:200% 200%;animation:spin 6s linear infinite;
    box-shadow:0 0 30px rgba(255,0,110,.6),0 0 60px rgba(0,229,255,.4);
  }
  .key-box-in{background:#000;border-radius:18px;padding:22px 16px;}
  .key-title{font-size:22px;font-weight:900;letter-spacing:3px;
    background:linear-gradient(90deg,#ff004c,#ffe600,#22ff5a,#00e5ff,#c400ff,#ff004c);
    background-size:300% 100%;-webkit-background-clip:text;background-clip:text;color:transparent;
    animation:flow 4s linear infinite;}
  .key-sub{font-size:11.5px;color:var(--dim);margin:6px 0 16px;}
  #keyInput{
    width:100%;padding:13px;border-radius:12px;border:1px solid #00e5ff;background:#050508;
    color:#fff;font-size:15px;font-weight:800;letter-spacing:2px;text-align:center;outline:none;
    box-shadow:0 0 14px rgba(0,229,255,.5) inset;
  }
  #keyInput:focus{box-shadow:0 0 20px #00e5ff,0 0 20px rgba(0,229,255,.6) inset;}
  .key-msg{font-size:12px;margin-top:10px;min-height:16px;color:#ff4d7a;font-weight:700;}
  .key-msg.ok{color:#22ff5a;text-shadow:0 0 10px #22ff5a;}

  #fab{position:fixed;right:14px;bottom:14px;z-index:99998;width:58px;height:58px;border-radius:18px;
    display:none;place-items:center;font-weight:900;font-size:11px;letter-spacing:1px;color:#fff;
    background:var(--rgb);background-size:200% 200%;animation:spin 5s linear infinite;
    box-shadow:0 0 20px rgba(255,0,110,.7),0 0 40px rgba(0,229,255,.5);cursor:pointer;}
  #fab span{width:48px;height:48px;border-radius:14px;background:#000;display:grid;place-items:center;
    text-shadow:0 0 10px #00e5ff;font-size:10px;line-height:1.1;}
  #fab.show{display:grid;}

  #toast{position:fixed;left:50%;bottom:26px;transform:translate(-50%,20px);background:#000;border:1px solid #00e5ff;
    color:#eaf2ff;padding:10px 16px;border-radius:14px;font-size:12.5px;font-weight:600;
    box-shadow:0 0 22px rgba(0,229,255,.6);opacity:0;pointer-events:none;transition:.25s;z-index:100001;}
  #toast.show{opacity:1;transform:translate(-50%,0);}
</style>
</head>
<body>

<!-- KEY GİRİŞİ -->
<div id="keyGate">
  <div class="key-box">
    <div class="key-box-in">
      <div class="key-title">TSB KEY</div>
      <div class="key-sub">Açarı daxil et — Efsanəvi Savaş Menyusu</div>
      <input id="keyInput" placeholder="KEY" autocomplete="off" spellcheck="false">
      <div class="key-msg" id="keyMsg"></div>
      <button class="btn" style="width:100%;margin-top:12px" onclick="TSB.submitKey()">TƏSDİQ ET</button>
    </div>
  </div>
</div>

<!-- AÇMA DÜYMƏSİ -->
<div id="fab" onclick="TSB.open()"><span>TSB<br>RMOD57</span></div>

<!-- MENYU -->
<div id="tsbMenu" class="hidden">
  <div class="rgb-ring">
    <div class="menu-core">

      <div class="bar" id="dragBar">
        <div class="brand">TSB</div>
        <div class="keychip">KEY: RMOD57</div>
        <div class="winbtns">
          <button class="wbtn open"  onclick="TSB.open()"    title="Aç">▣</button>
          <button class="wbtn mini"  onclick="TSB.minimize()" title="Kiçilt">▬</button>
          <button class="wbtn close" onclick="TSB.close()"   title="Bağla">✕</button>
        </div>
      </div>

      <div class="body">

        <div class="rgb-square">
          <div class="sq-info">
            <h2>AVTOMATİK FARM</h2>
            <p><span class="status-dot" id="statusDot"></span><span id="statusText">Bağlıdır</span></p>
            <div class="sq-key">KEY: RMOD57</div>
          </div>
        </div>

        <div class="sec-title">Avtomatik Farm</div>

        <div class="row">
          <div class="lbl">Avtomatik Farm<span class="sub">Aç / Bağla — əsas funksiya</span></div>
          <div class="tg" data-key="farm"></div>
        </div>
        <div class="row"><div class="lbl">Avtomatik Düşmən Məğlub Et</div><div class="tg" data-key="enemy"></div></div>
        <div class="row"><div class="lbl">Avtomatik Pul Topla</div><div class="tg" data-key="money"></div></div>
        <div class="row"><div class="lbl">Avtomatik XP Topla</div><div class="tg" data-key="xp"></div></div>
        <div class="row"><div class="lbl">Avtomatik Mükafat Topla</div><div class="tg" data-key="reward"></div></div>
        <div class="row"><div class="lbl">Avtomatik Tapşırıq Yerinə Yetir</div><div class="tg" data-key="quest"></div></div>
        <div class="row"><div class="lbl">Avtomatik Döyüş</div><div class="tg" data-key="battle"></div></div>
        <div class="row"><div class="lbl">Avtomatik Boss Döyüşü</div><div class="tg" data-key="boss"></div></div>
        <div class="row"><div class="lbl">Avtomatik Səviyyə Artır</div><div class="tg" data-key="level"></div></div>

        <div class="slider-row">
          <div class="slider-head"><span>Farm Sürəti</span><span class="val" id="speedVal">1.0x</span></div>
          <input type="range" id="farmSpeed" min="0.5" max="5" step="0.1" value="1">
        </div>

        <div class="slider-row">
          <div class="slider-head"><span>Farm Məsafəsi</span><span class="val" id="rangeVal">50 m</span></div>
          <input type="range" id="farmRange" min="5" max="200" step="5" value="50">
        </div>

        <button class="btn" onclick="TSB.farmSettings()">AVTOMATİK FARM AYARLARI</button>

        <div class="sec-title">Əlavə Bölmələr</div>
        <div class="row"><div class="lbl">Uçuş</div><div class="tg" data-key="fly"></div></div>
        <div class="row"><div class="lbl">Nişanalma Köməkçisi</div><div class="tg" data-key="aim"></div></div>
        <div class="row"><div class="lbl">ESP — Oyunçuları Görmə</div><div class="tg" data-key="esp"></div></div>

        <div class="slider-row">
          <div class="slider-head"><span>Sürət</span><span class="val" id="speedMulVal">1.0x</span></div>
          <input type="range" id="speedMul" min="1" max="10" step="0.1" value="1">
        </div>

        <div class="slider-row">
          <div class="slider-head"><span>Tullanma Gücü</span><span class="val" id="jumpVal">1.0x</span></div>
          <input type="range" id="jumpMul" min="1" max="10" step="0.1" value="1">
        </div>

        <div style="height:6px"></div>
      </div>
    </div>
  </div>
</div>

<div id="toast"></div>

<script>
const TSB = (() => {
  const MENU = document.getElementById('tsbMenu');
  const FAB  = document.getElementById('fab');
  const DOT  = document.getElementById('statusDot');
  const STXT = document.getElementById('statusText');
  const TOAST= document.getElementById('toast');
  const GATE = document.getElementById('keyGate');
  const KIN  = document.getElementById('keyInput');
  const KMSG = document.getElementById('keyMsg');

  const VALID_KEY = 'RMOD57';   // <-- AÇAR BURADA

  const DEF = {
    farm:false, enemy:false, money:false, xp:false, reward:false,
    quest:false, battle:false, boss:false, level:false,
    fly:false, aim:false, esp:false,
    farmSpeed:1, farmRange:50, speedMul:1, jumpMul:1
  };
  let state = load();

  function load(){
    try{ return Object.assign({}, DEF, JSON.parse(localStorage.getItem('tsb_menu_state')||'{}')); }
    catch(e){ return {...DEF}; }
  }
  function save(){ localStorage.setItem('tsb_menu_state', JSON.stringify(state)); }

  let toastT;
  function toast(msg){
    TOAST.textContent = msg; TOAST.classList.add('show');
    clearTimeout(toastT); toastT = setTimeout(()=>TOAST.classList.remove('show'),1400);
  }

  function pushToGame(){
    const payload = { source:'TSB_MENU', key:VALID_KEY, state:{...state}, ts:Date.now() };
    try{ if(window.parent && window.parent!==window) window.parent.postMessage(payload,'*'); }catch(e){}
    try{ if(window.GameApp && typeof window.GameApp.applySettings==='function') window.GameApp.applySettings(payload.state); }catch(e){}
    try{ document.dispatchEvent(new CustomEvent('tsb:settings',{detail:payload.state})); }catch(e){}
  }

  function refreshStatus(){
    const on = state.farm;
    DOT.classList.toggle('on', on);
    STXT.textContent = on ? 'İşləyir' : 'Bağlıdır';
  }

  /* ---- KEY YOXLAMASI ---- */
  function submitKey(){
    const v = (KIN.value||'').trim().toUpperCase();
    if(v === VALID_KEY){
      KMSG.textContent = 'AÇAR DÜZGÜNDÜR ✓';
      KMSG.classList.add('ok');
      localStorage.setItem('tsb_key_ok','1');
      setTimeout(()=>{
        GATE.classList.add('hide');
        openMenu();
        toast('Xoş gəldin! KEY: '+VALID_KEY);
      }, 550);
    } else {
      KMSG.classList.remove('ok');
      KMSG.textContent = 'YANLIŞ AÇAR — KEY: RMOD57';
      KIN.style.borderColor = '#ff004c';
      setTimeout(()=>{ KIN.style.borderColor = '#00e5ff'; }, 500);
    }
  }
  KIN.addEventListener('keydown', e=>{ if(e.key==='Enter') submitKey(); });

  /* ---- Toggle-lər ---- */
  document.querySelectorAll('.tg').forEach(el=>{
    const key = el.dataset.key;
    if(state[key]) el.classList.add('on');
    el.addEventListener('click', ()=>{
      state[key] = !state[key];
      el.classList.toggle('on', state[key]);
      if(key==='farm') toast(state.farm?'Avtomatik Farm AÇILDI':'Avtomatik Farm BAĞLANDI');
      else toast(labelOf(key)+(state[key]?' — AÇIQ':' — BAĞLI'));
      save(); refreshStatus(); pushToGame();
    });
  });

  function labelOf(k){
    const map={farm:'Avtomatik Farm',enemy:'Düşmən Məğlub Et',money:'Pul Toplama',xp:'XP Toplama',
      reward:'Mükafat Toplama',quest:'Tapşırıq',battle:'Döyüş',boss:'Boss Döyüşü',level:'Səviyyə Artırma',
      fly:'Uçuş',aim:'Nişanalma Köməkçisi',esp:'ESP'};
    return map[k]||k;
  }

  /* ---- Slider-lər ---- */
  function bindSlider(id,valId,key,fmt){
    const r=document.getElementById(id), v=document.getElementById(valId);
    r.value = state[key]; v.textContent = fmt(state[key]);
    r.addEventListener('input', ()=>{ state[key]=parseFloat(r.value); v.textContent=fmt(state[key]); save(); pushToGame(); });
  }
  bindSlider('farmSpeed','speedVal','farmSpeed', x=>x.toFixed(1)+'x');
  bindSlider('farmRange','rangeVal','farmRange', x=>Math.round(x)+' m');
  bindSlider('speedMul','speedMulVal','speedMul', x=>x.toFixed(1)+'x');
  bindSlider('jumpMul','jumpVal','jumpMul', x=>x.toFixed(1)+'x');

  /* ---- Pəncərə ---- */
  function openMenu(){
    MENU.classList.remove('hidden','min');
    FAB.classList.remove('show');
    refreshStatus(); toast('Menyu açıldı');
  }
  function closeMenu(){ MENU.classList.add('hidden'); FAB.classList.add('show'); toast('Menyu bağlandı'); }
  function minimizeMenu(){ MENU.classList.add('min'); toast('Kiçildildi — başlıqdan sürüşdür'); }

  /* ---- Sürüşdürmə ---- */
  const bar = document.getElementById('dragBar');
  let dragging=false, offX=0, offY=0;
  function setPos(x,y){ MENU.style.left=x+'px'; MENU.style.top=y+'px'; MENU.style.transform='translate(-50%,-50%)'; }
  function startDrag(e){
    dragging=true; const r=MENU.getBoundingClientRect(); const p=e.touches?e.touches[0]:e;
    offX=p.clientX-(r.left+r.width/2); offY=p.clientY-(r.top+r.height/2); bar.style.cursor='grabbing';
  }
  function moveDrag(e){
    if(!dragging) return; const p=e.touches?e.touches[0]:e; if(e.cancelable) e.preventDefault();
    let nx=p.clientX-offX, ny=p.clientY-offY; const r=MENU.getBoundingClientRect();
    nx=Math.max(r.width/2,Math.min(window.innerWidth-r.width/2,nx));
    ny=Math.max(r.height/2,Math.min(window.innerHeight-r.height/2,ny));
    setPos(nx,ny);
  }
  function endDrag(){ dragging=false; bar.style.cursor='grab'; }
  bar.addEventListener('touchstart',startDrag,{passive:true});
  window.addEventListener('touchmove',moveDrag,{passive:false});
  window.addEventListener('touchend',endDrag);
  bar.addEventListener('mousedown',startDrag);
  window.addEventListener('mousemove',moveDrag);
  window.addEventListener('mouseup',endDrag);

  /* ---- Farm ayarları ---- */
  function farmSettings(){
    const s=state;
    const lines=['AVTOMATİK FARM AYARLARI','═════════════════════','KEY: '+VALID_KEY,'─────────────────────',
      'Farm: '+(s.farm?'AÇIQ':'BAĞLI'),'Düşmən: '+(s.enemy?'AÇIQ':'BAĞLI'),'Pul: '+(s.money?'AÇIQ':'BAĞLI'),
      'XP: '+(s.xp?'AÇIQ':'BAĞLI'),'Mükafat: '+(s.reward?'AÇIQ':'BAĞLI'),'Tapşırıq: '+(s.quest?'AÇIQ':'BAĞLI'),
      'Döyüş: '+(s.battle?'AÇIQ':'BAĞLI'),'Boss: '+(s.boss?'AÇIQ':'BAĞLI'),'Səviyyə: '+(s.level?'AÇIQ':'BAĞLI'),
      'Farm Sürəti: '+s.farmSpeed.toFixed(1)+'x','Farm Məsafəsi: '+Math.round(s.farmRange)+' m',
      'Uçuş: '+(s.fly?'AÇIQ':'BAĞLI'),'Nişanalma: '+(s.aim?'AÇIQ':'BAĞLI'),'ESP: '+(s.esp?'AÇIQ':'BAĞLI'),
      'Sürət: '+s.speedMul.toFixed(1)+'x','Tullanma: '+s.jumpMul.toFixed(1)+'x'];
    toast('Ayarlar aktivləşdirildi');
    setTimeout(()=>alert(lines.join('\n')),150);
    pushToGame();
  }

  refreshStatus();

  /* Açılış: key yaddaşda varsa birbaşa menyuya, yoxsa gate göstər */
  window.addEventListener('load', ()=>{
    if(localStorage.getItem('tsb_key_ok')==='1'){
      GATE.classList.add('hide');
      openMenu();
    } else {
      GATE.classList.remove('hide');
      setTimeout(()=>KIN.focus(), 300);
    }
  });

  return { open:openMenu, close:closeMenu, minimize:minimizeMenu, farmSettings, submitKey, state, save, VALID_KEY };
})();
</script>
</body>
</html>
