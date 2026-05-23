<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>OMNIGRID | Class 7 Biology | Adolescence: A Stage of Growth and Change</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800&family=Baloo+2:wght@400;500;600;700;800&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
/* ===== MODERN MEDICAL SKETCH / BIOLOGICAL WATERCOLOR THEME ===== */
/* Override root variables for new aesthetic */
:root{
  --primary:#2A6B8A;--primary-light:#3A8BAA;--secondary:#E86B50;
  --accent:#E8A83B;--green:#4A9B7A;--pink:#C25B7A;--blue:#3A7BB5;
  --bg:#F4F1EC;--card:#FFFFFF;--card2:#F0EDE7;
  --text:#2A2830;--text-muted:#6B6478;
  --border:rgba(42,107,138,0.15);--radius:18px;
  --shadow:0 4px 24px rgba(42,107,138,0.10);
  /* Topic accent colors */
  --t1:#5BA58C;/* Mint Green */
  --t2:#C25B7A;/* Coral Pink */
  --t3:#8B6BB5;/* Soft Lavender */
  --t4:#C8A83A;/* Lemon Yellow */
  --t5:#4A8BB5;/* Sky Blue */
}

/* Paper texture bg */
body{
  background-color:var(--bg);
  background-image:
    linear-gradient(rgba(42,107,138,0.03) 1px,transparent 1px),
    linear-gradient(90deg,rgba(42,107,138,0.03) 1px,transparent 1px);
  background-size:32px 32px;
}

/* ===== HERO — High-tech Glassmorphism Bio Theme ===== */
.hero{
  background:transparent;
  min-height:96vh;
  display:flex;flex-direction:column;align-items:center;justify-content:center;
  position:relative;overflow:hidden;
}
#heroCanvas{
  position:absolute;inset:0;width:100%;height:100%;
  background:linear-gradient(160deg,#f0faf7 0%,#e8f4fb 35%,#f2eefa 65%,#fdf0f5 100%);
}
.chapter-pill{
  background:rgba(255,255,255,0.55);
  border:1.5px solid rgba(74,175,140,0.45);
  color:#1A6B50;
  font-size:0.76rem;
  font-weight:800;
  letter-spacing:3px;
  text-transform:uppercase;
  padding:6px 22px;
  border-radius:30px;
  display:inline-block;
  margin-bottom:18px;
  backdrop-filter:blur(12px);
  box-shadow:0 2px 16px rgba(74,175,140,0.15);
  animation:pillFadeIn 1s 0.2s both;
}
@keyframes pillFadeIn{from{opacity:0;transform:translateY(-12px)}to{opacity:1;transform:translateY(0)}}

/* Large "ADOLESCENCE" heading */
.chapter-label-top{
  font-family:'Baloo 2',sans-serif;
  font-size:clamp(2.8rem,8.5vw,6.8rem);
  font-weight:800;
  letter-spacing:0.06em;
  background:linear-gradient(135deg,#0A2A1F 0%,#0D3D52 25%,#1A1240 55%,#3D0A25 85%,#0A2A1F 100%);
  background-size:300% 300%;
  -webkit-background-clip:text;-webkit-text-fill-color:transparent;
  animation:bigShimmer 6s ease-in-out infinite,bigFadeIn 1s 0.3s both;
  line-height:1;margin-bottom:2px;display:block;
  filter:drop-shadow(0 2px 28px rgba(10,42,31,0.45)) drop-shadow(0 0 60px rgba(26,18,64,0.25));
  text-shadow:none;
}
@keyframes bigShimmer{0%{background-position:0% 50%}50%{background-position:100% 50%}100%{background-position:0% 50%}}
@keyframes bigFadeIn{from{opacity:0;transform:scale(0.93) translateY(18px)}to{opacity:1;transform:scale(1) translateY(0)}}

.hero-colon{
  background:linear-gradient(135deg,#2A8BA0,#7B52B8);
  -webkit-background-clip:text;-webkit-text-fill-color:transparent;
}
.hero-title{
  font-family:'Baloo 2',sans-serif;
  font-size:clamp(1.2rem,2.8vw,1.9rem)!important;
  font-weight:700;
  background:linear-gradient(90deg,#0A2030,#1A0840);
  -webkit-background-clip:text;-webkit-text-fill-color:transparent;
  letter-spacing:0.04em;line-height:1.35;margin-bottom:4px;
  animation:subFadeIn 1s 0.5s both;filter:none;
}
@keyframes subFadeIn{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}

.hero-sub{
  color:#3A5A68;font-size:0.95rem;font-weight:600;
  margin-bottom:22px;animation:subFadeIn 1s 0.75s both;opacity:0.85;
}
.hero-title-line{
  width:0;height:3px;
  background:linear-gradient(90deg,#4ABFA0,#7B52B8,#C25B7A);
  border-radius:4px;margin:10px auto 18px;
  animation:lineGrow 1.4s 0.6s cubic-bezier(0.23,1,0.32,1) forwards;
}
@keyframes lineGrow{to{width:300px}}
.mc1{background:linear-gradient(135deg,#5BA58C,#7EBFA8)} /* Mint green — Read Chapter */
.mc2{background:linear-gradient(135deg,#C25B7A,#D97B98)} /* Coral Pink — Summary */
.mc3{background:linear-gradient(135deg,#8B6BB5,#AA8ED4)}
.mc4{background:linear-gradient(135deg,#C8A83A,#DEC069)}
.mc5{background:linear-gradient(135deg,#8B6BB5,#4A8BB5)}
.mc6{background:linear-gradient(135deg,#E86B50,#F0896E)}
.mc7{background:linear-gradient(135deg,#2A6B8A,#3A8BAA)}
.mc8{background:linear-gradient(135deg,#4A9B7A,#6AB89A)}
.mc9{background:linear-gradient(135deg,#0F6E7E,#C73670)}
.mc10{background:linear-gradient(135deg,#7B3FB5,#C25B7A)}

/* ===== P1: READ CHAPTER — The Human Canvas ===== */
/* Panel wrapper with topic-specific atmosphere */
.chapter-read-wrapper{
  background:var(--card);
  border-radius:24px;
  overflow:hidden;
  box-shadow:0 8px 40px rgba(42,107,138,0.10);
  border:1px solid rgba(42,107,138,0.12);
}

/* Topic header bars */
.sec-nav-enhanced{
  display:flex;flex-wrap:wrap;gap:8px;margin-bottom:0;
  padding:20px 20px 0;
  background:var(--card);
}
.sec-btn-enhanced{
  border:2px solid transparent;
  border-radius:30px;
  padding:8px 18px;
  cursor:pointer;
  font-size:0.82rem;
  font-weight:700;
  font-family:'Baloo 2',sans-serif;
  transition:all 0.25s;
  color:#fff;
  position:relative;
  overflow:hidden;
}
.sec-btn-enhanced::before{
  content:'';position:absolute;inset:0;
  background:rgba(255,255,255,0);
  transition:background 0.2s;
}
.sec-btn-enhanced:hover::before{background:rgba(255,255,255,0.15)}
.sec-btn-e1{background:var(--t1)}
.sec-btn-e2{background:var(--t2)}
.sec-btn-e3{background:var(--t3)}
.sec-btn-e4{background:var(--t4)}
.sec-btn-e5{background:var(--t5)}
.sec-btn-enhanced.active{
  box-shadow:0 4px 18px rgba(0,0,0,0.20);
  transform:translateY(-2px);
  opacity:1!important;
}

/* Section spotlight band */
.sec-spotlight{
  height:6px;width:100%;
  transition:background 0.4s;
  margin:0;
}

/* Section content area */
.section-content-enhanced{
  padding:24px;
  display:none;
}
.section-content-enhanced.active{display:block}

/* Floating body-system silhouette (decorative) */
.topic-backdrop{
  position:relative;
  overflow:hidden;
}
.topic-backdrop::before{
  content:'';
  position:absolute;
  top:-20px;right:-30px;
  width:160px;height:200px;
  border-radius:50%;
  opacity:0.06;
  pointer-events:none;
  transition:background 0.4s,opacity 0.4s;
}
.t1-backdrop::before{background:var(--t1)}
.t2-backdrop::before{background:var(--t2)}
.t3-backdrop::before{background:var(--t3)}
.t5-backdrop::before{background:var(--t5)}
.t5-backdrop::before{background:var(--t5)}

/* Section heading style */
.sec-heading-enhanced{
  display:flex;align-items:center;gap:14px;
  margin-bottom:20px;padding-bottom:16px;
  border-bottom:2px solid var(--border);
}
.sec-num-enhanced{
  width:40px;height:40px;border-radius:12px;
  display:flex;align-items:center;justify-content:center;
  color:#fff;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.1rem;
  flex-shrink:0;
  box-shadow:0 3px 12px rgba(0,0,0,0.15);
}
.sec-title-enhanced{font-size:1.3rem;font-weight:800;color:var(--text)}

/* Sketch-style h4 */
.sketch-h4{
  font-family:'Baloo 2',sans-serif;
  font-size:1rem;
  font-weight:700;
  margin:20px 0 10px;
  padding-left:12px;
  border-left:3px solid;
  color:var(--text);
}

/* Watercolor callouts */
.wc-callout{
  position:relative;
  border-radius:16px;
  padding:14px 18px;
  margin:16px 0;
  font-size:0.9rem;
  line-height:1.7;
  overflow:hidden;
}
.wc-callout::before{
  content:'';
  position:absolute;top:0;left:0;right:0;bottom:0;
  opacity:0.08;
  border-radius:16px;
}
.wc-callout-mint{background:rgba(91,165,140,0.1);border-left:4px solid var(--t1)}
.wc-callout-mint::before{background:var(--t1)}
.wc-callout-coral{background:rgba(194,91,122,0.1);border-left:4px solid var(--t2)}
.wc-callout-coral::before{background:var(--t2)}
.wc-callout-lavender{background:rgba(139,107,181,0.1);border-left:4px solid var(--t3)}
.wc-callout-lavender::before{background:var(--t3)}
.wc-callout-amber{background:rgba(200,168,58,0.1);border-left:4px solid var(--t4)}
.wc-callout-amber::before{background:var(--t4)}
.wc-callout-sky{background:rgba(74,139,181,0.1);border-left:4px solid var(--t5)}
.wc-callout-sky::before{background:var(--t5)}

/* Organic info cards */
.wc-info-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:14px;margin:16px 0}
.wc-info-card{
  border-radius:18px;
  padding:18px;
  font-size:0.88rem;
  line-height:1.5;
  position:relative;
  overflow:hidden;
  border:1px solid rgba(0,0,0,0.06);
}
.wc-info-card h5{font-family:'Baloo 2',sans-serif;font-size:0.98rem;margin-bottom:7px}
.wc-card-mint{background:linear-gradient(135deg,rgba(91,165,140,0.12),rgba(91,165,140,0.05))}
.wc-card-coral{background:linear-gradient(135deg,rgba(194,91,122,0.12),rgba(194,91,122,0.05))}
.wc-card-lavender{background:linear-gradient(135deg,rgba(139,107,181,0.12),rgba(139,107,181,0.05))}
.wc-card-amber{background:linear-gradient(135deg,rgba(200,168,58,0.12),rgba(200,168,58,0.05))}
.wc-card-sky{background:linear-gradient(135deg,rgba(74,139,181,0.12),rgba(74,139,181,0.05))}

/* Enhanced tables */
.wc-table{width:100%;border-collapse:collapse;border-radius:14px;overflow:hidden;margin:16px 0;font-size:0.88rem}
.wc-table th{color:#fff;padding:11px 14px;text-align:left;font-family:'Baloo 2',sans-serif;font-weight:700}
.wc-table td{padding:10px 14px;border-bottom:1px solid var(--border)}
.wc-table tr:nth-child(even) td{background:rgba(0,0,0,0.02)}
.wc-table tr:hover td{background:rgba(42,107,138,0.04)}

/* MCQ blocks — soft */
.wc-mcq-block{
  background:var(--card2);
  border-radius:18px;
  padding:18px;
  margin-top:24px;
  border:1px solid var(--border);
}
.wc-mcq-block h4{font-size:1rem;margin-bottom:14px;font-family:'Baloo 2',sans-serif}
.mcq-opt{transition:all 0.2s;font-family:'Nunito',sans-serif}
.mcq-opt:hover{border-color:var(--primary);background:rgba(42,107,138,0.05)}
.mcq-opt.correct{background:rgba(74,155,122,0.12);border-color:var(--green);color:#1A5C3A}
.mcq-opt.wrong{background:rgba(194,91,122,0.1);border-color:var(--pink);color:#7A1A3A}

/* Myth fact — watercolor style */
.wc-myth-grid{display:grid;gap:12px;margin:16px 0}
.wc-myth-row{display:grid;grid-template-columns:1fr 1fr;gap:14px;align-items:start}
.wc-myth-box{border-radius:14px;padding:14px;font-size:0.85rem;line-height:1.5}
.wc-myth-box.myth{background:rgba(194,91,122,0.07);border-left:4px solid #C25B7A;color:#6A1A3A}
.wc-myth-box.fact{background:rgba(74,155,122,0.08);border-left:4px solid #4A9B7A;color:#1A4A3A}
.wc-myth-box strong{display:block;margin-bottom:4px;font-family:'Baloo 2',sans-serif}

/* ===== GLOBAL LANGUAGE TOGGLE ===== */
.global-lang-bar{
  display:inline-flex;align-items:center;gap:4px;
  background:rgba(255,255,255,0.18);
  border:1.5px solid rgba(255,255,255,0.35);
  border-radius:30px;padding:5px 6px;
  backdrop-filter:blur(12px);
  box-shadow:0 4px 20px rgba(0,0,0,0.12);
}
.global-lang-btn{
  padding:7px 18px;border-radius:22px;border:none;
  cursor:pointer;font-family:'Baloo 2',sans-serif;font-weight:800;
  font-size:0.82rem;transition:all 0.22s;
  background:transparent;color:rgba(20,30,50,0.65);letter-spacing:0.3px;
}
.global-lang-btn.gl-active-en{
  background:linear-gradient(135deg,#0A3D52,#1A6B8A);
  color:#fff;box-shadow:0 3px 12px rgba(10,61,82,0.35);
}
.global-lang-btn.gl-active-hi{
  background:linear-gradient(135deg,#c0392b,#e67e22);
  color:#fff;box-shadow:0 3px 12px rgba(192,57,43,0.35);
}
.hero-lang-wrap{
  display:flex;flex-direction:column;align-items:center;gap:6px;
  margin-bottom:24px;
}
.hero-lang-label{
  font-size:0.72rem;font-weight:700;letter-spacing:1.5px;
  color:rgba(10,30,50,0.55);text-transform:uppercase;
}
/* Global hide/show by language */
.g-en{display:block!important;}
.g-hi{display:none!important;}
body.lang-hindi .g-en{display:none!important;}
body.lang-hindi .g-hi{display:block!important;}
/* inline elements */
span.g-en{display:inline!important;}
span.g-hi{display:none!important;}
body.lang-hindi span.g-en{display:none!important;}
body.lang-hindi span.g-hi{display:inline!important;}
/* header badge */
.header-lang-badge{
  display:flex;align-items:center;gap:3px;
  background:rgba(255,255,255,0.12);
  border:1px solid rgba(255,255,255,0.2);
  border-radius:20px;padding:3px 10px;
  font-size:0.7rem;font-weight:700;color:var(--text-muted);
  cursor:pointer;transition:all 0.2s;
}
.header-lang-badge:hover{background:rgba(42,107,138,0.1);}

.lang-toggle-bar{
  display:flex;align-items:center;gap:10px;
  background:var(--card2);border-radius:30px;
  padding:6px 8px;margin-bottom:0;
  border:1px solid var(--border);
  width:fit-content;
}
.lang-btn{
  padding:7px 18px;border-radius:22px;
  border:none;cursor:pointer;
  font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.82rem;
  transition:all 0.22s;background:transparent;color:var(--text-muted);
}
.lang-btn.active{
  background:linear-gradient(135deg,var(--primary),var(--primary-light));
  color:#fff;box-shadow:0 3px 10px rgba(42,107,138,0.25);
}
.lang-btn.hi-active{
  background:linear-gradient(135deg,#e67e22,#f0a500);
  color:#fff;box-shadow:0 3px 10px rgba(230,126,34,0.25);
}
.lang-en,.lang-hi{transition:opacity 0.2s;}
.lang-hi{display:none;}
.lang-hi .prose{font-size:1rem;line-height:1.85;}
.lang-hi .sketch-h4{font-size:1.02rem;}
.lang-hi .wc-callout{font-size:0.95rem;line-height:1.8;}
.lang-hi table{font-size:0.9rem;}
.lang-hi .wc-info-card h5{font-size:0.95rem;}
.lang-hi .wc-info-card{font-size:0.88rem;line-height:1.7;}
.lang-hi .wc-myth-box{font-size:0.88rem;}
.summary-intro{
  background:linear-gradient(135deg,rgba(91,165,140,0.08),rgba(194,91,122,0.06));
  border-radius:18px;
  padding:18px 24px;
  margin-bottom:24px;
  border:1px solid rgba(91,165,140,0.2);
}
.fc-wc-grid{
  display:grid;
  grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
  gap:18px;
  margin-top:4px;
}
.fc-wc{
  height:220px;
  perspective:1000px;
  cursor:pointer;
}
.fc-wc-inner{
  position:relative;width:100%;height:100%;
  transition:transform 0.65s cubic-bezier(0.23,1,0.32,1);
  transform-style:preserve-3d;
}
.fc-wc.flipped .fc-wc-inner{transform:rotateY(180deg)}
.fc-wc-front,.fc-wc-back{
  position:absolute;inset:0;
  border-radius:20px;
  backface-visibility:hidden;
  padding:22px;
  display:flex;flex-direction:column;
  justify-content:center;align-items:center;text-align:center;
  border:1px solid rgba(255,255,255,0.3);
  box-shadow:0 6px 24px rgba(0,0,0,0.10);
}
.fc-wc-front{position:relative;overflow:hidden;}
.fc-wc-front::after{
  content:'';position:absolute;
  top:-30%;right:-20%;
  width:80%;height:80%;
  border-radius:50%;
  background:rgba(255,255,255,0.1);
  pointer-events:none;
}
.fc-wc-back{
  background:var(--card);
  backface-visibility:hidden;
  transform:rotateY(180deg);
  align-items:flex-start;
  text-align:left;
  padding:18px;
}
.fc-wc-icon{font-size:2.2rem;margin-bottom:8px;filter:drop-shadow(0 2px 6px rgba(0,0,0,0.15))}
.fc-wc-name{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.05rem;color:#fff;margin-bottom:6px}
.fc-wc-tap{font-size:0.7rem;color:rgba(255,255,255,0.75);letter-spacing:0.5px}
.fc-wc-back-name{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem;margin-bottom:8px}
.fc-wc-def{font-size:0.82rem;line-height:1.55;color:var(--text);margin-bottom:8px}
.fc-wc-ex{
  background:rgba(91,165,140,0.1);
  border:1px solid rgba(91,165,140,0.25);
  border-radius:10px;
  padding:7px 10px;
  font-size:0.78rem;
  color:#2A6B5A;
  font-weight:600;
  width:100%;
}

/* Summary topic headers */
.summary-topic-header{
  font-family:'Baloo 2',sans-serif;
  font-size:1.05rem;
  font-weight:800;
  margin:28px 0 14px;
  padding:8px 16px;
  border-radius:30px;
  color:#fff;
  display:inline-block;
}

/* Sound feedback */
.sound-ripple{
  position:fixed;
  pointer-events:none;
  z-index:9999;
  border-radius:50%;
  width:40px;height:40px;
  transform:scale(0);
  opacity:0.6;
  animation:rippleOut 0.5s ease-out forwards;
}
@keyframes rippleOut{
  from{transform:scale(0);opacity:0.6}
  to{transform:scale(3);opacity:0}
}

/* Keyword chip — new style */
.kw{
  color:var(--primary);
  font-weight:700;
  cursor:pointer;
  border-bottom:2px dashed rgba(42,107,138,0.5);
  transition:background 0.2s;
  border-radius:4px;padding:0 3px;
}
.kw:hover{background:rgba(42,107,138,0.08)}

/* Progress dots for chapter */
.ch-progress-dots{
  display:flex;gap:8px;justify-content:center;
  padding:16px 0 0;
}
.ch-dot{
  width:10px;height:10px;border-radius:50%;
  background:var(--border);
  transition:all 0.3s;
  cursor:pointer;
}
.ch-dot.active{transform:scale(1.4);}

@media(max-width:600px){
  .wc-myth-row{grid-template-columns:1fr}
  .fc-wc-grid{grid-template-columns:1fr 1fr}
  .fc-wc{height:190px}
}

*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Quicksand',sans-serif;color:var(--text);min-height:100vh;position:relative;z-index:1;}
h1,h2,h3,h4{font-family:'Baloo 2',sans-serif}

/* HEADER */
.header{position:sticky;top:0;z-index:200;background:rgba(244,241,236,0.95);backdrop-filter:blur(12px);border-bottom:1px solid var(--border);padding:12px 24px;display:flex;align-items:center;justify-content:space-between;gap:12px}
.logo{font-family:'Baloo 2',sans-serif;font-size:1.5rem;font-weight:800;background:linear-gradient(135deg,var(--primary),var(--t2));-webkit-background-clip:text;-webkit-text-fill-color:transparent;letter-spacing:-1px}
.header-mid{font-size:0.85rem;color:var(--text-muted);font-weight:600;text-align:center}
.header-right{display:flex;align-items:center;gap:10px}
.ch-badge{background:linear-gradient(135deg,var(--t1),var(--primary));color:#fff;padding:4px 12px;border-radius:20px;font-size:0.75rem;font-weight:700}

/* HERO */
.hero{position:relative;overflow:hidden;min-height:360px;display:flex;flex-direction:column;align-items:center;justify-content:center;padding:40px 20px 20px;text-align:center}
#heroCanvas{position:absolute;inset:0;width:100%;height:100%}
.hero-content{position:relative;z-index:3}
.chapter-pill{display:inline-block;background:rgba(168,85,247,0.14);border:1.5px solid rgba(100,40,180,0.45);color:#3d0a7a;padding:6px 18px;border-radius:30px;font-size:0.8rem;font-weight:800;margin-bottom:14px;letter-spacing:1px}
.hero-title{font-size:clamp(1.8rem,5vw,3rem);font-weight:800;background:linear-gradient(135deg,var(--primary) 0%,var(--pink) 50%,var(--secondary) 100%);-webkit-background-clip:text;-webkit-text-fill-color:transparent;line-height:1.2;margin-bottom:10px}
.hero-sub{color:#0d1f35;font-size:1rem;font-weight:700;margin-bottom:20px;opacity:0.92;}
#showcaseCanvas{
  border-radius:var(--radius);
  background:rgba(255,255,255,0.18);
  border:3px solid rgba(255,255,255,0.75);
  display:block;
  margin:0 auto;
  max-width:600px;
  width:100%;
  backdrop-filter:blur(12px);
  box-shadow:0 0 0 1px rgba(74,175,140,0.5), 0 8px 32px rgba(42,107,138,0.28), 0 0 40px rgba(194,91,122,0.15);
  animation:teaser-glow 3s ease-in-out infinite;
}
@keyframes teaser-glow{
  0%,100%{box-shadow:0 0 0 1px rgba(74,175,140,0.5), 0 8px 32px rgba(42,107,138,0.28), 0 0 40px rgba(194,91,122,0.15);}
  50%{box-shadow:0 0 0 2px rgba(74,175,140,0.7), 0 12px 40px rgba(42,107,138,0.40), 0 0 60px rgba(194,91,122,0.25);}
}

/* MENU CARDS */
.menu-section{padding:20px 16px;position:relative;z-index:2}
.menu-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(130px,1fr));gap:14px;max-width:1100px;margin:0 auto}
.menu-card{
  border-radius:var(--radius);padding:20px 10px 16px;cursor:pointer;text-align:center;
  transition:transform 0.25s cubic-bezier(0.23,1,0.32,1),box-shadow 0.25s,filter 0.25s;
  border:none;outline:none;color:#fff;
  font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.82rem;line-height:1.3;
  box-shadow:0 4px 20px rgba(0,0,0,0.14);
  position:relative;overflow:hidden;
}
.menu-card::before{
  content:'';position:absolute;inset:0;
  background:linear-gradient(180deg,rgba(255,255,255,0.18) 0%,rgba(255,255,255,0) 60%);
  pointer-events:none;
}
.menu-card::after{
  content:'';position:absolute;
  width:160%;height:160%;
  top:-30%;left:-30%;
  background:radial-gradient(circle,rgba(255,255,255,0.22) 0%,transparent 70%);
  opacity:0;transition:opacity 0.3s;
  pointer-events:none;
}
.menu-card:hover::after{opacity:1}
.menu-card:hover{transform:translateY(-5px) scale(1.04);box-shadow:0 14px 36px rgba(0,0,0,0.22);filter:brightness(1.08)}
.menu-card.active{transform:translateY(-5px) scale(1.04);box-shadow:0 14px 36px rgba(0,0,0,0.28);filter:brightness(1.1)}
.menu-card .card-icon{font-size:1.9rem;display:block;margin-bottom:6px;transition:transform 0.3s;filter:drop-shadow(0 2px 4px rgba(0,0,0,0.18))}
.menu-card:hover .card-icon{transform:scale(1.2) rotate(-5deg)}
/* Ripple */
.ripple{
  position:absolute;border-radius:50%;
  transform:scale(0);animation:rippleAnim 0.55s linear;
  background:rgba(255,255,255,0.35);pointer-events:none;
}
@keyframes rippleAnim{to{transform:scale(4);opacity:0}}
.mc1{background:linear-gradient(135deg,#FF6B35,#FF8C42)}
.mc2{background:linear-gradient(135deg,#0891B2,#06B6D4)}
.mc3{background:linear-gradient(135deg,#7C3AED,#A855F7)}
.mc4{background:linear-gradient(135deg,#059669,#10B981)}
.mc5{background:linear-gradient(135deg,#DB2777,#F472B6)}
.mc6{background:linear-gradient(135deg,#D97706,#F59E0B)}
.mc7{background:linear-gradient(135deg,#6C3CE1,#8B5CF6)}
.mc8{background:linear-gradient(135deg,#0F766E,#14B8A6)}

/* PANELS */
.panel-container{max-width:980px;margin:0 auto;padding:0 16px 60px;position:relative;z-index:2}
.panel{display:none;animation:fadeUp 0.3s ease}
.panel.active{display:block}
@keyframes fadeUp{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
.panel-title{font-family:'Baloo 2',sans-serif;font-size:1.4rem;font-weight:800;color:var(--text);margin-bottom:16px;padding-top:20px;border-left:4px solid var(--primary);padding-left:14px}

/* SECTION NAV */
.sec-nav{display:flex;flex-wrap:wrap;gap:8px;margin-bottom:20px}
.sec-btn{background:var(--card2);border:1px solid var(--border);border-radius:30px;padding:6px 14px;cursor:pointer;font-size:0.8rem;font-weight:700;color:var(--primary);transition:all 0.2s}
.sec-btn.active,.sec-btn:hover{background:var(--primary);color:#fff;border-color:var(--primary)}
.section-content{display:none}.section-content.active{display:block}

/* PROSE */
.prose{line-height:1.8;color:var(--text);margin-bottom:12px;font-size:0.95rem}
.section-header{display:flex;align-items:center;gap:12px;margin-bottom:16px;padding-bottom:12px;border-bottom:2px solid var(--border)}
.sec-num{background:var(--primary);color:#fff;border-radius:12px;padding:4px 12px;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem}
.sec-title{font-size:1.3rem;font-weight:800;color:var(--text)}
.callout{background:linear-gradient(135deg,#FFF7ED,#FEF3C7);border-left:4px solid var(--accent);border-radius:12px;padding:14px 16px;margin:16px 0;font-size:0.9rem}
.callout strong{color:var(--accent);font-family:'Baloo 2',sans-serif}
.callout-green{background:linear-gradient(135deg,#F0FDF4,#ECFDF5);border-left:4px solid var(--green)}
.callout-pink{background:linear-gradient(135deg,#FDF2F8,#FCE7F3);border-left:4px solid var(--pink)}
.callout-blue{background:linear-gradient(135deg,#EFF6FF,#DBEAFE);border-left:4px solid var(--blue)}
.kw{color:var(--primary);font-weight:700;cursor:pointer;border-bottom:2px dashed var(--primary-light);transition:background 0.2s;border-radius:4px;padding:0 2px}
.kw:hover{background:rgba(108,60,225,0.1)}

/* KW POPUP */
.kw-popup{position:fixed;z-index:9999;background:#1E1040;color:#fff;border-radius:14px;padding:14px 16px;max-width:280px;box-shadow:0 8px 32px rgba(0,0,0,0.3);font-size:0.85rem;display:none;pointer-events:none}
.kw-popup .kw-title{color:#F59E0B;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem;margin-bottom:6px}
.kw-popup .kw-def{margin-bottom:8px;line-height:1.5}
.kw-popup .kw-ex{background:rgba(5,150,105,0.2);border:1px solid var(--green);border-radius:8px;padding:6px 10px;font-size:0.8rem;color:#6EE7B7}

/* INFO BOXES */
.info-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:12px;margin:16px 0}
.info-card{border-radius:14px;padding:16px;font-size:0.88rem;line-height:1.5}
.info-card h5{font-family:'Baloo 2',sans-serif;font-size:1rem;margin-bottom:6px}
.info-card.male{background:linear-gradient(135deg,#EFF6FF,#DBEAFE);border:1px solid #93C5FD}
.info-card.female{background:linear-gradient(135deg,#FDF2F8,#FCE7F3);border:1px solid #F9A8D4}
.info-card.both{background:linear-gradient(135deg,#F0FDF4,#DCFCE7);border:1px solid #86EFAC}

/* TABLE */
.info-table{width:100%;border-collapse:collapse;border-radius:12px;overflow:hidden;margin:16px 0;font-size:0.88rem}
.info-table th{background:var(--primary);color:#fff;padding:10px 12px;text-align:left;font-family:'Baloo 2',sans-serif}
.info-table td{padding:9px 12px;border-bottom:1px solid var(--border)}
.info-table tr:nth-child(even) td{background:var(--card2)}
.info-table tr:hover td{background:rgba(108,60,225,0.06)}

/* MCQ in chapter */
.mcq-block{background:var(--card2);border-radius:var(--radius);padding:16px;margin-top:20px}
.mcq-block h4{font-size:1rem;margin-bottom:12px;color:var(--primary);font-family:'Baloo 2',sans-serif}
.mcq-item{margin-bottom:16px;padding-bottom:16px;border-bottom:1px solid var(--border)}
.mcq-item:last-child{border-bottom:none;margin-bottom:0;padding-bottom:0}
.mcq-q{font-weight:600;margin-bottom:8px;font-size:0.9rem}
.mcq-opts{display:flex;flex-direction:column;gap:6px}
.mcq-opt{background:var(--card);border:1px solid var(--border);border-radius:10px;padding:8px 12px;cursor:pointer;font-size:0.85rem;transition:all 0.2s;text-align:left}
.mcq-opt:hover{border-color:var(--primary);background:rgba(108,60,225,0.05)}
.mcq-opt.correct{background:#ECFDF5;border-color:var(--green);color:var(--green)}
.mcq-opt.wrong{background:#FEF2F2;border-color:#EF4444;color:#EF4444}
.mcq-feedback{margin-top:8px;font-size:0.82rem;padding:6px 10px;border-radius:8px;display:none}
.mcq-feedback.show{display:block}
.mcq-feedback.correct{background:#ECFDF5;color:var(--green)}
.mcq-feedback.wrong{background:#FEF2F2;color:#EF4444}

/* FLASHCARDS */
.flashcard-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:16px}
.flashcard{height:210px;perspective:1000px;cursor:pointer}
.fc-inner{position:relative;width:100%;height:100%;transition:transform 0.6s;transform-style:preserve-3d}
.flashcard.flipped .fc-inner{transform:rotateY(180deg)}
.fc-front,.fc-back{position:absolute;inset:0;border-radius:var(--radius);backface-visibility:hidden;padding:20px;display:flex;flex-direction:column;justify-content:center;align-items:center;text-align:center}
.fc-front{color:#fff}
.fc-back{background:var(--card);backface-visibility:hidden;transform:rotateY(180deg);padding:16px;align-items:flex-start;text-align:left}
.fc-icon{font-size:2rem;margin-bottom:8px}
.fc-name{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.05rem;margin-bottom:6px}
.fc-tap{font-size:0.72rem;opacity:0.8}
.fc-def{font-size:0.82rem;line-height:1.5;margin-bottom:8px;color:var(--text)}
.fc-example{background:#ECFDF5;border-radius:8px;padding:8px;font-size:0.78rem;color:var(--green);font-weight:600;width:100%}

/* QUIZ (Masterclass) */
.quiz-level-btn{padding:10px 20px;border-radius:30px;border:2px solid var(--primary);background:transparent;cursor:pointer;font-weight:700;font-size:0.85rem;transition:all 0.2s;font-family:'Baloo 2',sans-serif;color:var(--primary)}
.quiz-level-btn.active{background:var(--primary);color:#fff}
.quiz-card{background:var(--card);border-radius:var(--radius);padding:24px;box-shadow:var(--shadow)}
.quiz-progress-bar{height:8px;background:var(--card2);border-radius:10px;margin-bottom:16px;overflow:hidden}
.quiz-progress-fill{height:100%;background:linear-gradient(90deg,var(--primary),var(--pink));border-radius:10px;transition:width 0.4s}
.quiz-score{font-weight:700;color:var(--primary);font-family:'Baloo 2',sans-serif}
.quiz-q-text{font-size:1rem;font-weight:700;margin-bottom:16px;line-height:1.5}
.diff-tag{display:inline-block;padding:2px 10px;border-radius:20px;font-size:0.72rem;font-weight:700;margin-bottom:8px}
.diff-easy{background:#ECFDF5;color:var(--green)}
.diff-medium{background:#FFF7ED;color:#D97706}
.diff-hard{background:#FEF2F2;color:#EF4444}
.quiz-opt{width:100%;text-align:left;background:var(--card2);border:2px solid var(--border);border-radius:12px;padding:10px 14px;cursor:pointer;font-size:0.9rem;margin-bottom:8px;transition:all 0.2s;font-family:'Quicksand',sans-serif;font-weight:600}
.quiz-opt:hover:not(:disabled){border-color:var(--primary);background:rgba(108,60,225,0.08)}
.quiz-opt.correct{background:#ECFDF5;border-color:var(--green);color:var(--green)}
.quiz-opt.wrong{background:#FEF2F2;border-color:#EF4444;color:#EF4444}
.quiz-explanation{background:var(--card2);border-radius:10px;padding:12px;font-size:0.85rem;margin-top:10px;display:none;line-height:1.5}
.quiz-explanation.show{display:block}
.next-btn{background:linear-gradient(135deg,var(--primary),var(--pink));color:#fff;border:none;border-radius:30px;padding:10px 28px;cursor:pointer;font-weight:700;font-family:'Baloo 2',sans-serif;font-size:0.95rem;margin-top:12px;display:none}
.next-btn.show{display:inline-block}
.score-card{text-align:center;padding:32px}
.score-big{font-size:3rem;font-weight:800;font-family:'Baloo 2',sans-serif;background:linear-gradient(135deg,var(--primary),var(--pink));-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.grade-badge{display:inline-block;padding:8px 24px;border-radius:30px;font-size:1.2rem;font-weight:800;font-family:'Baloo 2',sans-serif;margin:12px 0}

/* MIND MAP */
/* MIND MAP handled by digital interactive component */

/* ACTIVITIES */
.activity-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:16px}
.activity-card{background:var(--card);border-radius:var(--radius);padding:20px;box-shadow:var(--shadow);border:1px solid var(--border)}
.activity-title{font-family:'Baloo 2',sans-serif;font-weight:700;font-size:1.05rem;margin-bottom:6px;color:var(--primary)}
.activity-desc{font-size:0.85rem;color:var(--text-muted);margin-bottom:14px}
.act-btn{background:linear-gradient(135deg,var(--primary),var(--primary-light));color:#fff;border:none;border-radius:20px;padding:7px 18px;cursor:pointer;font-weight:700;font-size:0.82rem;font-family:'Baloo 2',sans-serif;transition:transform 0.2s}
.act-btn:hover{transform:translateY(-2px)}
.act-area{margin-top:12px;background:var(--card2);border-radius:12px;padding:12px;display:none}
.act-area.show{display:block}
.act-feedback{margin-top:8px;font-size:0.85rem;padding:8px;border-radius:8px;font-weight:600}
.act-feedback.correct{background:#ECFDF5;color:var(--green)}
.act-feedback.wrong{background:#FEF2F2;color:#EF4444}
.show-sol-btn{background:var(--primary);color:#fff;border:none;border-radius:20px;padding:6px 14px;cursor:pointer;font-size:0.82rem;font-weight:700;margin-top:8px}
.solution-box{background:var(--card2);border-radius:10px;padding:12px;margin-top:8px;display:none;font-size:0.85rem;line-height:1.6;border-left:3px solid var(--primary)}
.solution-box.show{display:block}

/* REPORT CARD */
.report-hero{background:linear-gradient(135deg,var(--primary),var(--pink));color:#fff;border-radius:var(--radius);padding:24px;text-align:center;margin-bottom:20px}
.stats-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:20px}
.stat-card{background:var(--card);border-radius:14px;padding:16px;text-align:center;box-shadow:var(--shadow)}
.stat-val{font-size:1.8rem;font-weight:800;font-family:'Baloo 2',sans-serif;color:var(--primary)}
.stat-label{font-size:0.75rem;color:var(--text-muted);font-weight:600}
.topic-bar{margin-bottom:10px}
.topic-label{font-size:0.82rem;font-weight:600;margin-bottom:4px;display:flex;justify-content:space-between}
.bar-bg{height:10px;background:var(--card2);border-radius:10px;overflow:hidden}
.bar-fill{height:100%;border-radius:10px;background:linear-gradient(90deg,var(--primary),var(--pink));transition:width 0.8s}
.topic-tags{display:flex;flex-wrap:wrap;gap:8px;margin:14px 0}
.topic-tag{padding:4px 12px;border-radius:20px;font-size:0.78rem;font-weight:700}
.tag-strong{background:#ECFDF5;color:var(--green)}
.tag-weak{background:#FFF7ED;color:#D97706}

/* CHAT / ASK DOUBT */
.chat-box{background:var(--card);border-radius:var(--radius);box-shadow:var(--shadow);overflow:hidden;border:1px solid var(--border)}
.chat-header{background:linear-gradient(135deg,#0F766E,#14B8A6);color:#fff;padding:16px 20px}
.chat-msgs{height:360px;overflow-y:auto;padding:16px;display:flex;flex-direction:column;gap:10px}
.msg{max-width:82%;padding:10px 14px;border-radius:14px;font-size:0.88rem;line-height:1.5}
.msg.bot{background:var(--card2);border-radius:14px 14px 14px 4px;align-self:flex-start}
.msg.user{background:linear-gradient(135deg,var(--primary),var(--primary-light));color:#fff;border-radius:14px 14px 4px 14px;align-self:flex-end}
.chat-suggestions{display:flex;flex-wrap:wrap;gap:8px;padding:12px 16px;border-top:1px solid var(--border)}
.sug-btn{background:var(--card2);border:1px solid var(--border);border-radius:20px;padding:6px 12px;cursor:pointer;font-size:0.78rem;font-weight:600;color:var(--primary);transition:all 0.2s}
.sug-btn:hover{background:var(--primary);color:#fff}
.chat-input-row{display:flex;gap:8px;padding:12px 16px;border-top:1px solid var(--border);align-items:center}
.chat-input{flex:1;border:1px solid var(--border);border-radius:10px;padding:8px 12px;font-size:0.88rem;font-family:'Nunito',sans-serif;outline:none}
.chat-input:focus{border-color:var(--primary)}
.send-btn,.mic-btn{border:none;border-radius:10px;padding:8px 12px;cursor:pointer;font-size:1rem;transition:all 0.2s}
.send-btn{background:var(--primary);color:#fff}
.mic-btn{background:var(--card2);color:var(--text)}
.mic-btn:hover,.send-btn:hover{transform:translateY(-2px)}
.chat-typing{font-size:0.8rem;color:var(--text-muted);padding:4px 16px;display:none}

/* FAB */
.fab{position:fixed;bottom:24px;right:24px;z-index:500;background:linear-gradient(135deg,var(--primary),var(--pink));color:#fff;border:none;border-radius:50%;width:56px;height:56px;font-size:1.4rem;cursor:pointer;box-shadow:0 6px 24px rgba(108,60,225,0.35);transition:transform 0.2s}
.fab:hover{transform:scale(1.1)}
.fab-panel{position:fixed;bottom:90px;right:24px;z-index:499;background:var(--card);border-radius:var(--radius);box-shadow:0 8px 40px rgba(0,0,0,0.18);width:320px;display:none;overflow:hidden;border:1px solid var(--border)}
.fab-panel.show{display:block}

/* TOAST */
.toast{position:fixed;bottom:100px;left:50%;transform:translateX(-50%);background:#1E1040;color:#fff;padding:10px 20px;border-radius:30px;font-size:0.85rem;font-weight:600;z-index:9999;display:none}
.toast.show{display:block}

/* TTS POPUP */
.tts-popup{position:fixed;z-index:9998;background:var(--card);border:1px solid var(--border);border-radius:12px;padding:10px 14px;box-shadow:0 4px 20px rgba(0,0,0,0.15);display:none;align-items:center;gap:8px;font-size:0.82rem}
.tts-popup.show{display:flex}
.tts-btn{border:none;background:var(--card2);border-radius:8px;padding:4px 10px;cursor:pointer;font-size:0.78rem;font-weight:700;color:var(--primary)}
.tts-speed{border:1px solid var(--border);border-radius:6px;padding:2px 6px;font-size:0.78rem}

/* MYTH FACT */
.myth-fact-grid{display:grid;gap:10px;margin:16px 0}
.myth-row{display:grid;grid-template-columns:1fr 1fr;gap:12px;align-items:start}
.myth-box{border-radius:12px;padding:12px;font-size:0.85rem;line-height:1.5}
.myth-box.myth{background:#FEF2F2;border-left:4px solid #EF4444;color:#7F1D1D}
.myth-box.fact{background:#ECFDF5;border-left:4px solid var(--green);color:#064E3B}
.myth-box strong{display:block;margin-bottom:4px;font-family:'Baloo 2',sans-serif;font-size:0.95rem}

/* FILL BLANK */
.fill-blank{border:none;border-bottom:2px solid var(--primary);background:transparent;font-family:'Nunito',sans-serif;font-size:0.9rem;padding:2px 4px;width:120px;outline:none;color:var(--primary);font-weight:700}
.match-item{display:flex;gap:8px;align-items:center;margin-bottom:8px}
.match-item select{border:1px solid var(--border);border-radius:8px;padding:4px 8px;font-family:'Nunito',sans-serif;font-size:0.85rem}

@media(max-width:600px){
  .stats-grid{grid-template-columns:repeat(2,1fr)}
  .menu-grid{grid-template-columns:repeat(2,1fr)}
  .fab-panel{width:calc(100vw - 32px);right:16px}
  .myth-row{grid-template-columns:1fr}
}

/* ===== EXAM QUESTIONS PANEL STYLES ===== */
.eq-header-box{
  background:linear-gradient(135deg,#0F6E7E,#1A8A9E);
  color:#fff;border-radius:18px;
  padding:24px 28px;margin-bottom:20px;
  box-shadow:0 10px 40px rgba(15,110,126,0.20);
  position:relative;overflow:hidden;
}
.eq-header-box::before{content:'';position:absolute;top:-50px;right:-50px;width:200px;height:200px;border-radius:50%;background:rgba(255,255,255,0.07);}
.eq-header-box::after{content:'';position:absolute;bottom:-30px;left:-30px;width:130px;height:130px;border-radius:50%;background:rgba(255,255,255,0.05);}
.eq-header-box h3{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.4rem;margin-bottom:5px;position:relative;z-index:1;}
.eq-header-box p{opacity:0.92;font-size:0.9rem;margin-bottom:14px;position:relative;z-index:1;}
.eq-meta{display:flex;flex-wrap:wrap;gap:8px;position:relative;z-index:1;}
.eq-meta-pill{background:rgba(255,255,255,0.18);backdrop-filter:blur(6px);padding:6px 13px;border-radius:30px;font-size:0.82rem;font-weight:700;border:1px solid rgba(255,255,255,0.25);}

.eq-marks-strip{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin-bottom:20px;}
.eq-ms-item{background:var(--card);border-radius:16px;padding:16px 12px;text-align:center;box-shadow:var(--shadow);transition:transform .3s;cursor:default;}
.eq-ms-item:hover{transform:translateY(-3px);}
.eq-ms-item:nth-child(1){border-top:4px solid #1A8A9E;}
.eq-ms-item:nth-child(2){border-top:4px solid #C73670;}
.eq-ms-item:nth-child(3){border-top:4px solid #8B5CC4;}
.eq-ms-item:nth-child(4){border-top:4px solid #2E9D5F;}
.eq-ms-num{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:2rem;display:block;line-height:1;margin-bottom:6px;}
.eq-ms-item:nth-child(1) .eq-ms-num{color:#0F6E7E;}
.eq-ms-item:nth-child(2) .eq-ms-num{color:#A8275D;}
.eq-ms-item:nth-child(3) .eq-ms-num{color:#6B3FA0;}
.eq-ms-item:nth-child(4) .eq-ms-num{color:#1B7A4F;}
.eq-ms-lbl{font-size:0.74rem;color:var(--text-muted);font-weight:700;line-height:1.4;}
.eq-ms-lbl strong{display:block;color:var(--text);font-size:0.82rem;margin-top:3px;}

.eq-instructions{background:rgba(15,110,126,0.07);border-left:5px solid #0F6E7E;border-radius:0 12px 12px 0;padding:16px 20px;margin-bottom:20px;font-size:0.9rem;}
.eq-instructions strong{color:#0F6E7E;display:block;margin-bottom:8px;font-size:0.98rem;font-family:'Baloo 2',sans-serif;}
.eq-instructions ul{list-style:none;padding:0;}
.eq-instructions li{padding:3px 0;padding-left:18px;position:relative;color:var(--text-muted);}
.eq-instructions li::before{content:'•';position:absolute;left:0;color:#0F6E7E;font-weight:800;}

.eq-controls{display:flex;gap:10px;margin-bottom:22px;flex-wrap:wrap;}
.eq-ctrl-btn{background:var(--card);color:#0F6E7E;border:2px solid #0F6E7E;padding:9px 20px;border-radius:30px;font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.85rem;cursor:pointer;transition:all .25s;}
.eq-ctrl-btn:hover{background:#0F6E7E;color:#fff;}

.eq-section-nav{display:flex;gap:8px;margin-bottom:20px;flex-wrap:wrap;background:rgba(15,110,126,0.05);border-radius:14px;padding:10px;border:1px solid rgba(15,110,126,0.1);}
.eq-nav-btn{flex:1;padding:9px 14px;background:transparent;border:none;border-radius:10px;font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.84rem;color:var(--text-muted);cursor:pointer;transition:all .25s;text-align:center;min-width:80px;}
.eq-nav-btn:hover{background:var(--card2);}
.eq-nav-a{background:#0F6E7E!important;color:#fff!important;}
.eq-nav-b{background:#A8275D!important;color:#fff!important;}
.eq-nav-c{background:#6B3FA0!important;color:#fff!important;}

.eq-sec-banner{border-radius:16px;padding:20px 24px;margin:28px 0 18px;color:#fff;display:flex;align-items:center;gap:14px;box-shadow:var(--shadow);}
.eq-sec-a{background:linear-gradient(135deg,#0F6E7E,#1A8A9E);}
.eq-sec-b{background:linear-gradient(135deg,#A8275D,#C73670);}
.eq-sec-c{background:linear-gradient(135deg,#6B3FA0,#8B5CC4);}
.eq-sec-banner .eq-letter{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:2rem;width:52px;height:52px;background:rgba(255,255,255,0.20);border-radius:50%;display:flex;align-items:center;justify-content:center;flex-shrink:0;border:2px solid rgba(255,255,255,0.3);}
.eq-sec-banner .eq-title-block h4{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.2rem;line-height:1.2;}
.eq-sec-banner .eq-title-block p{font-size:0.85rem;opacity:0.9;margin-top:2px;}

.eq-q-card{background:var(--card);border-radius:16px;margin-bottom:18px;overflow:hidden;box-shadow:var(--shadow);border:1px solid var(--border);transition:transform .25s,box-shadow .25s;}
.eq-q-card:hover{transform:translateY(-2px);box-shadow:0 10px 40px rgba(15,110,126,0.12);}
.eq-q-head{padding:13px 20px;color:#fff;display:flex;justify-content:space-between;align-items:center;gap:12px;}
.eq-q-card.eq-sec-a .eq-q-head{background:#0F6E7E;}
.eq-q-card.eq-sec-b .eq-q-head{background:#A8275D;}
.eq-q-card.eq-sec-c .eq-q-head{background:#6B3FA0;}
.eq-q-num{display:flex;align-items:baseline;gap:9px;}
.eq-q-num .eq-num{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.15rem;}
.eq-q-num .eq-topic{font-size:0.8rem;opacity:0.85;font-style:italic;}
.eq-q-marks{background:rgba(255,255,255,0.22);padding:4px 13px;border-radius:30px;font-weight:700;font-size:0.82rem;border:1px solid rgba(255,255,255,0.3);white-space:nowrap;}
.eq-q-body{padding:20px 24px;}
.eq-diagram-tag{display:inline-block;background:rgba(200,99,26,0.12);color:#C8631A;font-weight:800;font-size:0.7rem;letter-spacing:1px;padding:4px 10px;border-radius:6px;margin-bottom:12px;border:1px solid rgba(200,99,26,0.25);}
.eq-q-text{font-size:0.98rem;font-weight:700;color:var(--text);line-height:1.5;margin-bottom:14px;}
.eq-show-ans-btn{background:#1B7A4F;color:#fff;border:none;padding:9px 20px;border-radius:30px;font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.85rem;cursor:pointer;transition:all .25s;display:inline-flex;align-items:center;gap:7px;}
.eq-show-ans-btn:hover{background:#2E9D5F;transform:translateY(-2px);box-shadow:0 4px 14px rgba(27,122,79,0.3);}
.eq-show-ans-btn.eq-revealed{background:#6B7280;opacity:0.75;}
.eq-answer-block{display:none;background:rgba(74,155,122,0.07);border-left:5px solid #1B7A4F;border-radius:0 12px 12px 0;margin-top:16px;padding:16px 20px;animation:eqSlideDown .35s ease-out;}
.eq-answer-block.eq-show{display:block;}
@keyframes eqSlideDown{from{opacity:0;transform:translateY(-6px)}to{opacity:1;transform:translateY(0)}}
.eq-answer-label{font-family:'Baloo 2',sans-serif;font-weight:800;color:#1B7A4F;font-size:0.95rem;margin-bottom:9px;display:flex;align-items:center;gap:6px;}
.eq-answer-block p{margin-bottom:9px;color:var(--text);font-size:0.93rem;line-height:1.6;}
.eq-answer-block p:last-child{margin-bottom:0;}
.eq-ans-bold{font-weight:800;color:#1B7A4F;}
.eq-ans-note{font-style:italic;color:var(--text-muted);font-size:0.85rem;margin-top:8px;}
.eq-answer-block ul,.eq-answer-block ol{margin:7px 0 7px 4px;padding-left:20px;}
.eq-answer-block li{padding:4px 0;color:var(--text);font-size:0.93rem;line-height:1.5;}
.eq-answer-block li::marker{color:#1B7A4F;font-weight:800;}

.eq-summary-section{margin-top:40px;}
.eq-summary-banner{background:linear-gradient(135deg,#1B7A4F,#2E9D5F);color:#fff;border-radius:16px;padding:20px 24px;text-align:center;margin-bottom:20px;box-shadow:var(--shadow);}
.eq-summary-banner h4{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1.35rem;}
.eq-summary-table-wrap{background:var(--card);border-radius:16px;overflow:hidden;box-shadow:var(--shadow);border:1px solid var(--border);}
.eq-summary-table{width:100%;border-collapse:collapse;}
.eq-summary-table th{background:#1B7A4F;color:#fff;padding:12px 14px;text-align:left;font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.9rem;letter-spacing:0.5px;}
.eq-summary-table th:first-child,.eq-summary-table th:last-child{width:80px;text-align:center;}
.eq-summary-table td{padding:10px 14px;font-size:0.88rem;border-bottom:1px solid var(--border);color:var(--text);}
.eq-summary-table tr:nth-child(even) td{background:rgba(74,155,122,0.05);}
.eq-summary-table td:first-child{text-align:center;font-weight:800;color:#1B7A4F;font-family:'Baloo 2',sans-serif;}
.eq-summary-table td:last-child{text-align:center;font-weight:800;color:var(--text);font-family:'Baloo 2',sans-serif;}
.eq-diagram-row td{background:rgba(200,99,26,0.06)!important;font-weight:700;}
.eq-exam-tip{background:rgba(200,99,26,0.08);border-left:5px solid #C8631A;border-radius:0 12px 12px 0;padding:16px 20px;margin-top:24px;}
.eq-exam-tip strong{color:#C8631A;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem;display:inline-block;margin-right:5px;}
.eq-exam-tip p{color:var(--text);font-size:0.9rem;line-height:1.55;display:inline;}

@media(max-width:580px){
  .eq-marks-strip{grid-template-columns:repeat(2,1fr);}
  .eq-q-head{flex-direction:column;align-items:flex-start;gap:7px;}
  .eq-q-body{padding:16px 18px;}
}
</style>
</head>
<body>

<!-- ===== INTRO AUDIO OVERLAY ===== -->
<div id="introOverlay" style="
  position:fixed;inset:0;z-index:99999;
  background:linear-gradient(160deg,#0A2A1F 0%,#0D3D52 35%,#1A1240 65%,#3D0A25 100%);
  display:flex;flex-direction:column;align-items:center;justify-content:center;
  font-family:'Baloo 2',sans-serif;
  transition:opacity 0.8s ease, visibility 0.8s ease;
">
  <!-- Floating particles -->
  <canvas id="introCanvas" style="position:absolute;inset:0;width:100%;height:100%;pointer-events:none;"></canvas>

  <!-- Logo pill -->
  <div style="
    background:rgba(255,255,255,0.08);border:1.5px solid rgba(74,175,140,0.5);
    color:#7FFFD4;font-size:0.72rem;font-weight:800;letter-spacing:3px;
    text-transform:uppercase;padding:6px 22px;border-radius:30px;
    margin-bottom:20px;backdrop-filter:blur(12px);
    animation:introFadeUp 0.8s 0.1s both;
    position:relative;z-index:2;
  ">Curious Juniors · Class 7 Biology</div>

  <!-- Main mascot emoji -->
  <div id="introMascot" style="
    font-size:5rem;margin-bottom:16px;
    animation:introFadeUp 0.8s 0.2s both, mascotBob 2s 1s ease-in-out infinite;
    position:relative;z-index:2;
    filter:drop-shadow(0 0 30px rgba(127,255,212,0.4));
  ">🧬</div>

  <!-- Title -->
  <div style="
    font-size:clamp(1.6rem,5vw,2.8rem);font-weight:800;
    background:linear-gradient(135deg,#7FFFD4,#87CEEB,#DDA0DD);
    -webkit-background-clip:text;-webkit-text-fill-color:transparent;
    text-align:center;line-height:1.2;margin-bottom:8px;
    animation:introFadeUp 0.8s 0.3s both;
    position:relative;z-index:2;
    filter:drop-shadow(0 0 20px rgba(127,255,212,0.3));
  ">Hey Curious Juniors! 👋</div>

  <!-- Subtitle -->
  <div style="
    font-size:clamp(0.95rem,2.5vw,1.25rem);font-weight:600;
    color:rgba(255,255,255,0.85);text-align:center;
    max-width:520px;padding:0 24px;line-height:1.6;
    animation:introFadeUp 0.8s 0.5s both;
    position:relative;z-index:2;margin-bottom:8px;
  ">Welcome to your biology adventure on <span style="color:#7FFFD4;font-weight:800;">Adolescence</span></div>

  <!-- Speech bubble text -->
  <div id="introSpeechBubble" style="
    background:rgba(255,255,255,0.08);
    border:1px solid rgba(255,255,255,0.15);
    border-radius:20px;padding:16px 24px;
    max-width:480px;margin:14px 24px;
    color:rgba(255,255,255,0.9);font-size:0.92rem;
    line-height:1.7;text-align:center;
    backdrop-filter:blur(10px);
    animation:introFadeUp 0.8s 0.7s both;
    position:relative;z-index:2;
    font-family:'Nunito',sans-serif;
  ">
    <span id="introTypedText"></span><span id="introCursor" style="color:#7FFFD4;animation:blink 0.7s infinite;">|</span>
  </div>

  <!-- Progress bar -->
  <div style="
    width:260px;height:6px;
    background:rgba(255,255,255,0.12);
    border-radius:10px;margin-top:10px;overflow:hidden;
    animation:introFadeUp 0.8s 0.9s both;
    position:relative;z-index:2;
  ">
    <div id="introProgress" style="
      height:100%;width:0%;border-radius:10px;
      background:linear-gradient(90deg,#4ABFA0,#7B52B8,#C25B7A);
      transition:width 0.5s linear;
    "></div>
  </div>

  <!-- Timer label -->
  <div id="introTimerLabel" style="
    color:rgba(255,255,255,0.45);font-size:0.75rem;
    margin-top:8px;font-family:'Nunito',sans-serif;
    animation:introFadeUp 0.8s 1s both;
    position:relative;z-index:2;
  ">Starting in <span id="introCountdown">20</span>s</div>

  <!-- Skip button -->
  <button onclick="closeIntro()" style="
    margin-top:20px;padding:10px 32px;
    background:rgba(255,255,255,0.1);
    border:1.5px solid rgba(255,255,255,0.25);
    border-radius:30px;color:#fff;
    font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.88rem;
    cursor:pointer;letter-spacing:0.5px;
    transition:all 0.2s;
    animation:introFadeUp 0.8s 1.1s both;
    position:relative;z-index:2;
    backdrop-filter:blur(10px);
  " onmouseover="this.style.background='rgba(127,255,212,0.15)';this.style.borderColor='rgba(127,255,212,0.5)'"
     onmouseout="this.style.background='rgba(255,255,255,0.1)';this.style.borderColor='rgba(255,255,255,0.25)'">
    ▶ Let's Go! Skip Intro
  </button>

  <!-- Emoji floaters -->
  <div id="introEmojis" style="position:absolute;inset:0;pointer-events:none;z-index:1;overflow:hidden;"></div>
</div>

<style>
@keyframes introFadeUp{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
@keyframes mascotBob{0%,100%{transform:translateY(0) rotate(-3deg)}50%{transform:translateY(-12px) rotate(3deg)}}
@keyframes blink{0%,100%{opacity:1}50%{opacity:0}}
@keyframes emojiFloat{
  0%{opacity:0;transform:translateY(0) scale(0.5) rotate(0deg)}
  10%{opacity:0.7}
  90%{opacity:0.4}
  100%{opacity:0;transform:translateY(-120vh) scale(1) rotate(360deg)}
}
</style>

<script>
(function(){
  // ── Typed text for speech bubble ──
  const fullText = 'Tap, explore, play quizzes, and unlock mind maps! Let\'s discover how our body, emotions, and friendships change as we grow. Ready? Your journey from childhood to adulthood starts now! 🚀';
  let charIdx = 0;
  const typedEl = document.getElementById('introTypedText');
  const cursor = document.getElementById('introCursor');

  function typeNext(){
    if(charIdx < fullText.length){
      typedEl.textContent += fullText[charIdx];
      charIdx++;
      setTimeout(typeNext, charIdx < 60 ? 35 : 28);
    } else {
      cursor.style.display = 'none';
    }
  }
  setTimeout(typeNext, 1400);

  // ── Progress bar + countdown ──
  const DURATION = 20000; // 20 seconds
  const progressBar = document.getElementById('introProgress');
  const countdownEl = document.getElementById('introCountdown');
  const startTime = Date.now();

  function updateProgress(){
    const elapsed = Date.now() - startTime;
    const pct = Math.min((elapsed / DURATION) * 100, 100);
    progressBar.style.width = pct + '%';
    const remaining = Math.max(0, Math.ceil((DURATION - elapsed) / 1000));
    if(countdownEl) countdownEl.textContent = remaining;
    if(elapsed < DURATION){
      requestAnimationFrame(updateProgress);
    }
  }
  updateProgress();

  // ── Auto close after 20 seconds ──
  setTimeout(closeIntro, DURATION);

  // ── Floating emoji particles ──
  const emojis = ['🧬','🫀','🧠','🔬','💊','🌿','⚗️','🦠','🔭','💡','🧪','🌱','⚡','🫁','🩺','🎯','✨','🌟'];
  const container = document.getElementById('introEmojis');
  function spawnEmoji(){
    if(!document.getElementById('introOverlay')) return;
    const e = document.createElement('span');
    const em = emojis[Math.floor(Math.random()*emojis.length)];
    const x = Math.random()*100;
    const size = 1.2 + Math.random()*2;
    const dur = 4 + Math.random()*6;
    e.textContent = em;
    e.style.cssText = `
      position:absolute;left:${x}%;bottom:-60px;
      font-size:${size}rem;opacity:0;
      animation:emojiFloat ${dur}s ease-out forwards;
      pointer-events:none;
    `;
    container.appendChild(e);
    setTimeout(()=>e.remove(), dur*1000+200);
  }
  const emojiInterval = setInterval(spawnEmoji, 500);
  spawnEmoji();spawnEmoji();spawnEmoji();

  // ── TTS narration ──
  function speakIntro(){
    if(!('speechSynthesis' in window)) return;
    const text = "Hey Curious Juniors! Welcome to your biology adventure on Adolescence. Tap, explore, play quizzes, and unlock mind maps! Let's discover how our body, emotions, and friendships change as we grow. Ready? Your journey from childhood to adulthood starts now!";
    const utter = new SpeechSynthesisUtterance(text);
    utter.rate = 0.95;
    utter.pitch = 1.1;
    utter.volume = 1;
    // Prefer a friendly voice if available
    const voices = speechSynthesis.getVoices();
    const preferred = voices.find(v => v.name.includes('Google') && v.lang.startsWith('en')) ||
                      voices.find(v => v.lang.startsWith('en'));
    if(preferred) utter.voice = preferred;
    speechSynthesis.speak(utter);
  }

  // Speak after a short delay (voices may need loading)
  if(speechSynthesis.getVoices().length > 0){
    setTimeout(speakIntro, 600);
  } else {
    speechSynthesis.addEventListener('voiceschanged', ()=>setTimeout(speakIntro, 600), {once:true});
  }

  // ── Mascot cycling ──
  const mascots = ['🧬','🫀','🧠','🔬','🌿','⚡','🦠','🌟'];
  let mIdx = 0;
  const mascotEl = document.getElementById('introMascot');
  const mascotInterval = setInterval(()=>{
    mIdx = (mIdx+1) % mascots.length;
    mascotEl.style.transform = 'scale(1.3)';
    mascotEl.textContent = mascots[mIdx];
    setTimeout(()=>{ mascotEl.style.transform=''; }, 200);
  }, 2500);

  // Store intervals for cleanup
  window._introIntervals = [emojiInterval, mascotInterval];
})();

function closeIntro(){
  if(window._introIntervals) window._introIntervals.forEach(clearInterval);
  if(window.speechSynthesis) window.speechSynthesis.cancel();
  const overlay = document.getElementById('introOverlay');
  if(!overlay) return;
  overlay.style.opacity = '0';
  overlay.style.visibility = 'hidden';
  setTimeout(()=>overlay.remove(), 900);
}
</script>
<!-- ===== END INTRO AUDIO OVERLAY ===== -->

<!-- GLOBAL AMBIENT CANVAS — whole-page floating biology particles -->
<canvas id="globalCanvas" style="position:fixed;inset:0;width:100%;height:100%;pointer-events:none;z-index:0;"></canvas>

<!-- HEADER -->
<header class="header">
  <div class="logo">OMNIGRID</div>
  <div class="header-mid">Class 7 · Biology | Chapter 6: Adolescence</div>
  <div class="header-right">
    <div class="ch-badge">BIO</div>
    <button class="header-lang-badge" onclick="toggleGlobalLang()" id="header-lang-badge" title="Switch Language">🇬🇧 EN</button>
  </div>
</header>

<!-- HERO -->
<section class="hero">
  <canvas id="heroCanvas"></canvas>
  <div class="hero-content">
    <div class="chapter-pill"><span class="g-en">🌱 Class 7 · Biology · Curious Junior</span><span class="g-hi">🌱 कक्षा 7 · जीव विज्ञान · क्यूरियस जूनियर</span></div>
    <div class="chapter-label-top">Adolescence</div>
    <h1 class="hero-title"><span class="hero-colon">:</span> <span class="g-en">A Stage of<br>Growth and Change</span><span class="g-hi">विकास और<br>परिवर्तन का एक चरण</span></h1>
    <div class="hero-title-line"></div>
    <p class="hero-sub"><span class="g-en">Explore the journey from childhood to adulthood — physically, emotionally &amp; socially.</span><span class="g-hi">बचपन से वयस्कता तक की यात्रा को जानें — शारीरिक, भावनात्मक और सामाजिक रूप से।</span></p>

    <canvas id="showcaseCanvas" width="560" height="110"></canvas>
  </div>
</section>

<!-- MENU CARDS -->
<section class="menu-section">
  <div class="menu-grid">
    <button class="menu-card mc1" onclick="openPanel('p1',this)"><span class="card-icon">📖</span><span class="g-en">Read Chapter</span><span class="g-hi">अध्याय पढ़ें</span></button>
    <button class="menu-card mc2" onclick="openPanel('p2',this)"><span class="card-icon">🃏</span><span class="g-en">Chapter Summary</span><span class="g-hi">अध्याय सारांश</span></button>
    <button class="menu-card mc3" onclick="openPanel('p3',this)"><span class="card-icon">🎯</span><span class="g-en">Masterclass Quiz</span><span class="g-hi">मास्टरक्लास प्रश्नोत्तरी</span></button>
    <button class="menu-card mc4" onclick="openPanel('p4',this)"><span class="card-icon">🏆</span><span class="g-en">Olympiad Express</span><span class="g-hi">ओलंपियाड एक्सप्रेस</span></button>
    <button class="menu-card mc9" onclick="openPanel('p9',this)"><span class="card-icon">📝</span><span class="g-en">Exam Questions</span><span class="g-hi">परीक्षा प्रश्न</span></button>
    <button class="menu-card mc5" onclick="openPanel('p5',this)"><span class="card-icon">🧠</span><span class="g-en">Mind Map</span><span class="g-hi">माइंड मैप</span></button>
    <button class="menu-card mc10" onclick="openPanel('p10',this)"><span class="card-icon">🕹️</span><span class="g-en">Games</span><span class="g-hi">खेल</span></button>
    <button class="menu-card mc6" onclick="openPanel('p6',this)"><span class="card-icon">🎮</span><span class="g-en">Learn &amp; Fun</span><span class="g-hi">सीखें और खेलें</span></button>
    <button class="menu-card mc7" onclick="openPanel('p7',this)"><span class="card-icon">📊</span><span class="g-en">My Report Card</span><span class="g-hi">मेरा रिपोर्ट कार्ड</span></button>
    <button class="menu-card mc8" onclick="openPanel('p8',this)"><span class="card-icon">👨‍🏫</span><span class="g-en">Ask Your Doubt</span><span class="g-hi">संदेह पूछें</span></button>
  </div>
</section>

<!-- PANELS -->
<div class="panel-container">

<div id="p1" class="panel">
  <h2 class="panel-title" style="padding-top:20px;color:var(--text)">
    <span class="g-en">📖 Read Chapter</span>
    <span class="g-hi">📖 अध्याय पढ़ें</span>
  </h2>

  <div class="g-en" id="chapter-lang-en">
  <div class="chapter-read-wrapper">
    <!-- Section Nav — styled as topic pills -->
    <div class="sec-nav-enhanced" id="ch-sec-nav">
      <button class="sec-btn-enhanced sec-btn-e1 active" onclick="showSecEnhanced('s1',this,0)">🌱 Topic 1: Adolescence &amp; Puberty</button>
      <button class="sec-btn-enhanced sec-btn-e2" onclick="showSecEnhanced('s2',this,1)">🩸 Topic 2: Female Repro. System</button>
      <button class="sec-btn-enhanced sec-btn-e3" onclick="showSecEnhanced('s3',this,2)">❤️ Topic 3: Emotional &amp; Behavioural</button>
      <button class="sec-btn-enhanced sec-btn-e4" onclick="showSecEnhanced('s4',this,3)">🥗 Topic 4: Nutrition &amp; Hygiene</button>
      <button class="sec-btn-enhanced sec-btn-e5" onclick="showSecEnhanced('s5',this,4)">🌐 Topic 5: Social Life &amp; Safety</button>
    </div>
    <!-- Spotlight colour bar -->
    <div class="sec-spotlight" id="sec-spotlight" style="background:var(--t1)"></div>

    <!-- S1: Introduction -->
    <div id="s1" class="section-content-enhanced active topic-backdrop t1-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t1)">1</div>
        <h3 class="sec-title-enhanced">Adolescence and Puberty</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.1 What is Adolescence?</h4>
      <p class="prose"><span class="kw" data-word="Adolescence" data-def="The period of human development between the ages of 10 and 19, during which a child transitions into an adult through physical, emotional, and behavioural changes." data-ex="A 13-year-old experiencing physical and emotional changes is in adolescence.">Adolescence</span> is the transformative stage of human development that bridges <strong>childhood and adulthood</strong>. It typically spans from <strong>age 10 to 19</strong> and involves physical, emotional, and behavioural changes. The word comes from Latin <em>'adolescere'</em> — <strong>'to grow up'</strong>.</p>
      <div class="wc-callout wc-callout-mint"><strong>🔑 Key Definition:</strong> Adolescence is the period of human development between the ages of <strong>10 and 19</strong>, during which a child transitions into an adult. Growth during this stage is <em>individual</em> — changes do not happen at the same time for everyone.</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.2 Stages of Human Development</h4>
      <p class="prose">Human life progresses through defined stages — infancy, childhood, adolescence, adulthood. Every individual moves through each stage at their own pace.</p>
      <table class="wc-table">
        <thead style="background:var(--t1)"><tr><th>Stage</th><th>Age Range</th><th>Key Features</th></tr></thead>
        <tbody>
          <tr><td>🍼 Infancy</td><td>0–2 yrs</td><td>Rapid physical growth, learning to walk/talk</td></tr>
          <tr><td>🧒 Childhood</td><td>3–9 yrs</td><td>Learning, play, gradual development</td></tr>
          <tr><td>🧑 <strong>Adolescence ← Our Focus</strong></td><td>10–19 yrs</td><td>Height spurt, hormones active, mood changes, voice change, body hair</td></tr>
          <tr><td>👨 Adulthood</td><td>20+ yrs</td><td>Physical maturity, stabilisation, adult responsibilities</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.3 What is Puberty?</h4>
      <p class="prose"><span class="kw" data-word="Puberty" data-def="The biological phase within adolescence when the body begins to develop and prepare for adulthood. Controlled by hormones produced by the endocrine system." data-ex="At puberty, the body starts producing sex hormones that cause visible physical changes.">Puberty</span> is the biological phase within adolescence when the body begins to develop and prepare for adulthood. It is controlled by <span class="kw" data-word="Hormones" data-def="Chemical messengers secreted by the endocrine glands. They regulate growth, development, reproduction, mood, and behaviour." data-ex="Testosterone is a hormone that triggers changes in boys during adolescence.">hormones</span> produced by the endocrine system. Key hormones include:</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-sky"><h5>🔵 Testosterone</h5>Primary male sex hormone. Triggers voice change, facial hair, muscle growth and other changes in boys during puberty.</div>
        <div class="wc-info-card wc-card-coral"><h5>🩷 Oestrogen &amp; Progesterone</h5>Primary female sex hormones. Control breast development, menstrual cycle, and other puberty changes in girls.</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.4 Structural Changes During Puberty</h4>
      <p class="prose">The body undergoes visible changes called <strong>Secondary Sexual Characteristics</strong> — features that distinguish males and females but are <em>NOT directly related to reproduction</em>.</p>
      <table class="wc-table">
        <thead style="background:var(--t1)"><tr><th>Change</th><th>Boys</th><th>Girls</th><th>Both</th></tr></thead>
        <tbody>
          <tr><td>Increase in height &amp; weight</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>Breast development</td><td>—</td><td>✔</td><td>—</td></tr>
          <tr><td>Deepening of voice</td><td>✔ (marked)</td><td>✔ (slight)</td><td>—</td></tr>
          <tr><td>Widening of hips</td><td>—</td><td>✔</td><td>—</td></tr>
          <tr><td>Facial and chest hair</td><td>✔</td><td>—</td><td>—</td></tr>
          <tr><td>Body hair (underarms, pubic)</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>Acne and oily skin</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>Muscle mass increase</td><td>✔ (pronounced)</td><td>✔</td><td>✔</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-sky"><strong>📌 Primary vs Secondary Sexual Characteristics:</strong><br>
      <strong>Primary:</strong> Directly involved in reproduction (e.g., testes → sperm, ovaries → eggs, onset of menstruation).<br>
      <strong>Secondary:</strong> External signs of maturity NOT directly involved in reproduction (e.g., breast development, voice change, facial hair).</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.5 Voice Change and the Adam's Apple</h4>
      <p class="prose">The <span class="kw" data-word="Larynx (Voice Box)" data-def="A structure in the throat that helps produce sound. It grows significantly during adolescence, especially in boys, causing the voice to deepen." data-ex="The Adam's Apple — the bump on a teenage boy's throat — is the growing larynx.">larynx (voice box)</span> grows during puberty, especially in boys, causing the voice to deepen. In boys the growing larynx creates a visible bulge called the <strong>Adam's Apple</strong>. Voice cracks and squeaky sounds during this period are completely normal. Girls also experience voice changes, but theirs are subtle due to slower larynx growth.</p>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.6 Acne and Skin Changes</h4>
      <p class="prose">About <strong>85% of teenagers</strong> experience acne. Hormones activate the <span class="kw" data-word="Sebaceous Glands" data-def="Oil-producing glands in the skin whose activity increases during puberty due to hormonal stimulation, leading to oily skin and pimples." data-ex="Increased sebaceous gland activity during puberty is why teens often get pimples.">sebaceous (oil) glands</span>, producing excess oil (sebum) that clogs pores, causing pimples. Good habits like washing the face twice daily, staying hydrated, and eating fruits help reduce acne. Remember: it is temporary and natural.</p>
      <div class="wc-callout wc-callout-amber"><strong>⭐ Fun Fact:</strong> Adolescents can gain up to <strong>50% of their adult body weight</strong> during this single stage of life!</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">1.7 Myths vs Facts</h4>
      <div class="wc-myth-grid">
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Only boys go through puberty.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Both boys and girls go through puberty; the changes differ.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Pimples are caused by dirt.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Pimples result from hormonal changes increasing oil production.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Everyone develops at the same time.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Puberty timing varies — earlier or later is equally normal.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Mood swings mean something is wrong.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Mood swings are a common, normal effect of hormonal fluctuations.</div>
        </div>
      </div>

      <div class="wc-mcq-block">
        <h4 style="color:var(--t1)">📝 MCQs — Topic 1: Adolescence and Puberty</h4>
        <div id="mcq-s1"></div>
      </div>
    </div>

    <!-- S2: Female Reproductive System & Menstrual Cycle -->
    <div id="s2" class="section-content-enhanced topic-backdrop t2-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t2)">2</div>
        <h3 class="sec-title-enhanced">Female Reproductive System &amp; Menstrual Cycle</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">2.1 The Female Reproductive System</h4>
      <p class="prose">The <span class="kw" data-word="Female Reproductive System" data-def="A group of internal organs in the female body that work together to enable reproduction. Becomes fully functional during puberty." data-ex="The ovaries, fallopian tubes, uterus, and vagina together form the female reproductive system.">female reproductive system</span> is a group of internal organs that work together to enable reproduction. These organs become fully active during puberty.</p>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>Organ</th><th>Function</th></tr></thead>
        <tbody>
          <tr><td>🥚 Ovaries (2)</td><td>Store and release eggs (ova); produce estrogen and progesterone.</td></tr>
          <tr><td>🔀 Fallopian Tubes (2)</td><td>Carry the egg from the ovary to the uterus. Fertilisation occurs here.</td></tr>
          <tr><td>🏠 Uterus</td><td>Muscular organ where a fertilised egg implants and a baby develops.</td></tr>
          <tr><td>🔗 Vagina</td><td>Birth canal; pathway for menstrual flow out of the body.</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>⭐ Fun Fact:</strong> Girls are born with all the eggs they will ever have — about <strong>1 to 2 million</strong>! By puberty, around <strong>3–4 lakh</strong> remain.</div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">2.2 The Menstrual Cycle</h4>
      <p class="prose">The <span class="kw" data-word="Menstrual Cycle" data-def="A natural, recurring monthly process (28–30 days) regulated by hormones that prepares the female body for the possibility of pregnancy." data-ex="The menstrual cycle begins at menarche (first period) and ends at menopause.">menstrual cycle</span> is a natural, recurring monthly process regulated by hormones (estrogen and progesterone). It prepares the female body for the possibility of pregnancy. It lasts approximately <strong>28–30 days</strong>, though this varies.</p>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>Phase</th><th>Days</th><th>What Happens</th></tr></thead>
        <tbody>
          <tr><td>🌱 Follicular Phase</td><td>Day 1–13</td><td>Egg matures in ovary; uterine lining begins thickening.</td></tr>
          <tr><td>🥚 Ovulation</td><td>Day 14</td><td>Mature egg released from ovary — peak fertility phase.</td></tr>
          <tr><td>🏠 Luteal Phase</td><td>Day 15–28</td><td>Lining continues to thicken; body prepares for possible pregnancy.</td></tr>
          <tr><td>🩸 Menstruation</td><td>Day 1–5 (if no fertilisation)</td><td>Uterine lining sheds and flows out through the vagina.</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t2)">2.3 What is Menstruation?</h4>
      <p class="prose"><span class="kw" data-word="Menstruation" data-def="The monthly shedding of the uterine lining through the vagina when pregnancy has not occurred. Lasts 3–7 days. Normal, healthy, and natural." data-ex="A girl's first menstruation (menarche) usually occurs between ages 10–14.">Menstruation</span> is the monthly shedding of the uterine lining through the vagina when pregnancy has not occurred. It is normal, healthy, and natural.</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-coral"><h5>⏱ Duration</h5>3–7 days per cycle.</div>
        <div class="wc-info-card wc-card-sky"><h5>🗓 Frequency</h5>Approximately every 28 days (varies individually).</div>
        <div class="wc-info-card wc-card-mint"><h5>💆 Common Experiences</h5>Mild cramps, mood changes, tiredness, or food cravings — all normal.</div>
        <div class="wc-info-card wc-card-lavender"><h5>📌 Key Terms</h5><strong>Menarche</strong> — first period. <strong>Menopause</strong> — permanent cessation, around age 45–50.</div>
      </div>
      <div class="wc-callout wc-callout-coral"><strong>🌸 Remember:</strong> Menstruation is <em>NOT a disease</em>, NOT impure, NOT something to be ashamed of. It is a healthy biological process.</div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">2.4 Menstrual Hygiene</h4>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>Practice</th><th>Why It Matters</th></tr></thead>
        <tbody>
          <tr><td>Change pads every <strong>4–6 hours</strong></td><td>Prevents bacterial growth, odour, rashes, and infections</td></tr>
          <tr><td>Wrap &amp; dispose pads properly</td><td>Protects sanitation — never flush pads</td></tr>
          <tr><td>Wash hands before &amp; after</td><td>Prevents infection spread</td></tr>
          <tr><td>Bathing during periods</td><td>SAFE and important for hygiene and comfort</td></tr>
          <tr><td>Sun-dry cloth pads</td><td>Kills bacteria before reuse</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-mint"><strong>🌍 Eco Fact:</strong> Biodegradable pads decompose in <strong>6 months</strong>, while regular plastic-backed pads take <strong>500–800 years!</strong></div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">2.5 Busting Menstrual Myths</h4>
      <div class="wc-myth-grid">
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Girls cannot go to temple/kitchen during periods.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Menstruation is a natural process; girls can continue all normal activities.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Menstrual blood is dirty or impure.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Menstrual blood is the normal shedding of the uterine lining — not toxic.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Bathing during periods is harmful.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Bathing is safe and important for hygiene and comfort during periods.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ Myth</strong>Only girls need to learn about menstruation.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Everyone should understand it to build empathy and respect.</div>
        </div>
      </div>

      <!-- Menopause — inserted here per content flow -->
      <div class="wc-callout wc-callout-coral" style="margin-top:16px">
        <strong>🛑 Menopause</strong> — Permanent stoppage of menstruation, around ages <strong>45–50</strong>. This marks the end of a woman's reproductive years.<br><br>
        💡 <strong>Did You Know?</strong> An average girl menstruates about <strong>450 times</strong> in her lifetime — from menarche (first period, ~age 10–14) to menopause (~age 45–50).
      </div>

      <div class="wc-mcq-block">
        <h4 style="color:var(--t2)">📝 MCQs — Topic 2: Female Reproductive System &amp; Menstrual Cycle</h4>
        <div id="mcq-s2"></div>
      </div>
    </div>
    <div id="s3" class="section-content-enhanced topic-backdrop t3-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t3)">3</div>
        <h3 class="sec-title-enhanced">Emotional and Behavioural Changes</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.1 Why Do Emotional Changes Happen?</h4>
      <p class="prose">During adolescence, hormones affect the brain's emotional centres. The emotional part of the brain (<strong>amygdala</strong>) develops <strong>faster</strong> than the logical part (<strong>prefrontal cortex</strong>). This is why teens may react more emotionally and less logically — it's completely natural!</p>
      <div class="wc-callout wc-callout-lavender"><strong>🧠 Fun Fact:</strong> Emotional intensity can be up to <strong>20% higher</strong> in adolescents than adults. Teen brains are literally wired to feel things more strongly!</div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.2 Common Emotional Changes</h4>
      <table class="wc-table">
        <thead style="background:var(--t3)"><tr><th>Emotion</th><th>Example Situation</th></tr></thead>
        <tbody>
          <tr><td>Mood swings</td><td>Feeling happy one moment and upset the next without a clear reason</td></tr>
          <tr><td>Irritation</td><td>A friend doesn't reply to a message quickly enough</td></tr>
          <tr><td>Anxiety</td><td>Nervousness before speaking in front of the class</td></tr>
          <tr><td>Excitement</td><td>Sudden unexplained good mood</td></tr>
          <tr><td>Sadness</td><td>Feeling left out from a group</td></tr>
          <tr><td>Self-doubt</td><td>Wondering if you're good enough</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>❤️ Remember:</strong> These emotional changes are <em>normal and natural</em>. Every emotion is valid — what matters is <strong>how we respond</strong> to them.</div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.3 Emotional → Behavioural Changes</h4>
      <p class="prose">Emotions directly influence behaviour. The pattern is: <strong>Emotion → Decision → Behaviour</strong>.</p>
      <div class="wc-callout wc-callout-mint"><strong>✅ Healthy response:</strong> Feeling Angry → Take a deep breath → Talk calmly<br><br>
      <strong>⚠️ Impulsive response:</strong> Feeling Angry → React immediately → Argument</div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.4 Common Behavioural Changes</h4>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-lavender"><h5>🔍 Seeking Independence</h5>Wanting to make own choices and decisions.</div>
        <div class="wc-info-card wc-card-sky"><h5>⚡ Risk-Taking</h5>Trying new or challenging things — sometimes without thinking.</div>
        <div class="wc-info-card wc-card-coral"><h5>💬 Increased Sensitivity</h5>Caring more about others' opinions; feeling understood or misunderstood.</div>
        <div class="wc-info-card wc-card-mint"><h5>🤝 Empathy</h5>Deeper emotional connections and desire to help friends.</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.5 Healthy Ways to Manage Emotions</h4>
      <table class="wc-table">
        <thead style="background:var(--t3)"><tr><th>Coping Strategy</th><th>Why It Helps</th></tr></thead>
        <tbody>
          <tr><td>🎨 Art / Music / Dance</td><td>Releases emotions safely through creative expression</td></tr>
          <tr><td>⚽ Sports / Exercise</td><td>Releases endorphins — natural "happy hormones"</td></tr>
          <tr><td>📓 Journaling</td><td>Increases self-awareness and emotional understanding</td></tr>
          <tr><td>💬 Talking to someone</td><td>Helps process feelings; trusted adults provide guidance</td></tr>
          <tr><td>🧘 Deep breathing / Yoga</td><td>Calms the nervous system and reduces anxiety</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t3)">3.6 Myths &amp; Facts</h4>
      <div class="wc-myth-grid">
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>🚫 Myth</strong>Mood swings mean something is wrong with me.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Mood swings are a normal part of adolescence due to hormonal changes.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>🚫 Myth</strong>Boys don't experience emotional changes like girls.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>All adolescents experience emotional changes, regardless of gender.</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>🚫 Myth</strong>Being emotional makes you weak.</div>
          <div class="wc-myth-box fact"><strong>✅ Fact</strong>Understanding and managing emotions is a sign of strength and maturity.</div>
        </div>
      </div>

      <div class="wc-mcq-block">
        <h4 style="color:var(--t3)">📝 MCQs — Topic 3: Emotional and Behavioural Changes</h4>
        <div id="mcq-s3"></div>
      </div>
    </div>

    <!-- S4: Nutrition, Hygiene and Physical Activity -->
    <div id="s4" class="section-content-enhanced topic-backdrop t4-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t4)">4</div>
        <h3 class="sec-title-enhanced">Nutrition, Hygiene and Physical Activity</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">4.1 Why Adolescents Need More Nutrition</h4>
      <p class="prose">Adolescence is the <strong>second-fastest growth phase</strong> in life. Bones lengthen, muscles develop, the brain grows, and organs mature. This demands significantly more energy and specific nutrients than childhood.</p>
      <div class="wc-callout wc-callout-amber"><strong>🥗 What Is a Balanced Diet?</strong><br>A balanced diet contains all six nutrient groups in right proportions: <strong>Carbohydrates</strong> (energy) • <strong>Proteins</strong> (growth) • <strong>Fats</strong> (stored energy) • <strong>Vitamins &amp; Minerals</strong> (immunity, bones, blood) • <strong>Water</strong> (digestion &amp; hydration)</div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">4.2 Key Nutrients for Adolescent Growth</h4>
      <table class="wc-table">
        <thead style="background:var(--t4)"><tr><th>Nutrient</th><th>Function</th><th>Food Sources</th></tr></thead>
        <tbody>
          <tr><td>🥛 Proteins</td><td>Build muscles, repair tissues</td><td>Milk, dal, eggs, paneer, pulses</td></tr>
          <tr><td>🦴 Calcium</td><td>Strengthen bones and teeth</td><td>Milk, curd, ragi, cheese</td></tr>
          <tr><td>🥬 Iron</td><td>Produce haemoglobin; prevent anaemia</td><td>Spinach, jaggery, dates, lentils</td></tr>
          <tr><td>🥕 Vitamin A</td><td>Eyes, skin, immunity</td><td>Carrots, papaya, mango</td></tr>
          <tr><td>☀️ Vitamin D &amp; C</td><td>Bones (D); immunity &amp; healing (C)</td><td>Sunlight (D); lemon, amla (C)</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-amber"><strong>⭐ Fun Fact:</strong> Adolescents experience the second-fastest growth phase — only infancy is faster! Iron is especially important for girls to compensate for blood loss during menstruation.</div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">4.3 Personal Hygiene</h4>
      <p class="prose">Sweat and oil glands become more active during adolescence. Regular hygiene prevents infections, body odour, and skin problems — and builds self-confidence.</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-amber"><h5>🛁 Bathe Daily</h5>Removes sweat, bacteria, and dead skin cells. Especially after exercise.</div>
        <div class="wc-info-card wc-card-sky"><h5>🪥 Brush Twice Daily</h5>Prevents cavities, bad breath, and gum disease.</div>
        <div class="wc-info-card wc-card-coral"><h5>🧼 Wash Face Regularly</h5>Clears excess oil and reduces acne from sebaceous glands.</div>
        <div class="wc-info-card wc-card-mint"><h5>🙌 Wash Hands</h5>Before meals and after toilet. Stops spread of bacteria and viruses.</div>
        <div class="wc-info-card wc-card-lavender"><h5>👗 Clean Clothes</h5>Prevents fungal infections. Wear breathable fabrics.</div>
        <div class="wc-info-card wc-card-amber"><h5>💅 Trim Nails</h5>Prevents dirt accumulation and infection buildup under nails.</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">4.4 Physical Activity</h4>
      <p class="prose">Exercise releases <span class="kw" data-word="Endorphins" data-def="Natural chemicals released by the brain during physical activity, often called 'happy hormones' as they improve mood and reduce stress." data-ex="After a 30-minute run, you feel better because your brain releases endorphins.">endorphins</span> — the body's natural mood-boosting chemicals. Regular physical activity strengthens bones and muscles, improves sleep, sharpens concentration, and reduces stress.</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-mint"><h5>⚽ Sports &amp; Dance</h5>Dancing, skipping, football, cycling — all boost endorphins.</div>
        <div class="wc-info-card wc-card-sky"><h5>🧘 Yoga</h5>Calms the nervous system; great for stress management.</div>
        <div class="wc-info-card wc-card-amber"><h5>🚶 Daily Walk</h5>Even 30 minutes daily improves brain function and academic focus.</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">4.5 Say NO to Harmful Substances</h4>
      <p class="prose">Gutka, tobacco, alcohol, and drugs severely damage the developing adolescent body. The still-developing brain makes even one attempt potentially addictive.</p>
      <table class="wc-table">
        <thead style="background:var(--t4)"><tr><th>Substance</th><th>Harmful Effects</th></tr></thead>
        <tbody>
          <tr><td>🟤 Gutka / Tobacco (chewing)</td><td>Mouth cancer, tooth loss, bleeding gums, addiction</td></tr>
          <tr><td>🚬 Cigarettes / Beedis</td><td>Lung damage, chronic cough, heart disease, lung cancer</td></tr>
          <tr><td>🍺 Alcohol</td><td>Liver damage, memory loss, impaired judgment, addiction</td></tr>
          <tr><td>💊 Illegal drugs</td><td>Brain &amp; organ damage, rapid and severe addiction</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>💡 Saying NO is a sign of STRENGTH, not weakness!</strong> The <strong>Nasha Mukt Bharat Abhiyaan</strong> is a national campaign preventing substance abuse. National De-addiction Helpline: <strong>14446</strong></div>

      <div class="wc-mcq-block">
        <h4 style="color:var(--t4)">📝 MCQs — Topic 4: Nutrition, Hygiene and Physical Activity</h4>
        <div id="mcq-s4"></div>
      </div>
    </div>

    <!-- S5: Social Life, Online Safety & Healthy Choices -->
    <div id="s5" class="section-content-enhanced topic-backdrop t5-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t5)">5</div>
        <h3 class="sec-title-enhanced">Social Life, Online Safety &amp; Healthy Choices</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t5)">5.1 Building a Balanced Social Life</h4>
      <p class="prose">Adolescence brings growing social awareness. A balanced social life means being kind, respectful, and responsible in person and online. Building trust, showing empathy, and celebrating differences are hallmarks of healthy relationships.</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-sky"><h5>🤝 Empathy &amp; Respect</h5>Treat everyone with empathy — every interaction matters. Support peers who are struggling emotionally.</div>
        <div class="wc-info-card wc-card-mint"><h5>🌱 Accept Differences</h5>Avoid comparing yourself to others — everyone grows at their own pace.</div>
        <div class="wc-info-card wc-card-lavender"><h5>💬 Build Trust</h5>Trust is built through honesty, kindness, and consistency in relationships.</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t5)">5.2 Responsible Social Media Use</h4>
      <p class="prose">Social media connects and creates, but carries risks if used carelessly. The same respect required in face-to-face interactions applies online.</p>
      <table class="wc-table">
        <thead style="background:var(--t5)"><tr><th>✅ DO</th><th>❌ DON'T</th></tr></thead>
        <tbody>
          <tr><td>Ask before tagging someone's photo</td><td>Share others' photos without asking</td></tr>
          <tr><td>Keep passwords private &amp; secure</td><td>Accept or use someone else's password</td></tr>
          <tr><td>Report bullying or harmful content</td><td>Forward fake news or hurtful jokes</td></tr>
          <tr><td>Use kind, respectful language</td><td>Troll, tease or exclude others online</td></tr>
          <tr><td>Think before you post or share</td><td>Overshare private info or location</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t5)">5.3 Cyberbullying: Spot It, Stop It</h4>
      <p class="prose"><span class="kw" data-word="Cyberbullying" data-def="The use of digital technology to hurt, tease, threaten, or humiliate a person. Just as harmful as physical bullying." data-ex="Sending repeated mean messages online, spreading rumours, or sharing photos without permission are forms of cyberbullying.">Cyberbullying</span> uses digital technology to hurt, tease, threaten, or humiliate a person. It includes mean messages, spreading rumours, sharing photos without permission, and deliberate online exclusion. It is just as harmful as physical bullying.</p>
      <div class="wc-callout wc-callout-sky"><strong>🛑 What To Do:</strong><br>
      1. Do NOT retaliate — take a <strong>screenshot</strong> as evidence.<br>
      2. <strong>Block</strong> the person causing harm.<br>
      3. Tell a <strong>trusted adult</strong> — parent, teacher, or school counsellor.<br>
      4. Remember: It is <strong>NOT your fault</strong>. You are <strong>NOT alone</strong>.</div>

      <h4 class="sketch-h4" style="border-color:var(--t5)">5.4 Saying NO to Harmful Substances</h4>
      <p class="prose">Curiosity and peer pressure make adolescents vulnerable to harmful substances. Understanding the risks is your best defence. The still-developing brain makes even one attempt potentially addictive.</p>
      <table class="wc-table">
        <thead style="background:var(--t5)"><tr><th>Substance</th><th>Effects on the Body</th></tr></thead>
        <tbody>
          <tr><td>🟤 Gutka / Tobacco (chewing)</td><td>Mouth cancer, tooth loss, bleeding gums, addiction</td></tr>
          <tr><td>🚬 Cigarettes / Beedis</td><td>Lung damage, chronic cough, heart disease, lung cancer</td></tr>
          <tr><td>🍺 Alcohol</td><td>Liver damage, memory loss, impaired judgment, addiction</td></tr>
          <tr><td>💊 Illegal drugs</td><td>Brain &amp; organ damage, rapid and severe addiction</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>🇮🇳 Government Support:</strong> The <strong>Nasha Mukt Bharat Abhiyaan</strong> is a national campaign preventing substance abuse among young people. National De-addiction Helpline: <strong>14446</strong> — You are never alone in seeking help. Saying NO is a sign of <em>STRENGTH</em>!</div>

      <div class="wc-mcq-block">
        <h4 style="color:var(--t5)">📝 MCQs — Topic 5: Social Life, Online Safety &amp; Healthy Choices</h4>
        <div id="mcq-s5"></div>
      </div>

      <!-- Reflection Questions — Topic 5 -->
      <div class="wc-callout wc-callout-sky" style="margin-top:24px">
        <strong style="font-size:1rem;font-family:'Baloo 2',sans-serif;">✍️ Reflection Questions</strong>
        <ol style="margin-top:10px;padding-left:20px;line-height:2;font-size:0.9rem">
          <li>What are three changes you have noticed in yourself or others as adolescence begins?</li>
          <li>How do emotions influence the choices you make in everyday life?</li>
          <li>What is one healthy habit you can commit to starting this week? How will you make sure you follow it?</li>
          <li>If a classmate was spreading myths about menstruation, how would you respond and educate them?</li>
          <li>What would you do if someone you knew was being cyberbullied? Who would you inform and why?</li>
        </ol>
      </div>
    </div>

    <!-- Chapter Summary removed — full flashcard summary available in the Chapter Summary tab -->

    <!-- Progress dots at bottom -->
    <div class="ch-progress-dots" id="ch-progress-dots">
      <div class="ch-dot active" style="background:var(--t1)" onclick="showSecByIdx(0)"></div>
      <div class="ch-dot" style="background:var(--t2)" onclick="showSecByIdx(1)"></div>
      <div class="ch-dot" style="background:var(--t3)" onclick="showSecByIdx(2)"></div>
      <div class="ch-dot" style="background:var(--t4)" onclick="showSecByIdx(3)"></div>
      <div class="ch-dot" style="background:var(--t5)" onclick="showSecByIdx(4)"></div>
    </div>
    <div style="height:20px"></div>
  </div><!-- end chapter-read-wrapper -->
  </div><!-- end lang-en -->

  <!-- ===== HINDI CONTENT ===== -->
  <div class="g-hi" id="chapter-lang-hi">
  <div class="chapter-read-wrapper">
    <!-- Hindi Section Nav -->
    <div class="sec-nav-enhanced" id="ch-sec-nav-hi">
      <button class="sec-btn-enhanced sec-btn-e1 active" onclick="showSecHi('sh1',this,0)">🌱 विषय 1: किशोरावस्था और यौवन</button>
      <button class="sec-btn-enhanced sec-btn-e2" onclick="showSecHi('sh2',this,1)">🩸 विषय 2: महिला प्रजनन तंत्र</button>
      <button class="sec-btn-enhanced sec-btn-e3" onclick="showSecHi('sh3',this,2)">❤️ विषय 3: भावनात्मक बदलाव</button>
      <button class="sec-btn-enhanced sec-btn-e4" onclick="showSecHi('sh4',this,3)">🥗 विषय 4: पोषण और स्वच्छता</button>
      <button class="sec-btn-enhanced sec-btn-e5" onclick="showSecHi('sh5',this,4)">🌐 विषय 5: सामाजिक जीवन और सुरक्षा</button>
    </div>
    <div class="sec-spotlight" id="sec-spotlight-hi" style="background:var(--t1)"></div>

    <!-- SH1: किशोरावस्था और यौवन -->
    <div id="sh1" class="section-content-enhanced active topic-backdrop t1-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t1)">१</div>
        <h3 class="sec-title-enhanced">किशोरावस्था और यौवन</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.१ किशोरावस्था क्या है?</h4>
      <p class="prose"><strong>किशोरावस्था</strong> मानव विकास का वह परिवर्तनशील चरण है जो <strong>बचपन और वयस्कता</strong> के बीच का पुल है। यह आमतौर पर <strong>10 से 19 वर्ष की आयु</strong> तक होता है और इसमें शारीरिक, भावनात्मक, और व्यवहारिक बदलाव शामिल हैं। यह शब्द लैटिन भाषा के <em>'adolescere'</em> से आया है — जिसका अर्थ है <strong>'बड़े होना'</strong>।</p>
      <div class="wc-callout wc-callout-mint"><strong>🔑 मुख्य परिभाषा:</strong> किशोरावस्था 10 से 19 वर्ष के बीच का विकास काल है। इस दौरान प्रत्येक व्यक्ति <em>अपनी गति से</em> बदलता है — सभी के लिए एक समान समय नहीं होता।</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.२ मानव विकास के चरण</h4>
      <table class="wc-table">
        <thead style="background:var(--t1)"><tr><th>चरण</th><th>आयु</th><th>मुख्य विशेषताएँ</th></tr></thead>
        <tbody>
          <tr><td>🍼 शैशवावस्था</td><td>0–2 वर्ष</td><td>तेज़ शारीरिक विकास, चलना-बोलना सीखना</td></tr>
          <tr><td>🧒 बाल्यावस्था</td><td>3–9 वर्ष</td><td>खेल, सीखना, धीमा विकास</td></tr>
          <tr><td>🧑 <strong>किशोरावस्था ← हमारा ध्यान</strong></td><td>10–19 वर्ष</td><td>लंबाई में उछाल, हार्मोन सक्रिय, मूड में बदलाव</td></tr>
          <tr><td>👨 वयस्कावस्था</td><td>20+ वर्ष</td><td>शारीरिक परिपक्वता, स्थिरता</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.३ यौवन क्या है?</h4>
      <p class="prose"><strong>यौवन (Puberty)</strong> किशोरावस्था के भीतर वह जैविक चरण है जब शरीर वयस्कता के लिए तैयार होने लगता है। यह अंतःस्रावी तंत्र द्वारा उत्पादित <strong>हार्मोन</strong> द्वारा नियंत्रित होता है।</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-sky"><h5>🔵 टेस्टोस्टेरोन</h5>प्राथमिक पुरुष सेक्स हार्मोन। लड़कों में आवाज़ परिवर्तन, दाढ़ी-मूँछ, और मांसपेशियों की वृद्धि करता है।</div>
        <div class="wc-info-card wc-card-coral"><h5>🩷 एस्ट्रोजन और प्रोजेस्टेरोन</h5>प्राथमिक महिला सेक्स हार्मोन। स्तन विकास, मासिक धर्म चक्र और अन्य यौवन परिवर्तन नियंत्रित करते हैं।</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.४ यौवन के दौरान शारीरिक बदलाव</h4>
      <p class="prose">शरीर में दिखाई देने वाले बदलाव <strong>द्वितीयक यौन विशेषताएँ</strong> कहलाते हैं — ये पुरुषों और महिलाओं में अंतर दर्शाते हैं लेकिन सीधे प्रजनन से संबंधित नहीं होते।</p>
      <table class="wc-table">
        <thead style="background:var(--t1)"><tr><th>बदलाव</th><th>लड़के</th><th>लड़कियाँ</th><th>दोनों</th></tr></thead>
        <tbody>
          <tr><td>लंबाई और वजन में वृद्धि</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>स्तन विकास</td><td>—</td><td>✔</td><td>—</td></tr>
          <tr><td>आवाज़ गहरी होना</td><td>✔ (स्पष्ट)</td><td>✔ (हल्का)</td><td>—</td></tr>
          <tr><td>कूल्हे चौड़े होना</td><td>—</td><td>✔</td><td>—</td></tr>
          <tr><td>चेहरे और छाती पर बाल</td><td>✔</td><td>—</td><td>—</td></tr>
          <tr><td>शरीर पर बाल (बगल, जघन)</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>मुहाँसे और तैलीय त्वचा</td><td>✔</td><td>✔</td><td>✔</td></tr>
          <tr><td>मांसपेशियों में वृद्धि</td><td>✔ (अधिक)</td><td>✔</td><td>✔</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-sky"><strong>📌 प्राथमिक और द्वितीयक यौन विशेषताएँ:</strong><br>
      <strong>प्राथमिक:</strong> सीधे प्रजनन से जुड़ी (जैसे — अंडाशय से अंडे, वृषण से शुक्राणु, मासिक धर्म का आरंभ)।<br>
      <strong>द्वितीयक:</strong> परिपक्वता के बाहरी संकेत जो सीधे प्रजनन से नहीं जुड़े (जैसे — आवाज़ परिवर्तन, बाल उगना)।</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.५ आवाज़ परिवर्तन और एडम्स एपल</h4>
      <p class="prose">यौवन के दौरान <strong>स्वरयंत्र (Larynx)</strong> बढ़ता है, विशेषकर लड़कों में, जिससे आवाज़ गहरी होती है। लड़कों में बढ़ता स्वरयंत्र गले में एक दृश्यमान उभार बनाता है जिसे <strong>एडम्स एपल</strong> कहते हैं। इस दौरान आवाज़ का टूटना बिल्कुल सामान्य है।</p>
      <div class="wc-callout wc-callout-amber"><strong>⭐ रोचक तथ्य:</strong> किशोर अपने वयस्क शरीर का <strong>50% वजन</strong> केवल किशोरावस्था के इस एक चरण में प्राप्त कर सकते हैं!</div>

      <h4 class="sketch-h4" style="border-color:var(--t1)">१.६ मिथक बनाम तथ्य</h4>
      <div class="wc-myth-grid">
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>केवल लड़के ही यौवन से गुज़रते हैं।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>लड़के और लड़कियाँ दोनों यौवन से गुज़रते हैं; बदलाव अलग-अलग होते हैं।</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>मुहाँसे गंदगी से होते हैं।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>मुहाँसे हार्मोन के कारण तेल उत्पादन बढ़ने से होते हैं।</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>मूड स्विंग्स का मतलब कुछ गलत है।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>मूड स्विंग्स हार्मोनल बदलाव का सामान्य प्रभाव है।</div>
        </div>
      </div>
    </div>

    <!-- SH2: महिला प्रजनन तंत्र -->
    <div id="sh2" class="section-content-enhanced topic-backdrop t2-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t2)">२</div>
        <h3 class="sec-title-enhanced">महिला प्रजनन तंत्र और मासिक धर्म चक्र</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">२.१ महिला प्रजनन तंत्र</h4>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>अंग</th><th>कार्य</th></tr></thead>
        <tbody>
          <tr><td>🥚 अंडाशय (2)</td><td>अंडे (ova) संग्रहीत और रिलीज़ करना; एस्ट्रोजन और प्रोजेस्टेरोन उत्पन्न करना।</td></tr>
          <tr><td>🔀 फैलोपियन ट्यूब (2)</td><td>अंडे को अंडाशय से गर्भाशय तक ले जाना। निषेचन यहीं होता है।</td></tr>
          <tr><td>🏠 गर्भाशय (Uterus)</td><td>जहाँ निषेचित अंडा प्रत्यारोपित होता है और शिशु विकसित होता है।</td></tr>
          <tr><td>🔗 योनि (Vagina)</td><td>प्रसव मार्ग; मासिक धर्म प्रवाह का रास्ता।</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>⭐ रोचक तथ्य:</strong> लड़कियाँ जन्म से ही अपने सभी अंडों के साथ पैदा होती हैं — लगभग <strong>10–20 लाख!</strong> यौवन तक लगभग <strong>3–4 लाख</strong> बचते हैं।</div>

      <h4 class="sketch-h4" style="border-color:var(--t2)">२.२ मासिक धर्म चक्र के चार चरण</h4>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>चरण</th><th>दिन</th><th>क्या होता है</th></tr></thead>
        <tbody>
          <tr><td>🌱 फॉलिक्युलर चरण</td><td>दिन 1–13</td><td>अंडाशय में अंडा परिपक्व होता है; गर्भाशय की परत मोटी होने लगती है।</td></tr>
          <tr><td>🥚 ओव्यूलेशन</td><td>दिन 14</td><td>परिपक्व अंडा अंडाशय से निकलता है — सबसे अधिक उर्वरता का समय।</td></tr>
          <tr><td>🏠 ल्यूटियल चरण</td><td>दिन 15–28</td><td>परत और मोटी होती है; शरीर संभावित गर्भावस्था के लिए तैयार होता है।</td></tr>
          <tr><td>🩸 मासिक धर्म</td><td>दिन 1–5 (यदि निषेचन न हो)</td><td>गर्भाशय की परत योनि से बाहर निकलती है।</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t2)">२.३ मासिक धर्म स्वच्छता</h4>
      <table class="wc-table">
        <thead style="background:var(--t2)"><tr><th>अभ्यास</th><th>क्यों ज़रूरी है</th></tr></thead>
        <tbody>
          <tr><td>हर <strong>4–6 घंटे</strong> में पैड बदलें</td><td>बैक्टीरिया वृद्धि, दुर्गंध और संक्रमण रोकता है</td></tr>
          <tr><td>पैड सही तरीके से लपेटकर फेंकें</td><td>स्वच्छता बनाए रखता है — पैड को फ्लश न करें</td></tr>
          <tr><td>हाथ धोएँ</td><td>संक्रमण फैलने से बचाव</td></tr>
          <tr><td>मासिक धर्म के दौरान स्नान करना</td><td>पूरी तरह सुरक्षित और स्वच्छता के लिए ज़रूरी</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t2)">२.४ मासिक धर्म के मिथक और तथ्य</h4>
      <div class="wc-myth-grid">
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>मासिक धर्म के दौरान मंदिर/रसोई जाना मना है।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>मासिक धर्म एक प्राकृतिक प्रक्रिया है; लड़कियाँ सभी सामान्य गतिविधियाँ जारी रख सकती हैं।</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>मासिक धर्म का रक्त गंदा या अशुद्ध होता है।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>यह गर्भाशय की परत का सामान्य क्षरण है — यह जहरीला नहीं है।</div>
        </div>
        <div class="wc-myth-row">
          <div class="wc-myth-box myth"><strong>❌ मिथक</strong>मासिक धर्म के दौरान नहाना हानिकारक है।</div>
          <div class="wc-myth-box fact"><strong>✅ तथ्य</strong>नहाना पूरी तरह सुरक्षित है और स्वच्छता के लिए महत्वपूर्ण है।</div>
        </div>
      </div>
    </div>

    <!-- SH3: भावनात्मक बदलाव -->
    <div id="sh3" class="section-content-enhanced topic-backdrop t3-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t3)">३</div>
        <h3 class="sec-title-enhanced">भावनात्मक और व्यवहारिक बदलाव</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">३.१ किशोरावस्था में भावनात्मक बदलाव</h4>
      <p class="prose">किशोरावस्था में हार्मोनल बदलाव मस्तिष्क पर सीधा प्रभाव डालते हैं। <strong>अमिग्डाला</strong> (भावनात्मक केंद्र) <strong>प्रीफ्रंटल कॉर्टेक्स</strong> (तार्किक केंद्र) से पहले विकसित होता है — यही कारण है कि किशोर कभी-कभी तीव्र भावनाएँ महसूस करते हैं। यह एक कमज़ोरी नहीं, बल्कि <strong>जीव विज्ञान</strong> है।</p>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-lavender"><h5>😤 मूड स्विंग्स</h5>एक ही दिन में खुशी से उदासी — बिल्कुल सामान्य। हार्मोन के कारण होता है।</div>
        <div class="wc-info-card wc-card-coral"><h5>😟 चिंता और घबराहट</h5>परीक्षा, दोस्त, पहचान को लेकर चिंता — सभी किशोरों को होती है।</div>
        <div class="wc-info-card wc-card-sky"><h5>🪞 आत्म-जागरूकता</h5>अपनी भावनाओं को पहचानना और समझना — यह भावनात्मक परिपक्वता की नींव है।</div>
        <div class="wc-info-card wc-card-mint"><h5>💪 आत्म-सम्मान</h5>खुद पर विश्वास रखना और दूसरों से खुद की तुलना न करना।</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">३.२ भावना → निर्णय → व्यवहार श्रृंखला</h4>
      <div class="wc-callout wc-callout-lavender">
        <strong>नकारात्मक उदाहरण:</strong> क्रोध महसूस करना → चिल्लाने का चुनाव → झगड़ा → संबंध टूटना।<br><br>
        <strong>सकारात्मक उदाहरण:</strong> घबराहट महसूस करना → मदद माँगने का चुनाव → समस्या हल → आत्मविश्वास बढ़ना।
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t3)">३.३ भावनाओं को संभालने के स्वस्थ तरीके</h4>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-lavender"><h5>🏃 व्यायाम और खेल</h5>एंडोर्फिन रिलीज़ होते हैं — प्राकृतिक "खुशी के हार्मोन"। मूड तुरंत बेहतर होता है।</div>
        <div class="wc-info-card wc-card-coral"><h5>🎨 कला और संगीत</h5>भावनाओं को रचनात्मक रूप से व्यक्त करें — यह एक सुरक्षित आउटलेट है।</div>
        <div class="wc-info-card wc-card-mint"><h5>📔 जर्नलिंग</h5>अपनी भावनाएँ लिखना आत्म-जागरूकता और भावनात्मक स्पष्टता बनाता है।</div>
        <div class="wc-info-card wc-card-sky"><h5>🧘 योग और गहरी साँस</h5>तंत्रिका तंत्र को शांत करता है — चिंता और तनाव कम करता है।</div>
      </div>
    </div>

    <!-- SH4: पोषण और स्वच्छता -->
    <div id="sh4" class="section-content-enhanced topic-backdrop t5-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t4)">४</div>
        <h3 class="sec-title-enhanced">पोषण, स्वच्छता और शारीरिक गतिविधि</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">४.१ संतुलित आहार — छह पोषक तत्व समूह</h4>
      <table class="wc-table">
        <thead style="background:var(--t4)"><tr><th>पोषक तत्व</th><th>कार्य</th><th>स्रोत</th></tr></thead>
        <tbody>
          <tr><td>🌾 कार्बोहाइड्रेट</td><td>ऊर्जा प्रदान करना</td><td>चावल, रोटी, आलू</td></tr>
          <tr><td>💪 प्रोटीन</td><td>मांसपेशियाँ बनाना, ऊतक मरम्मत</td><td>दाल, अंडे, दूध, पनीर</td></tr>
          <tr><td>🧈 वसा (Fat)</td><td>ऊर्जा का संग्रहित स्रोत</td><td>मेवे, घी, तेल</td></tr>
          <tr><td>🍊 विटामिन</td><td>रोग प्रतिरोधक क्षमता, अंग सुरक्षा</td><td>गाजर, आँवला, नींबू</td></tr>
          <tr><td>🦴 खनिज (Ca, Fe)</td><td>हड्डियाँ मजबूत करना, रक्त बनाना</td><td>दूध, पालक, गुड़, खजूर</td></tr>
          <tr><td>💧 पानी</td><td>पाचन, जलयोजन</td><td>पानी, फल, सब्जियाँ</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-amber"><strong>🦴 हड्डी तथ्य:</strong> 18 वर्ष की आयु तक <strong>90% अस्थि घनत्व</strong> बन जाती है। किशोरावस्था में पर्याप्त कैल्शियम लेना जीवनभर की हड्डी स्वास्थ्य में निवेश है!</div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">४.२ व्यक्तिगत स्वच्छता की दैनिक आदतें</h4>
      <div class="wc-info-grid">
        <div class="wc-info-card wc-card-amber"><h5>🚿 रोज़ नहाएँ</h5>पसीना, बैक्टीरिया और मृत त्वचा कोशिकाएँ हटाता है।</div>
        <div class="wc-info-card wc-card-mint"><h5>🦷 दिन में दो बार ब्रश करें</h5>कैविटी, बदबू और मसूड़ों की बीमारी रोकता है।</div>
        <div class="wc-info-card wc-card-sky"><h5>🫧 चेहरा नियमित धोएँ</h5>अतिरिक्त तेल साफ करता है और मुहाँसे कम करता है।</div>
        <div class="wc-info-card wc-card-coral"><h5>🙌 खाने से पहले हाथ धोएँ</h5>बैक्टीरिया और वायरस फैलने से बचाता है।</div>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t4)">४.३ व्यायाम के फायदे</h4>
      <p class="prose">व्यायाम से <strong>एंडोर्फिन</strong> रिलीज़ होते हैं — शरीर के प्राकृतिक मूड-बूस्टिंग रसायन। नियमित गतिविधि हड्डियाँ और मांसपेशियाँ मजबूत करती है, नींद बेहतर करती है, एकाग्रता बढ़ाती है, और तनाव कम करती है। <strong>रोज़ 30 मिनट</strong> का व्यायाम मस्तिष्क कार्य और शैक्षणिक प्रदर्शन में सुधार करता है।</p>
    </div>

    <!-- SH5: सामाजिक जीवन और सुरक्षा -->
    <div id="sh5" class="section-content-enhanced topic-backdrop t5-backdrop">
      <div class="sec-heading-enhanced">
        <div class="sec-num-enhanced" style="background:var(--t5)">५</div>
        <h3 class="sec-title-enhanced">सामाजिक जीवन, ऑनलाइन सुरक्षा और स्वस्थ विकल्प</h3>
      </div>

      <h4 class="sketch-h4" style="border-color:var(--t5)">५.१ जिम्मेदार सोशल मीडिया उपयोग</h4>
      <table class="wc-table">
        <thead style="background:var(--t5)"><tr><th>✅ करें</th><th>❌ न करें</th></tr></thead>
        <tbody>
          <tr><td>किसी की फोटो टैग करने से पहले पूछें</td><td>बिना अनुमति दूसरों की फोटो शेयर करें</td></tr>
          <tr><td>पासवर्ड निजी और सुरक्षित रखें</td><td>किसी और का पासवर्ड स्वीकार या उपयोग करें</td></tr>
          <tr><td>बदमाशी या हानिकारक सामग्री रिपोर्ट करें</td><td>फेक न्यूज़ या हानिकारक जोक्स फॉरवर्ड करें</td></tr>
          <tr><td>पोस्ट करने से पहले सोचें</td><td>निजी जानकारी या स्थान ओवरशेयर करें</td></tr>
        </tbody>
      </table>

      <h4 class="sketch-h4" style="border-color:var(--t5)">५.२ साइबरबुलिंग — पहचानें, रोकें</h4>
      <p class="prose"><strong>साइबरबुलिंग</strong> डिजिटल तकनीक का उपयोग करके किसी को चोट पहुँचाना, धमकी देना, या अपमानित करना है — यह शारीरिक बदमाशी जितनी ही हानिकारक है।</p>
      <div class="wc-callout wc-callout-sky"><strong>🛑 क्या करें:</strong><br>
      1. जवाब न दें — <strong>स्क्रीनशॉट</strong> लें।<br>
      2. उस व्यक्ति को <strong>ब्लॉक</strong> करें।<br>
      3. किसी <strong>विश्वसनीय वयस्क</strong> को बताएँ।<br>
      4. याद रखें: यह <strong>आपकी गलती नहीं</strong> है।</div>

      <h4 class="sketch-h4" style="border-color:var(--t5)">५.३ हानिकारक पदार्थों से दूर रहें</h4>
      <table class="wc-table">
        <thead style="background:var(--t5)"><tr><th>पदार्थ</th><th>शरीर पर प्रभाव</th></tr></thead>
        <tbody>
          <tr><td>🟤 गुटखा / तंबाकू</td><td>मुँह का कैंसर, दाँत खराब, मसूड़ों से खून</td></tr>
          <tr><td>🚬 सिगरेट</td><td>फेफड़ों की क्षति, हृदय रोग, फेफड़ों का कैंसर</td></tr>
          <tr><td>🍺 शराब</td><td>यकृत क्षति, स्मृति हानि, निर्णय क्षमता प्रभावित</td></tr>
          <tr><td>💊 नशीले पदार्थ</td><td>मस्तिष्क क्षति, तेज़ और गंभीर लत</td></tr>
        </tbody>
      </table>
      <div class="wc-callout wc-callout-coral"><strong>🇮🇳 सरकारी सहायता:</strong> <strong>नशा मुक्त भारत अभियान</strong> — युवाओं में नशे की रोकथाम। राष्ट्रीय डी-एडिक्शन हेल्पलाइन: <strong>14446</strong> — निःशुल्क, गोपनीय, 24 घंटे। <em>ना कहना ताकत की निशानी है!</em></div>

      <!-- Reflection Questions Hindi -->
      <div class="wc-callout wc-callout-sky" style="margin-top:24px">
        <strong style="font-size:1rem;font-family:'Baloo 2',sans-serif;">✍️ विचार प्रश्न</strong>
        <ol style="margin-top:10px;padding-left:20px;line-height:2;font-size:0.9rem">
          <li>किशोरावस्था शुरू होने पर आपने या आपके आस-पास किसने कौन से तीन बदलाव देखे?</li>
          <li>भावनाएँ आपके रोज़मर्रा के निर्णयों को कैसे प्रभावित करती हैं?</li>
          <li>एक स्वस्थ आदत जो आप इस सप्ताह शुरू कर सकते हैं — वह क्या है?</li>
          <li>यदि कोई सहपाठी साइबरबुलिंग का शिकार हो तो आप क्या करेंगे?</li>
        </ol>
      </div>
    </div>

    <!-- Hindi progress dots -->
    <div class="ch-progress-dots" id="ch-progress-dots-hi">
      <div class="ch-dot active" style="background:var(--t1)" onclick="showSecHiByIdx(0)"></div>
      <div class="ch-dot" style="background:var(--t2)" onclick="showSecHiByIdx(1)"></div>
      <div class="ch-dot" style="background:var(--t3)" onclick="showSecHiByIdx(2)"></div>
      <div class="ch-dot" style="background:var(--t4)" onclick="showSecHiByIdx(3)"></div>
      <div class="ch-dot" style="background:var(--t5)" onclick="showSecHiByIdx(4)"></div>
    </div>
    <div style="height:20px"></div>
  </div><!-- end Hindi chapter-read-wrapper -->
  </div><!-- end lang-hi -->
</div><!-- end p1 panel -->


<!-- ===================== P2: CHAPTER SUMMARY — FLASHCARDS ===================== -->
<div id="p2" class="panel">
  <h2 class="panel-title" style="color:var(--text)">
    <span class="g-en">🃏 Chapter Summary</span>
    <span class="g-hi">🃏 अध्याय सारांश</span>
  </h2>
  <div class="summary-intro" style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px;">
    <div>
      <strong style="font-family:'Baloo 2',sans-serif;color:var(--t2);font-size:1.1rem">
        <span class="g-en">✦ Flip to Discover!</span>
        <span class="g-hi">✦ पलटें और जानें!</span>
      </strong>
      <p style="font-size:0.85rem;color:var(--text-muted);margin-top:3px">
        <span class="g-en">Tap any card to flip and reveal. Colour border = topic.</span>
        <span class="g-hi">किसी भी कार्ड पर टैप करें और पलटें। रंगीन बॉर्डर = विषय।</span>
      </p>
    </div>
    <button onclick="shuffleFlashcards()" style="background:linear-gradient(135deg,var(--primary),var(--pink));color:#fff;border:none;border-radius:20px;padding:8px 18px;font-family:'Baloo 2',sans-serif;font-weight:700;font-size:0.82rem;cursor:pointer;">
      <span class="g-en">🔀 Shuffle</span>
      <span class="g-hi">🔀 फेरबदल</span>
    </button>
  </div>
  <div class="fc-wc-grid" id="flashcard-grid"></div>
</div>

<!-- ===================== P3: MASTERCLASS QUIZ ===================== -->
<div id="p3" class="panel">
  <h2 class="panel-title">
    <span class="g-en">🎯 Masterclass Quiz</span>
    <span class="g-hi">🎯 मास्टरक्लास प्रश्नोत्तरी</span>
  </h2>
  <p class="prose" style="margin-bottom:16px">
    <span class="g-en">Questions from your Masterclass sessions. Test your understanding of all key concepts!</span>
    <span class="g-hi">मास्टरक्लास सत्रों के प्रश्न। सभी मुख्य अवधारणाओं की अपनी समझ को परखें!</span>
  </p>
  <div id="quiz-area"></div>
</div>

<!-- ===================== P4: OLYMPIAD EXPRESS ===================== -->
<div id="p4" class="panel">
  <h2 class="panel-title">
    <span class="g-en">🏆 Olympiad Express</span>
    <span class="g-hi">🏆 ओलंपियाड एक्सप्रेस</span>
  </h2>
  <p class="prose" style="margin-bottom:16px">
    <span class="g-en">High-level, reasoning-based questions to sharpen your competitive exam skills. These include assertion-reasoning, case-based, and application questions.</span>
    <span class="g-hi">प्रतियोगी परीक्षा कौशल को तेज़ करने के लिए उच्च-स्तरीय, तर्क-आधारित प्रश्न। इनमें कथन-कारण, केस-आधारित और अनुप्रयोग प्रश्न शामिल हैं।</span>
  </p>
  <div id="olympiad-area"></div>
</div>

<!-- ===================== P9: EXAM QUESTIONS ===================== -->
<div id="p9" class="panel">
  <h2 class="panel-title" style="border-color:#0F6E7E;">
    <span class="g-en">📝 Exam Questions</span>
    <span class="g-hi">📝 परीक्षा प्रश्न</span>
  </h2>

  <!-- Header Box -->
  <div class="eq-header-box">
    <h3>
      <span class="g-en">📝 Chapter Examination</span>
      <span class="g-hi">📝 अध्याय परीक्षा</span>
    </h3>
    <p>
      <span class="g-en">Adolescence: A Stage of Growth and Change &nbsp;|&nbsp; Class 7 Biology &nbsp;|&nbsp; NCERT</span>
      <span class="g-hi">किशोरावस्था: विकास और परिवर्तन का एक चरण &nbsp;|&nbsp; कक्षा 7 जीव विज्ञान &nbsp;|&nbsp; NCERT</span>
    </p>
    <div class="eq-meta">
      <div class="eq-meta-pill">⏱ 60 Minutes</div>
      <div class="eq-meta-pill">📊 Total: 30 Marks</div>
      <div class="eq-meta-pill">📚 15 Questions</div>
      <div class="eq-meta-pill">✍️ Subjective</div>
      <div class="eq-meta-pill">🖼 2 Diagram-Based</div>
    </div>
  </div>

  <!-- Marks Strip -->
  <div class="eq-marks-strip">
    <div class="eq-ms-item"><span class="eq-ms-num">5</span><div class="eq-ms-lbl">Very Short Answer<br>Q1–Q5 · 1 mark each<br><strong>= 5 marks</strong></div></div>
    <div class="eq-ms-item"><span class="eq-ms-num">5</span><div class="eq-ms-lbl">Short Answer<br>Q6–Q10 · 2 marks each<br><strong>= 10 marks</strong></div></div>
    <div class="eq-ms-item"><span class="eq-ms-num">5</span><div class="eq-ms-lbl">Long Answer<br>Q11–Q15 · 3 marks each<br><strong>= 15 marks</strong></div></div>
    <div class="eq-ms-item"><span class="eq-ms-num">30</span><div class="eq-ms-lbl">Total Marks<br>15 Questions<br><strong>= 30 marks ✓</strong></div></div>
  </div>

  <!-- Instructions -->
  <div class="eq-instructions">
    <strong>📋 General Instructions</strong>
    <ul>
      <li>All questions are compulsory. Write answers in your own words wherever possible.</li>
      <li>Section A (Q1–Q5): Very Short Answer — 1 to 2 sentences each.</li>
      <li>Section B (Q6–Q10): Short Answer — 3 to 5 lines with key points.</li>
      <li>Section C (Q11–Q15): Long Answer — 6 to 10 lines; draw a diagram where helpful.</li>
      <li>Questions Q8 and Q11 are diagram-based — refer to the chapter diagrams.</li>
      <li>Difficulty Level: Easy to Moderate. All questions follow NCERT Class 7 Biology.</li>
    </ul>
  </div>

  <!-- Controls -->
  <div class="eq-controls">
    <button class="eq-ctrl-btn" onclick="eqToggleAll(true)">
      <span class="g-en">👁 Show All Answers</span>
      <span class="g-hi">👁 सभी उत्तर दिखाएँ</span>
    </button>
    <button class="eq-ctrl-btn" onclick="eqToggleAll(false)">
      <span class="g-en">🙈 Hide All Answers</span>
      <span class="g-hi">🙈 सभी उत्तर छुपाएँ</span>
    </button>
  </div>

  <!-- Section Nav -->
  <div class="eq-section-nav">
    <button class="eq-nav-btn eq-nav-a" onclick="document.getElementById('eq-section-a').scrollIntoView({behavior:'smooth'})">🅐 Very Short</button>
    <button class="eq-nav-btn eq-nav-b" onclick="document.getElementById('eq-section-b').scrollIntoView({behavior:'smooth'})">🅑 Short Answer</button>
    <button class="eq-nav-btn eq-nav-c" onclick="document.getElementById('eq-section-c').scrollIntoView({behavior:'smooth'})">🅒 Long Answer</button>
    <button class="eq-nav-btn" onclick="document.getElementById('eq-summary').scrollIntoView({behavior:'smooth'})">📚 Summary</button>
  </div>

  <!-- SECTION A -->
  <div id="eq-section-a" class="eq-sec-banner eq-sec-a">
    <div class="eq-letter">A</div>
    <div class="eq-title-block">
      <h4>Section A — Very Short Answer</h4>
      <p>Q1–Q5  ·  1 mark each  ·  5 marks  ·  Answer in 1–2 sentences</p>
    </div>
  </div>

  <div class="eq-q-card eq-sec-a">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q1.</span><span class="eq-topic">Definition</span></div><div class="eq-q-marks">1 Mark</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Define adolescence. Mention the typical age range.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Adolescence is the stage of human development between the ages of <span class="eq-ans-bold">10 and 19 years</span>, during which a child transitions into an adult through physical, emotional, and behavioural changes.</p>
        <p class="eq-ans-note">The word comes from the Latin word 'adolescere' which means 'to grow up'.</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-a">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q2.</span><span class="eq-topic">Hormones</span></div><div class="eq-q-marks">1 Mark</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Name the two main hormones that regulate the menstrual cycle in females.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>The two main hormones are <span class="eq-ans-bold">Estrogen and Progesterone</span>. Both are produced by the ovaries.</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-a">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q3.</span><span class="eq-topic">Voice Change</span></div><div class="eq-q-marks">1 Mark</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">What is the 'Adam's Apple' and why is it more visible in boys?</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>The Adam's Apple is the visible bulge formed when the <span class="eq-ans-bold">larynx (voice box)</span> grows during puberty. It is more visible in boys because testosterone causes the larynx to grow more rapidly, deepening the voice significantly.</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-a">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q4.</span><span class="eq-topic">Government Initiative</span></div><div class="eq-q-marks">1 Mark</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">What is the National De-addiction Helpline number under the Nasha Mukt Bharat Abhiyaan?</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>The National De-addiction Helpline number is <span class="eq-ans-bold">14446</span>. It is part of the Nasha Mukt Bharat Abhiyaan — a national campaign preventing substance abuse among young people.</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-a">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q5.</span><span class="eq-topic">True / False</span></div><div class="eq-q-marks">1 Mark</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">State whether True or False, and justify: <em>"Bathing during menstruation is harmful to a girl's health."</em></div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p><span class="eq-ans-bold">False.</span> Bathing during menstruation is completely safe and is <span class="eq-ans-bold">important for personal hygiene</span> and comfort.</p>
      </div>
    </div>
  </div>

  <!-- SECTION B -->
  <div id="eq-section-b" class="eq-sec-banner eq-sec-b">
    <div class="eq-letter">B</div>
    <div class="eq-title-block">
      <h4>Section B — Short Answer</h4>
      <p>Q6–Q10  ·  2 marks each  ·  10 marks  ·  Answer in 3–5 lines</p>
    </div>
  </div>

  <div class="eq-q-card eq-sec-b">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q6.</span><span class="eq-topic">Compare &amp; Contrast</span></div><div class="eq-q-marks">2 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Differentiate between Primary and Secondary Sexual Characteristics with one example of each.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <ul>
          <li><span class="eq-ans-bold">Primary Sexual Characteristics</span> are features <em>directly involved</em> in reproduction. Example: production of sperm in testes, onset of menstruation.</li>
          <li><span class="eq-ans-bold">Secondary Sexual Characteristics</span> are external signs of maturity <em>NOT directly involved</em> in reproduction. Example: breast development, deepening of voice, body hair.</li>
        </ul>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-b">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q7.</span><span class="eq-topic">Nutrition</span></div><div class="eq-q-marks">2 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Why is iron especially important for adolescent girls? Name any two iron-rich food sources.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Iron is vital because girls <span class="eq-ans-bold">lose blood during menstruation</span> each month. Adequate iron produces <span class="eq-ans-bold">haemoglobin</span>, prevents anaemia, and avoids fatigue.</p>
        <p><span class="eq-ans-bold">Two iron-rich food sources:</span> Spinach and Jaggery (also: dates, lentils).</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-b">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q8.</span><span class="eq-topic">Female Reproductive System</span></div><div class="eq-q-marks">2 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-diagram-tag">🖼 DIAGRAM-BASED</div>
      <div class="eq-q-text">Name any four major organs of the female reproductive system and write one function of any two of them.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p><span class="eq-ans-bold">Four major organs:</span> Ovaries, Fallopian Tubes, Uterus, Vagina.</p>
        <ul>
          <li><span class="eq-ans-bold">Ovaries:</span> Release eggs; produce estrogen and progesterone.</li>
          <li><span class="eq-ans-bold">Fallopian Tubes:</span> Carry the egg to the uterus; fertilisation occurs here.</li>
          <li><span class="eq-ans-bold">Uterus:</span> Where a fertilised egg implants and a baby develops.</li>
          <li><span class="eq-ans-bold">Vagina:</span> Birth canal; pathway for menstrual flow.</li>
        </ul>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-b">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q9.</span><span class="eq-topic">Coping Strategies</span></div><div class="eq-q-marks">2 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">List any four healthy coping strategies for managing strong emotions during adolescence.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <ol>
          <li><span class="eq-ans-bold">Physical activity</span> — sports, dance, cycling; releases endorphins.</li>
          <li><span class="eq-ans-bold">Creative expression</span> — art, music, writing; a safe emotional outlet.</li>
          <li><span class="eq-ans-bold">Talking to a trusted adult</span> — provides perspective and support.</li>
          <li><span class="eq-ans-bold">Journaling</span> — builds self-awareness and identifies emotional patterns.</li>
        </ol>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-b">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q10.</span><span class="eq-topic">Online Safety</span></div><div class="eq-q-marks">2 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">What is cyberbullying? Mention any two steps an adolescent should take if they face cyberbullying.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Cyberbullying is using <span class="eq-ans-bold">digital technology</span> to deliberately hurt, tease, threaten, or humiliate another person online — just as harmful as physical bullying.</p>
        <ol>
          <li><span class="eq-ans-bold">Do NOT retaliate.</span> Take a screenshot as evidence and block the person causing harm.</li>
          <li><span class="eq-ans-bold">Tell a trusted adult</span> — parent, teacher, or counsellor. Remember: it is not your fault.</li>
        </ol>
      </div>
    </div>
  </div>

  <!-- SECTION C -->
  <div id="eq-section-c" class="eq-sec-banner eq-sec-c">
    <div class="eq-letter">C</div>
    <div class="eq-title-block">
      <h4>Section C — Long Answer</h4>
      <p>Q11–Q15  ·  3 marks each  ·  15 marks  ·  Answer in 6–10 lines</p>
    </div>
  </div>

  <div class="eq-q-card eq-sec-c">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q11.</span><span class="eq-topic">Menstrual Cycle</span></div><div class="eq-q-marks">3 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-diagram-tag">🖼 DIAGRAM-BASED</div>
      <div class="eq-q-text">Describe the four phases of the menstrual cycle, mentioning approximate days and what happens in each phase.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>The menstrual cycle is a recurring monthly process of about <span class="eq-ans-bold">28 days</span>, regulated by estrogen and progesterone:</p>
        <ol>
          <li><span class="eq-ans-bold">Follicular Phase (Day 1–13):</span> Egg matures in the ovary; uterine lining begins to thicken.</li>
          <li><span class="eq-ans-bold">Ovulation (around Day 14):</span> Mature egg is released from the ovary — peak fertility.</li>
          <li><span class="eq-ans-bold">Luteal Phase (Day 15–28):</span> Uterine lining continues thickening; body prepares for possible pregnancy.</li>
          <li><span class="eq-ans-bold">Menstruation (Day 1–5, if no fertilisation):</span> Thickened lining sheds through the vagina. A new cycle begins.</li>
        </ol>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-c">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q12.</span><span class="eq-topic">Balanced Diet</span></div><div class="eq-q-marks">3 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">What is a balanced diet? List the six essential nutrient groups required during adolescence with one function and one food source each.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>A balanced diet contains all <span class="eq-ans-bold">six essential nutrient groups</span> in correct proportions to support rapid physical and mental growth:</p>
        <ol>
          <li><span class="eq-ans-bold">Carbohydrates</span> — energy. Source: rice, roti.</li>
          <li><span class="eq-ans-bold">Proteins</span> — build muscles, repair tissues. Source: dal, eggs, paneer.</li>
          <li><span class="eq-ans-bold">Fats</span> — stored energy. Source: nuts, ghee.</li>
          <li><span class="eq-ans-bold">Vitamins</span> — boost immunity. Source: carrots, lemon, amla.</li>
          <li><span class="eq-ans-bold">Minerals (Calcium, Iron)</span> — bone strength, prevent anaemia. Source: milk, spinach, dates.</li>
          <li><span class="eq-ans-bold">Water</span> — digestion, hydration. Source: water, fruits, vegetables.</li>
        </ol>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-c">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q13.</span><span class="eq-topic">Emotion → Behaviour Chain</span></div><div class="eq-q-marks">3 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Explain the 'Emotion → Decision → Behaviour' chain with one positive and one negative example. Why is self-awareness important during adolescence?</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Emotions shape actions through a chain: <span class="eq-ans-bold">Emotion → Decision → Behaviour → Outcome</span>. The decision in the middle determines the final outcome.</p>
        <p><span class="eq-ans-bold">Negative example:</span> Feeling Angry → Choose to Yell → Argument → Relationship Hurt.</p>
        <p><span class="eq-ans-bold">Positive example:</span> Feeling Nervous → Ask for Help → Problem Solved → Confidence Grows.</p>
        <p><span class="eq-ans-bold">Self-awareness</span> means noticing how you feel and understanding why. It helps adolescents pause and choose thoughtful responses instead of reacting impulsively — forming the foundation of emotional maturity.</p>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-c">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q14.</span><span class="eq-topic">Personal Hygiene</span></div><div class="eq-q-marks">3 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Why does personal hygiene become especially important during adolescence? Describe four daily hygiene habits and their benefits.</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Hormones during adolescence increase the activity of <span class="eq-ans-bold">sweat and sebaceous (oil) glands</span>, leading to body odour, oily skin, and acne. Regular hygiene prevents infections and builds self-confidence.</p>
        <ol>
          <li><span class="eq-ans-bold">Bathe daily</span> — removes sweat, bacteria, and dead skin cells.</li>
          <li><span class="eq-ans-bold">Brush teeth twice a day</span> — prevents cavities, bad breath, and gum disease.</li>
          <li><span class="eq-ans-bold">Wash face regularly</span> — clears excess oil and reduces acne.</li>
          <li><span class="eq-ans-bold">Wash hands before meals</span> — stops spread of bacteria and viruses.</li>
        </ol>
      </div>
    </div>
  </div>

  <div class="eq-q-card eq-sec-c">
    <div class="eq-q-head"><div class="eq-q-num"><span class="eq-num">Q15.</span><span class="eq-topic">Healthy Choices</span></div><div class="eq-q-marks">3 Marks</div></div>
    <div class="eq-q-body">
      <div class="eq-q-text">Why are adolescents at a higher risk of developing addiction? Name any three harmful substances and their effects. Why is saying 'NO' a sign of strength?</div>
      <button class="eq-show-ans-btn" onclick="eqToggleAns(this)"><span class="g-en">💡 Show Model Answer</span><span class="g-hi">💡 आदर्श उत्तर दिखाएँ</span></button>
      <div class="eq-answer-block"><div class="eq-answer-label">✓ Model Answer</div>
        <p>Adolescents are at higher risk because the <span class="eq-ans-bold">prefrontal cortex</span> — the brain's decision-making area — is still developing, making them more vulnerable to peer pressure and impulsive choices.</p>
        <ol>
          <li><span class="eq-ans-bold">Gutka / Chewing Tobacco</span> — causes mouth cancer, tooth loss, bleeding gums.</li>
          <li><span class="eq-ans-bold">Cigarettes</span> — cause lung damage, chronic cough, heart disease.</li>
          <li><span class="eq-ans-bold">Alcohol</span> — causes liver damage, memory loss, impaired judgement.</li>
        </ol>
        <p><span class="eq-ans-bold">Saying 'NO' is a sign of strength</span> because it shows strong character, self-respect, and the wisdom to protect the developing body and brain from long-term harm.</p>
      </div>
    </div>
  </div>

  <!-- Summary Table -->
  <div id="eq-summary" class="eq-summary-section">
    <div class="eq-summary-banner"><h4>📚 Quick Answer-Key Summary</h4></div>
    <div class="eq-summary-table-wrap">
      <table class="eq-summary-table">
        <thead><tr><th>Q No.</th><th>Topic / Concept Tested</th><th>Marks</th></tr></thead>
        <tbody>
          <tr><td>Q1</td><td>Definition of Adolescence</td><td>1</td></tr>
          <tr><td>Q2</td><td>Hormones of the menstrual cycle (Estrogen, Progesterone)</td><td>1</td></tr>
          <tr><td>Q3</td><td>Adam's Apple and Larynx growth</td><td>1</td></tr>
          <tr><td>Q4</td><td>Nasha Mukt Bharat Helpline (14446)</td><td>1</td></tr>
          <tr><td>Q5</td><td>Myth-busting: bathing during menstruation</td><td>1</td></tr>
          <tr><td>Q6</td><td>Primary vs Secondary Sexual Characteristics</td><td>2</td></tr>
          <tr><td>Q7</td><td>Importance of iron for adolescent girls</td><td>2</td></tr>
          <tr class="eq-diagram-row"><td>Q8</td><td>🖼 Female Reproductive System (diagram-based)</td><td>2</td></tr>
          <tr><td>Q9</td><td>Healthy coping strategies for emotions</td><td>2</td></tr>
          <tr><td>Q10</td><td>Cyberbullying — definition &amp; response</td><td>2</td></tr>
          <tr class="eq-diagram-row"><td>Q11</td><td>🖼 Four phases of the Menstrual Cycle (diagram-based)</td><td>3</td></tr>
          <tr><td>Q12</td><td>Balanced Diet — six nutrient groups</td><td>3</td></tr>
          <tr><td>Q13</td><td>Emotion → Decision → Behaviour chain + Self-awareness</td><td>3</td></tr>
          <tr><td>Q14</td><td>Personal Hygiene during adolescence</td><td>3</td></tr>
          <tr><td>Q15</td><td>Adolescents &amp; addiction — substances &amp; saying NO</td><td>3</td></tr>
        </tbody>
      </table>
    </div>
    <div class="eq-exam-tip">
      <strong>💡 Exam Tip:</strong>
      <p>Pay special attention to Q8 and Q11 — these are diagram-based. Practise drawing and labelling the <strong>female reproductive system</strong> and the <strong>four-phase menstrual cycle</strong> — very commonly asked in Class 7 Biology exams.</p>
    </div>
  </div>
</div>

<!-- ===================== P5: MIND MAP ===================== -->
<div id="p5" class="panel">
  <h2 class="panel-title">
    <span class="g-en">🧠 Mind Map</span>
    <span class="g-hi">🧠 माइंड मैप</span>
  </h2>

  <style>
  /* ── MIND MAP PANEL SCOPED STYLES ── */
  #mm-wrap{position:relative;background:linear-gradient(160deg,rgba(245,248,255,.92) 0%,rgba(240,246,255,.88) 40%,rgba(245,248,255,.92) 100%);border-radius:18px;padding:24px 16px 32px;border:1px solid var(--border);overflow:hidden;}
  #mm-bgCanvas{position:absolute;inset:0;width:100%;height:100%;pointer-events:none;border-radius:18px;z-index:0;}
  #mm-inner{position:relative;z-index:2;}
  .mm-hdr{text-align:center;margin-bottom:28px;}
  .mm-hdr-pill{display:inline-flex;align-items:center;gap:7px;background:#fff8ed;border:1.5px solid #fcd38d;padding:5px 18px;border-radius:30px;margin-bottom:10px;font-size:11px;font-weight:700;color:#92400e;letter-spacing:.12em;text-transform:uppercase;}
  .mm-hdr h3{font-family:'Baloo 2',sans-serif;font-size:clamp(1.3rem,2.8vw,1.9rem);font-weight:800;color:#1a2e44;line-height:1.15;margin-bottom:4px;}
  .mm-hdr h3 em{font-style:normal;color:#e67e22;}
  .mm-hdr p{font-size:12px;color:#6b7280;}
  .mm{position:relative;min-height:200px;width:100%;}
  .mm svg.mm-lines{position:absolute;inset:0;width:100%;height:100%;pointer-events:none;overflow:visible;z-index:1;}
  .mm-root-node{position:absolute;left:50%;transform:translateX(-50%);top:0;z-index:10;background:linear-gradient(135deg,#ffffff,#fff8f0);backdrop-filter:blur(14px);border:2px solid #f59e0b;color:#1a2e44;border-radius:20px;padding:16px 32px;text-align:center;cursor:pointer;box-shadow:0 8px 32px rgba(245,158,11,.2),0 2px 8px rgba(0,0,0,.08);transition:transform .25s,box-shadow .25s,border-color .25s;min-width:240px;}
  .mm-root-node:hover{transform:translateX(-50%) scale(1.05);border-color:#e67e22;box-shadow:0 0 32px rgba(245,158,11,.3),0 12px 32px rgba(0,0,0,.12);}
  .mm-root-icon{font-size:24px;margin-bottom:4px;}
  .mm-root-title{font-family:'Baloo 2',sans-serif;font-weight:800;font-size:14px;line-height:1.25;color:#1a2e44;}
  .mm-root-sub{font-size:10px;opacity:.7;letter-spacing:.08em;margin-top:3px;color:#e67e22;}
  .mm-topics-row{position:absolute;left:0;right:0;display:flex;justify-content:center;gap:12px;flex-wrap:nowrap;z-index:10;}
  .mm-topic-node{border-radius:14px;padding:12px 10px 10px;text-align:center;cursor:pointer;transition:transform .22s,box-shadow .22s,opacity .22s;min-width:130px;max-width:160px;flex:1;border:2px solid transparent;backdrop-filter:blur(4px);box-shadow:0 4px 16px rgba(0,0,0,.1);}
  .mm-topic-node:hover{transform:translateY(-5px) scale(1.05);}
  .mm-topic-node.mm-active{transform:translateY(-5px) scale(1.05);}
  .mm-topic-node.mm-faded{opacity:.35;transform:scale(.95);}
  .mm-topic-icon{font-size:20px;margin-bottom:4px;}
  .mm-topic-num{font-size:9px;font-weight:700;letter-spacing:.12em;text-transform:uppercase;opacity:.7;margin-bottom:2px;}
  .mm-topic-label{font-family:'Baloo 2',sans-serif;font-weight:700;font-size:10.5px;line-height:1.3;}
  .mm-t1{background:#e8f0fe;border-color:#bfdbfe;}.mm-t1 .mm-topic-label{color:#1e40af;}.mm-t1 .mm-topic-num{color:#3b82f6;}.mm-t1.mm-active{border-color:#3b82f6;box-shadow:0 0 20px rgba(59,130,246,.25),0 6px 18px rgba(0,0,0,.1);}
  .mm-t2{background:#e8faf2;border-color:#a7f3d0;}.mm-t2 .mm-topic-label{color:#065f46;}.mm-t2 .mm-topic-num{color:#10b981;}.mm-t2.mm-active{border-color:#10b981;box-shadow:0 0 20px rgba(16,185,129,.25),0 6px 18px rgba(0,0,0,.1);}
  .mm-t3{background:#fff3e8;border-color:#fed7aa;}.mm-t3 .mm-topic-label{color:#9a3412;}.mm-t3 .mm-topic-num{color:#f97316;}.mm-t3.mm-active{border-color:#f97316;box-shadow:0 0 20px rgba(249,115,22,.25),0 6px 18px rgba(0,0,0,.1);}
  .mm-t4{background:#fde8f5;border-color:#fbcfe8;}.mm-t4 .mm-topic-label{color:#831843;}.mm-t4 .mm-topic-num{color:#ec4899;}.mm-t4.mm-active{border-color:#ec4899;box-shadow:0 0 20px rgba(236,72,153,.25),0 6px 18px rgba(0,0,0,.1);}
  .mm-t5{background:#fef9e3;border-color:#fde68a;}.mm-t5 .mm-topic-label{color:#78350f;}.mm-t5 .mm-topic-num{color:#f59e0b;}.mm-t5.mm-active{border-color:#f59e0b;box-shadow:0 0 20px rgba(245,158,11,.25),0 6px 18px rgba(0,0,0,.1);}
  .mm-subs-row{position:absolute;left:0;right:0;display:flex;justify-content:center;gap:10px;flex-wrap:wrap;z-index:10;opacity:0;pointer-events:none;transition:opacity .3s;}
  .mm-subs-row.mm-visible{opacity:1;pointer-events:all;}
  .mm-sub-node{border-radius:12px;padding:11px 13px;cursor:pointer;transition:transform .18s,box-shadow .18s;min-width:148px;max-width:185px;flex:1;background:#ffffff;border:1.5px solid #e5e7eb;box-shadow:0 3px 12px rgba(0,0,0,.08);}
  .mm-sub-node:hover{transform:translateY(-4px) scale(1.04);box-shadow:0 10px 28px rgba(0,0,0,.13);}
  .mm-sub-dot{width:7px;height:7px;border-radius:50%;display:inline-block;margin-bottom:5px;}
  .mm-sub-title{font-weight:700;font-size:11px;color:#1f2937;line-height:1.35;margin-bottom:2px;}
  .mm-sub-hint{font-size:9.5px;color:#6b7280;line-height:1.4;}
  .mm-back-btn{display:none;position:absolute;left:50%;transform:translateX(-50%);background:#ffffff;border:1.5px solid #d1d5db;border-radius:24px;padding:7px 18px;font-size:11.5px;font-weight:700;color:#374151;cursor:pointer;z-index:20;box-shadow:0 2px 8px rgba(0,0,0,.1);transition:background .18s;white-space:nowrap;align-items:center;gap:5px;}
  .mm-back-btn:hover{background:#f3f4f6;}
  .mm-back-btn.mm-show{display:flex;}
  .mm-instr{text-align:center;margin-top:10px;font-size:11.5px;color:#9ca3af;letter-spacing:.05em;animation:mm-blink 2.5s ease-in-out infinite;}
  @keyframes mm-blink{0%,100%{opacity:.5}50%{opacity:1}}
  .mm-legend{display:flex;flex-wrap:wrap;justify-content:center;gap:10px;margin-top:22px;}
  .mm-leg{display:flex;align-items:center;gap:6px;font-size:11px;color:#4b5563;font-weight:600;}
  .mm-leg-dot{width:8px;height:8px;border-radius:50%;flex-shrink:0;}
  /* Popup */
  #mm-overlay{position:fixed;inset:0;z-index:9000;background:rgba(30,46,80,.45);backdrop-filter:blur(16px);display:none;align-items:center;justify-content:center;padding:20px;}
  #mm-overlay.mm-ov-show{display:flex;animation:mm-fadeOv .22s ease;}
  @keyframes mm-fadeOv{from{opacity:0}to{opacity:1}}
  .mm-popup{background:#ffffff;border-radius:22px;max-width:500px;width:100%;box-shadow:0 24px 70px rgba(0,0,0,.18),0 0 0 1px rgba(0,0,0,.06);animation:mm-popBounce .35s cubic-bezier(.34,1.56,.64,1);overflow:hidden;}
  @keyframes mm-popBounce{from{opacity:0;transform:scale(.86) translateY(24px)}to{opacity:1;transform:none}}
  .mm-pop-bar{height:5px;}
  .mm-pop-body{padding:22px 24px 24px;}
  .mm-pop-badge{display:inline-flex;align-items:center;gap:6px;font-size:10px;font-weight:700;letter-spacing:.13em;text-transform:uppercase;padding:3px 11px;border-radius:20px;margin-bottom:10px;border:1px solid;}
  .mm-pop-title{font-family:'Baloo 2',sans-serif;font-size:1.08rem;font-weight:800;color:#111827;margin-bottom:10px;line-height:1.3;}
  .mm-pop-desc{font-size:13px;color:#374151;line-height:1.78;margin-bottom:14px;}
  .mm-pop-fact{display:flex;gap:9px;align-items:flex-start;background:#f8fafc;border-radius:10px;padding:11px 13px;font-size:12px;color:#4b5563;border-left:4px solid;margin-bottom:18px;line-height:1.6;}
  .mm-pop-fact-em{font-size:14px;flex-shrink:0;margin-top:1px;}
  .mm-pop-actions{display:flex;gap:10px;align-items:center;}
  .mm-btn-sound{display:flex;align-items:center;gap:8px;padding:10px 18px;border-radius:10px;font-size:12.5px;font-weight:700;cursor:pointer;border:none;font-family:'Baloo 2',sans-serif;color:#fff;transition:opacity .2s,transform .15s;}
  .mm-btn-sound:hover{opacity:.87;transform:scale(1.04);}
  .mm-btn-close{margin-left:auto;padding:10px 16px;border-radius:10px;background:#f3f4f6;border:1.5px solid #e5e7eb;color:#374151;font-size:12.5px;font-weight:700;cursor:pointer;font-family:'Baloo 2',sans-serif;transition:background .18s;}
  .mm-btn-close:hover{background:#e5e7eb;}
  .mm-sw{display:flex;gap:2.5px;align-items:center;height:13px;}
  .mm-sw i{display:block;width:3px;border-radius:2px;background:currentColor;height:5px;font-style:normal;}
  .mm-sw.mm-on i{animation:mm-sww .55s ease-in-out infinite;}
  .mm-sw.mm-on i:nth-child(1){animation-delay:0s}.mm-sw.mm-on i:nth-child(2){animation-delay:.1s}.mm-sw.mm-on i:nth-child(3){animation-delay:.2s}.mm-sw.mm-on i:nth-child(4){animation-delay:.13s}.mm-sw.mm-on i:nth-child(5){animation-delay:.06s}
  @keyframes mm-sww{0%,100%{height:4px}50%{height:12px}}
  @keyframes mm-dashFlow{to{stroke-dashoffset:-20}}
  @keyframes mm-fadeUp{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:none}}
  @media(max-width:700px){.mm-topics-row{gap:6px;flex-wrap:wrap;}.mm-topic-node{min-width:105px;}.mm-sub-node{min-width:136px;}}
  </style>

  <div id="mm-wrap">
    <canvas id="mm-bgCanvas"></canvas>
    <div id="mm-inner">

      <div class="mm-hdr">
        <div class="mm-hdr-pill">
          <span class="g-en">🧬 Interactive Mind Map · 5 Topics · 20 Subtopics</span>
          <span class="g-hi">🧬 इंटरेक्टिव माइंड मैप · 5 विषय · 20 उपविषय</span>
        </div>
        <h3>
          <span class="g-en">Adolescence – <em>A Stage of Growth</em> and Change</span>
          <span class="g-hi">किशोरावस्था – <em>विकास का एक चरण</em> और परिवर्तन</span>
        </h3>
        <p>
          <span class="g-en">Click the central node to open · Click a topic to explore subtopics · Click any subtopic for detailed audio explanation</span>
          <span class="g-hi">केंद्रीय नोड पर क्लिक करें · विषय पर क्लिक कर उपविषय देखें · किसी उपविषय पर क्लिक कर ऑडियो विवरण सुनें</span>
        </p>
      </div>

      <div class="mm" id="mmMap">
        <svg class="mm-lines" id="mm-lines"></svg>

        <div class="mm-root-node" id="mm-rootNode" onclick="mmToggleTopics()">
          <div class="mm-root-icon">🧬</div>
          <div class="mm-root-title">Adolescence<br>A Stage of Growth and Change</div>
          <div class="mm-root-sub" id="mm-rootSub">CLASS 7 · BIOLOGY — Click to open mind map ▾</div>
        </div>

        <div class="mm-topics-row" id="mm-topicsRow" style="top:145px;opacity:0;pointer-events:none;transition:opacity .35s;">
          <div class="mm-topic-node mm-t1" id="mm-tn1" onclick="mmSelectTopic(1)"><div class="mm-topic-icon">🧬</div><div class="mm-topic-num">Topic 1</div><div class="mm-topic-label">Adolescence &amp; Puberty</div></div>
          <div class="mm-topic-node mm-t2" id="mm-tn2" onclick="mmSelectTopic(2)"><div class="mm-topic-icon">🔬</div><div class="mm-topic-num">Topic 2</div><div class="mm-topic-label">Female Reproductive System &amp; Menstrual Cycle</div></div>
          <div class="mm-topic-node mm-t3" id="mm-tn3" onclick="mmSelectTopic(3)"><div class="mm-topic-icon">🧠</div><div class="mm-topic-num">Topic 3</div><div class="mm-topic-label">Emotional &amp; Behavioural Changes</div></div>
          <div class="mm-topic-node mm-t4" id="mm-tn4" onclick="mmSelectTopic(4)"><div class="mm-topic-icon">🥗</div><div class="mm-topic-num">Topic 4</div><div class="mm-topic-label">Nutrition, Hygiene &amp; Physical Activity</div></div>
          <div class="mm-topic-node mm-t5" id="mm-tn5" onclick="mmSelectTopic(5)"><div class="mm-topic-icon">🌐</div><div class="mm-topic-num">Topic 5</div><div class="mm-topic-label">Social Life, Online Safety &amp; Healthy Choices</div></div>
        </div>

        <div class="mm-subs-row" id="mm-subsRow" style="top:290px;"></div>

        <div class="mm-back-btn" id="mm-backBtn" onclick="mmGoBack()" style="top:270px;">← Back to Topics</div>
      </div>

      <p class="mm-instr" id="mm-instr">↑ Click the mind map node above to begin exploring</p>

      <div class="mm-legend">
        <div class="mm-leg"><div class="mm-leg-dot" style="background:#3b82f6"></div>Adolescence &amp; Puberty</div>
        <div class="mm-leg"><div class="mm-leg-dot" style="background:#10b981"></div>Female Repro. System</div>
        <div class="mm-leg"><div class="mm-leg-dot" style="background:#f97316"></div>Emotional Changes</div>
        <div class="mm-leg"><div class="mm-leg-dot" style="background:#ec4899"></div>Nutrition &amp; Hygiene</div>
        <div class="mm-leg"><div class="mm-leg-dot" style="background:#f59e0b"></div>Social &amp; Safety</div>
      </div>
    </div>
  </div>
</div>

<!-- MIND MAP POPUP OVERLAY -->
<div id="mm-overlay" onclick="mmCloseIfBg(event)">
  <div class="mm-popup">
    <div class="mm-pop-bar" id="mm-pBar"></div>
    <div class="mm-pop-body">
      <div class="mm-pop-badge" id="mm-pBadge"></div>
      <div class="mm-pop-title" id="mm-pTitle"></div>
      <div class="mm-pop-desc" id="mm-pDesc"></div>
      <div class="mm-pop-fact" id="mm-pFact">
        <span class="mm-pop-fact-em">💡</span>
        <span id="mm-pFactText"></span>
      </div>
      <div class="mm-pop-actions">
        <button class="mm-btn-sound" id="mm-btnSound" onclick="mmToggleAudio()">
          <div class="mm-sw" id="mm-sw"><i></i><i></i><i></i><i></i><i></i></div>
          <span id="mm-sLabel">🔊 Listen</span>
        </button>
        <button class="mm-btn-close" onclick="mmClosePopup()">✕ Close</button>
      </div>
    </div>
  </div>
</div>

<script>
// ======================== MIND MAP DATA ========================
const MM_TOPICS = {
  1:{color:'#3b82f6',glow:'rgba(59,130,246,.4)',dark:'rgba(59,130,246,.15)',
    badge:'Topic 1 · Adolescence & Puberty',
    subs:[
      {icon:'🌱',title:'What is Adolescence?',hint:'Ages 10–19 · Latin: adolescere',
       desc:"Adolescence is the transformative stage of human development bridging childhood and adulthood. It spans from age 10 to 19 and involves physical, emotional, and behavioural changes. The word comes from Latin 'adolescere' — meaning 'to grow up'. Growth during this stage is highly individual — not everyone changes at the same time.",
       fact:'Key Fact: Adolescence spans ages 10–19. It is the second-fastest growth phase in human life after infancy!'},
      {icon:'⚗️',title:'Puberty & Hormones',hint:'Testosterone · Estrogen · Progesterone',
       desc:'Puberty is the biological phase within adolescence when the body begins to develop and prepare for adulthood. It is controlled by hormones from the endocrine system. Testosterone (from testes) drives voice deepening, muscle growth, and facial hair in boys. Estrogen and progesterone (from ovaries) drive breast development and menstrual cycle in girls.',
       fact:'Key Concept: Hormones are chemical messengers produced by glands. They travel through the blood and trigger specific changes in target organs and tissues.'},
      {icon:'🔄',title:'Secondary Sexual Characteristics',hint:'Primary vs Secondary · Boys vs Girls',
       desc:"Secondary sexual characteristics are visible changes NOT directly involved in reproduction. Common to both: body hair, acne, height and muscle increase. Boys only: deep voice, Adam's apple, facial/chest hair. Girls only: breast development, wider hips. Primary characteristics (sperm production, menstruation) ARE directly reproductive.",
       fact:'Remember: Primary = reproduction-related (internal organs). Secondary = external visible signs of maturity NOT directly reproductive.'},
      {icon:"🗣️",title:"Voice Change & Adam's Apple",hint:'Larynx growth · Temporary voice cracks',
       desc:"The larynx (voice box) grows significantly during puberty, especially in boys, causing the voice to deepen. In boys the growing larynx creates a visible bump called the Adam's Apple. Voice cracks are completely normal and temporary. Girls also experience slight voice deepening due to slower larynx growth.",
       fact:'Everyone has a larynx — it just becomes more prominent in boys because testosterone causes much more rapid growth of the voice box.'},
      {icon:'🫧',title:'Acne & Skin Changes',hint:'Sebaceous glands · Affects 85% of teens',
       desc:'About 85% of teenagers experience acne. Hormones activate the sebaceous (oil) glands in the skin to produce more oil (sebum). When this clogs skin pores, pimples form. Helpful habits: wash face twice daily, stay hydrated, eat fruits. Acne is caused by hormones, not dirt — temporary and completely natural.',
       fact:'Science Fact: Acne is caused by hormonal changes that increase oil production — NOT by eating oily food or being unclean. It affects nearly 85% of all teenagers!'},
    ]
  },
  2:{color:'#10b981',glow:'rgba(16,185,129,.4)',dark:'rgba(16,185,129,.15)',
    badge:'Topic 2 · Female Reproductive System & Menstrual Cycle',
    subs:[
      {icon:'🫀',title:'Ovaries, Fallopian Tubes, Uterus, Vagina',hint:'Organs and their functions',
       desc:'Four key organs: Ovaries (2) store and release eggs (ova) and produce estrogen and progesterone. Fallopian tubes (2) carry the egg to the uterus — fertilisation occurs HERE. The uterus is where a baby develops over 9 months. The vagina is the birth canal and pathway for menstrual flow.',
       fact:'Amazing Fact: Girls are born with ALL the eggs they will ever have — about 1 to 2 million! By puberty only around 3–4 lakh remain.'},
      {icon:'🔁',title:'Menstrual Cycle: 4 Phases over 28 Days',hint:'Follicular · Ovulation · Luteal · Menstruation',
       desc:'The menstrual cycle lasts ~28 days. Day 1–13 Follicular: egg matures, uterine lining thickens. Day 14 Ovulation: mature egg released — peak fertility. Day 15–28 Luteal: lining thickens further. Day 1–5 Menstruation: if no fertilisation, uterine lining sheds through the vagina. Regulated by estrogen and progesterone.',
       fact:'Science Insight: Ovulation occurs on approximately Day 14. The released egg survives only 12–24 hours without fertilisation.'},
      {icon:'🧴',title:'Menstrual Hygiene & Myth-Busting',hint:'Change pad 4–6 hrs · Bathing = safe',
       desc:'Change sanitary pads every 4–6 hours even with light flow to prevent bacterial infection and rashes. Bathing during menstruation is completely safe and important. Menstrual blood is NOT impure — it is normal shedding of the uterine lining. Girls can continue ALL normal activities during menstruation.',
       fact:'Eco Fact: Biodegradable pads decompose in 6 months. Conventional plastic-backed pads take 500 to 800 years to decompose!'},
      {icon:'⚗️',title:'Role of Estrogen & Progesterone',hint:'Hormonal regulation of the cycle',
       desc:'Estrogen and progesterone are the two primary female sex hormones produced by the ovaries. Estrogen drives egg maturation and uterine lining growth. Progesterone prepares and maintains the uterine lining for possible pregnancy. Together they regulate the entire 28-day menstrual cycle.',
       fact:'Key Concept: If fertilisation does NOT occur, progesterone levels drop sharply, signalling the uterine lining to shed — this triggers menstruation.'},
    ]
  },
  3:{color:'#f97316',glow:'rgba(249,115,22,.4)',dark:'rgba(249,115,22,.15)',
    badge:'Topic 3 · Emotional & Behavioural Changes',
    subs:[
      {icon:'🧠',title:'Amygdala vs Prefrontal Cortex',hint:'Emotional vs logical brain centres',
       desc:'The amygdala (emotional centre) develops faster than the prefrontal cortex (logical decision-making centre) during adolescence. This is why teens feel emotions very intensely before they can think through a calm response — it is biology, not a flaw! The prefrontal cortex only fully matures around age 25.',
       fact:'Brain Fact: The emotional brain (amygdala) matures faster than the logical brain (prefrontal cortex). Strong feelings are BIOLOGY, not weakness!'},
      {icon:'⛓️',title:'Emotion → Decision → Behaviour Chain',hint:'Self-awareness · Pause and respond wisely',
       desc:'Emotions shape actions through a chain: Emotion → Decision → Behaviour. Example 1: Feeling angry → choosing to yell → argument. Example 2: Feeling nervous → asking for help → problem solved. Understanding this chain helps pause and choose a better response instead of reacting impulsively.',
       fact:'Self-Awareness Tip: Journal daily — "I feel ______ when ______, and I manage it by ______." This builds emotional maturity over time.'},
      {icon:'🏃',title:'Healthy Coping Strategies',hint:'Exercise · Art · Journaling · Yoga',
       desc:'Healthy strategies for managing strong emotions: Physical activity (sports, dance, cycling) releases endorphins — natural mood-boosting chemicals. Creative expression (art, music, writing) provides a safe outlet. Journaling builds self-awareness. Yoga and deep breathing calm the nervous system. Talking to a trusted adult provides perspective.',
       fact:'Endorphin Effect: Exercise causes the brain to release endorphins — natural "happy chemicals." The mood boost after exercise can last for several hours!'},
      {icon:'💭',title:'Common Emotional Changes',hint:'Mood swings, anxiety, irritation — all normal',
       desc:'Common emotional experiences: Irritation, Anxiety, Excitement, Sadness, Mood swings. Example: feeling happy one moment, upset the next on the same day. All of these are completely normal effects of hormonal changes on the developing adolescent brain. They do not mean something is wrong.',
       fact:'Reminder: Mood swings are a completely normal effect of hormonal fluctuations — NOT a sign that something is wrong with you.'},
    ]
  },
  4:{color:'#ec4899',glow:'rgba(236,72,153,.4)',dark:'rgba(236,72,153,.15)',
    badge:'Topic 4 · Nutrition, Hygiene & Physical Activity',
    subs:[
      {icon:'💪',title:'Key Nutrients: Proteins, Calcium, Iron, Vitamins',hint:'Second fastest growth phase in life',
       desc:'Adolescence is the second-fastest growth phase — only infancy is faster. Essential: Proteins (milk, dal, eggs) build muscles. Calcium (milk, curd, ragi) strengthens bones — 90% of peak bone mass builds by age 18. Iron (spinach, jaggery, dates) produces haemoglobin, prevents anaemia. Vitamins A (eyes), D (bones), C (immunity).',
       fact:'Bone Fact: About 90% of peak bone mass is built by age 18. Getting enough calcium during adolescence is a lifelong investment in bone health!'},
      {icon:'🧼',title:'Personal Hygiene Habits',hint:'Bathe · Brush twice · Wash face · Trim nails',
       desc:'Sweat and oil glands become more active during adolescence due to hormones. Daily habits: Bathe daily (removes sweat and bacteria). Brush teeth twice (prevents cavities). Wash face regularly (reduces acne). Wash hands before meals and after toilet (stops bacteria). Trim fingernails (prevents infection). Good hygiene builds self-confidence.',
       fact:'Self-Confidence Fact: Good personal hygiene is not just about health — it directly builds self-confidence and makes a positive lasting impression.'},
      {icon:'🚴',title:'Physical Activity & Exercise Benefits',hint:'Endorphins · Stronger bones · 30 min/day',
       desc:"Exercise releases endorphins — the body's natural mood-boosting chemicals. Regular activity strengthens bones and muscles, improves sleep quality, sharpens concentration, and reduces stress. Activities: dancing, skipping, football, cycling, yoga, swimming. Even a 30-minute walk daily improves brain function and academic performance.",
       fact:'Exercise Fact: Just 30 minutes of moderate exercise releases endorphins that improve mood for several hours. Exercise is a free, natural, powerful mood booster!'},
      {icon:'⚠️',title:'Say NO to Harmful Substances',hint:'Tobacco · Alcohol · Drugs · Helpline 14446',
       desc:'Tobacco, gutka, alcohol, and drugs severely damage the adolescent body and brain. Gutka/tobacco: mouth cancer, tooth loss. Cigarettes: lung damage, heart disease. Alcohol: liver damage, memory loss. Drugs: brain/organ damage, rapid addiction. The developing brain makes one attempt potentially addictive. Saying NO is STRENGTH.',
       fact:'Government Support: Nasha Mukt Bharat Abhiyaan. National De-addiction Helpline: 14446 — free, confidential, available 24 hours a day.'},
    ]
  },
  5:{color:'#f59e0b',glow:'rgba(245,158,11,.4)',dark:'rgba(245,158,11,.15)',
    badge:'Topic 5 · Social Life, Online Safety & Healthy Choices',
    subs:[
      {icon:'🤝',title:'Social Conduct & Respectful Relationships',hint:'Empathy · Trust · Avoid comparisons',
       desc:'Adolescence brings growing social awareness. A balanced social life means being kind, respectful, and responsible in person and online. Show empathy. Build trust through honesty. Avoid comparing yourself to others — everyone grows at their own unique pace. Support peers who are struggling emotionally.',
       fact:'Research Insight: Adolescents with at least one trusted adult in their life have significantly better mental health outcomes throughout their teenage years.'},
      {icon:'📱',title:'Responsible Social Media Use',hint:'Think before posting · Digital footprint',
       desc:"Social media can be a great tool but carries real risks. Think before you post — once online it is very hard to take back. Ask permission before tagging others' photos. Avoid oversharing personal information. The same respect required face-to-face applies online. Your digital footprint can follow you for many years.",
       fact:'Digital Footprint: Everything you post online creates a permanent digital record. Future employers and universities may be able to see your online history!'},
      {icon:'🛡️',title:'Cyberbullying: Spot It, Stop It',hint:'Screenshot · Block · Tell trusted adult',
       desc:"Cyberbullying uses digital technology to hurt, tease, threaten or humiliate someone — just as harmful as physical bullying. If it happens: (1) Do NOT retaliate — take a screenshot as evidence. (2) Block the person. (3) Tell a trusted adult — parent, teacher, or counsellor. It is NOT your fault. You are NOT alone.",
       fact:"Important: Cyberbullying is NEVER the victim's fault. Reporting it to a trusted adult or school counsellor is always the right and brave step."},
      {icon:'🚫',title:'Avoiding Harmful Substances',hint:'Say NO = strength · Helpline 14446',
       desc:'Tobacco, gutka, alcohol and drugs severely damage the adolescent brain and body. The still-developing prefrontal cortex makes adolescents especially vulnerable to addiction from even one attempt. Effects include cancer, liver damage, memory loss, and severe addiction. Saying NO to peer pressure is a sign of real strength and self-respect.',
       fact:"Nasha Mukt Bharat Abhiyaan: India's national drug-prevention campaign. National De-addiction Helpline: 14446 — free, confidential, 24 hours a day."},
    ]
  },
};

// ======================== MIND MAP STATE ========================
let mmTopicsOpen=false,mmActiveTopic=null,mmSpeaking=false,mmCurrentSub=null;

function mmSetH(h){document.getElementById('mmMap').style.minHeight=h+'px';}

function mmToggleTopics(){
  if(mmTopicsOpen){
    if(mmActiveTopic){mmHideSubs(()=>mmCollapse());return;}
    mmCollapse();return;
  }
  mmTopicsOpen=true;
  const row=document.getElementById('mm-topicsRow');
  row.style.opacity='1';row.style.pointerEvents='all';
  mmSetH(300);
  mmDrawLines('root');
  document.getElementById('mm-rootSub').textContent='CLASS 7 · BIOLOGY — Select a topic node ▾';
  document.getElementById('mm-instr').textContent='↑ Click any topic node to reveal its subtopics in the mind map';
}
function mmCollapse(){
  mmTopicsOpen=false;mmActiveTopic=null;
  const row=document.getElementById('mm-topicsRow');
  row.style.opacity='0';row.style.pointerEvents='none';
  document.querySelectorAll('.mm-topic-node').forEach(n=>n.classList.remove('mm-active','mm-faded'));
  mmClearLines();mmSetH(200);
  document.getElementById('mm-rootSub').textContent='CLASS 7 · BIOLOGY — Click to open mind map ▾';
  document.getElementById('mm-instr').textContent='↑ Click the mind map node above to begin exploring';
}
function mmSelectTopic(tid){
  if(mmActiveTopic===tid){mmHideSubs();return;}
  mmActiveTopic=tid;
  document.querySelectorAll('.mm-topic-node').forEach(n=>{
    const id=parseInt(n.id.replace('mm-tn',''));
    n.classList.toggle('mm-active',id===tid);
    n.classList.toggle('mm-faded',id!==tid);
  });
  const t=MM_TOPICS[tid];
  const row=document.getElementById('mm-subsRow');
  row.innerHTML='';
  t.subs.forEach((s,i)=>{
    const d=document.createElement('div');
    d.className='mm-sub-node';
    d.style.cssText=`border-left:4px solid ${t.color};animation:mm-fadeUp .28s ${i*.07}s both`;
    d.innerHTML=`<div><span class="mm-sub-dot" style="background:${t.color}"></span></div>
      <div class="mm-sub-title">${s.icon} ${s.title}</div>
      <div class="mm-sub-hint">${s.hint}</div>`;
    d.addEventListener('click',()=>mmOpenPopup(tid,i));
    d.addEventListener('mouseenter',()=>{d.style.boxShadow=`0 10px 30px rgba(0,0,0,.15),0 0 18px ${t.glow}`;});
    d.addEventListener('mouseleave',()=>{d.style.boxShadow='0 3px 12px rgba(0,0,0,.08)';});
    row.appendChild(d);
  });
  row.classList.add('mm-visible');
  document.getElementById('mm-backBtn').classList.add('mm-show');
  mmSetH(560);
  mmDrawLines('topic',tid);
  document.getElementById('mm-instr').textContent='Click any subtopic node for a detailed explanation with audio narration';
}
function mmHideSubs(cb){
  mmActiveTopic=null;
  const row=document.getElementById('mm-subsRow');
  row.classList.remove('mm-visible');
  setTimeout(()=>{row.innerHTML='';},320);
  document.getElementById('mm-backBtn').classList.remove('mm-show');
  document.querySelectorAll('.mm-topic-node').forEach(n=>n.classList.remove('mm-active','mm-faded'));
  mmSetH(300);
  mmDrawLines('root');
  document.getElementById('mm-instr').textContent='↑ Click any topic node to reveal its subtopics in the mind map';
  if(cb)setTimeout(cb,50);
}
function mmGoBack(){mmHideSubs();}

// SVG Lines
function mmClearLines(){document.getElementById('mm-lines').innerHTML='';}
function mmDrawLines(stage,tid){
  const svg=document.getElementById('mm-lines');
  svg.innerHTML='';
  const mm=document.getElementById('mmMap');
  const mmR=mm.getBoundingClientRect();
  if(stage==='root'){
    const root=document.getElementById('mm-rootNode');
    const rR=root.getBoundingClientRect();
    const rx=(rR.left+rR.right)/2-mmR.left,ry=rR.bottom-mmR.top;
    document.querySelectorAll('.mm-topic-node').forEach(node=>{
      const nR=node.getBoundingClientRect();
      const nx=(nR.left+nR.right)/2-mmR.left,ny=nR.top-mmR.top;
      mmDrawCurve(svg,rx,ry,nx,ny,'rgba(100,120,160,.22)',1.2,false);
    });
  }
  if(stage==='topic'&&tid){
    const root=document.getElementById('mm-rootNode');
    const rR=root.getBoundingClientRect();
    const rx=(rR.left+rR.right)/2-mmR.left,ry=rR.bottom-mmR.top;
    const tn=document.getElementById('mm-tn'+tid);
    const tR=tn.getBoundingClientRect();
    const tx=(tR.left+tR.right)/2-mmR.left,ty1=tR.top-mmR.top,ty2=tR.bottom-mmR.top;
    const color=MM_TOPICS[tid].color;
    mmDrawCurve(svg,rx,ry,tx,ty1,color,2.5,true);
    document.querySelectorAll('#mm-subsRow .mm-sub-node').forEach(sub=>{
      const sR=sub.getBoundingClientRect();
      const sx=(sR.left+sR.right)/2-mmR.left,sy=sR.top-mmR.top;
      mmDrawCurve(svg,tx,ty2,sx,sy,color,1.6,false);
    });
    document.querySelectorAll('.mm-topic-node').forEach(node=>{
      const id=parseInt(node.id.replace('mm-tn',''));
      if(id===tid)return;
      const nR=node.getBoundingClientRect();
      const nx=(nR.left+nR.right)/2-mmR.left,ny=nR.top-mmR.top;
      mmDrawCurve(svg,rx,ry,nx,ny,'rgba(100,120,160,.15)',1,false);
    });
  }
}
function mmDrawCurve(svg,x1,y1,x2,y2,color,width,animated){
  const mid=(y1+y2)/2;
  const p=document.createElementNS('http://www.w3.org/2000/svg','path');
  p.setAttribute('d',`M${x1},${y1} C${x1},${mid} ${x2},${mid} ${x2},${y2}`);
  p.setAttribute('fill','none');p.setAttribute('stroke',color);p.setAttribute('stroke-width',width);p.setAttribute('stroke-linecap','round');
  if(animated){p.setAttribute('stroke-dasharray','7 4');p.style.animation='mm-dashFlow .65s linear infinite';}
  svg.appendChild(p);
}
window.addEventListener('resize',()=>{
  if(!mmTopicsOpen)return;
  if(mmActiveTopic)mmDrawLines('topic',mmActiveTopic);
  else mmDrawLines('root');
});

// Popup
function mmOpenPopup(tid,si){
  mmStopAudio();
  const t=MM_TOPICS[tid],s=t.subs[si];
  mmCurrentSub={t,s};
  document.getElementById('mm-pBar').style.background=`linear-gradient(90deg,${t.color},${t.color}55)`;
  const badge=document.getElementById('mm-pBadge');
  badge.textContent=t.badge;badge.style.background=t.dark;badge.style.color=t.color;badge.style.borderColor=t.color+'44';
  document.getElementById('mm-pTitle').textContent=`${s.icon} ${s.title}`;
  document.getElementById('mm-pDesc').textContent=s.desc;
  document.getElementById('mm-pFact').style.borderLeftColor=t.color;
  document.getElementById('mm-pFactText').textContent=s.fact;
  const btn=document.getElementById('mm-btnSound');
  btn.style.background=t.color;btn.style.color='#fff';
  document.getElementById('mm-sLabel').textContent='🔊 Listen';
  document.getElementById('mm-sw').classList.remove('mm-on');
  document.getElementById('mm-overlay').classList.add('mm-ov-show');
}
function mmClosePopup(){mmStopAudio();document.getElementById('mm-overlay').classList.remove('mm-ov-show');}
function mmCloseIfBg(e){if(e.target===document.getElementById('mm-overlay'))mmClosePopup();}
document.addEventListener('keydown',e=>{if(e.key==='Escape')mmClosePopup();});

// Audio
function mmToggleAudio(){mmSpeaking?mmStopAudio():mmStartAudio();}
function mmStartAudio(){
  if(!mmCurrentSub||!window.speechSynthesis)return;
  mmStopAudio();
  const {s}=mmCurrentSub;
  const u=new SpeechSynthesisUtterance(`${s.title}. ${s.desc} Key point: ${s.fact}`);
  u.rate=0.88;u.pitch=1;u.lang='en-IN';
  u.onstart=()=>{mmSpeaking=true;document.getElementById('mm-sLabel').textContent='⏹ Stop';document.getElementById('mm-sw').classList.add('mm-on');};
  u.onend=u.onerror=()=>{mmSpeaking=false;document.getElementById('mm-sLabel').textContent='🔊 Listen';document.getElementById('mm-sw').classList.remove('mm-on');};
  window.speechSynthesis.speak(u);
}
function mmStopAudio(){window.speechSynthesis&&window.speechSynthesis.cancel();mmSpeaking=false;document.getElementById('mm-sLabel').textContent='🔊 Listen';document.getElementById('mm-sw').classList.remove('mm-on');}

// Background canvas for mind map
(function(){
  const canvas=document.getElementById('mm-bgCanvas');
  if(!canvas)return;
  const ctx=canvas.getContext('2d');
  const wrap=document.getElementById('mm-wrap');
  let W,H,t=0;
  function resize(){W=canvas.width=wrap.offsetWidth;H=canvas.height=wrap.offsetHeight;}
  resize();
  window.addEventListener('resize',resize);
  const dots=[];
  for(let i=0;i<28;i++){dots.push({x:Math.random()*1400,y:Math.random()*900,r:1.5+Math.random()*2.5,vx:(Math.random()-.5)*.35,vy:-.12-Math.random()*.2,a:.06+Math.random()*.14,c:['#3b82f6','#10b981','#f97316','#ec4899','#f59e0b'][Math.floor(Math.random()*5)]});}
  function draw(){
    ctx.clearRect(0,0,W,H);
    // soft gradient blobs
    [{xf:.15,yf:.2,r:280,c:'rgba(59,130,246,.05)'},{xf:.8,yf:.15,r:240,c:'rgba(16,185,129,.04)'},{xf:.5,yf:.75,r:300,c:'rgba(245,158,11,.04)'}].forEach(b=>{
      const bx=b.xf*W+Math.sin(t*.0005)*60,by=b.yf*H+Math.cos(t*.0004)*40;
      const g=ctx.createRadialGradient(bx,by,0,bx,by,b.r);
      g.addColorStop(0,b.c);g.addColorStop(1,'rgba(0,0,0,0)');
      ctx.beginPath();ctx.arc(bx,by,b.r,0,Math.PI*2);ctx.fillStyle=g;ctx.fill();
    });
    // floating dots
    dots.forEach(d=>{
      d.x+=d.vx;d.y+=d.vy;
      if(d.y<-20){d.y=H+10;d.x=Math.random()*W;}
      if(d.x<-10||d.x>W+10)d.x=Math.random()*W;
      ctx.beginPath();ctx.arc(d.x,d.y,d.r,0,Math.PI*2);
      ctx.fillStyle=d.c;ctx.globalAlpha=d.a*(0.7+Math.sin(t*.02+d.x)*.3);ctx.fill();ctx.globalAlpha=1;
    });
    t++;requestAnimationFrame(draw);
  }
  draw();
})();

mmSetH(200);
</script>


<!-- ===================== P10: GAMES ===================== -->
<div id="p10" class="panel">
  <h2 class="panel-title">
    <span class="g-en">🕹️ Games</span>
    <span class="g-hi">🕹️ खेल</span>
  </h2>

  <!-- Games tab switcher -->
  <div style="display:flex;gap:10px;margin-bottom:20px;flex-wrap:wrap;" id="games-tabs">
    <button class="games-tab-btn active" id="gtab1" onclick="switchGameTab(1)" style="flex:1;min-width:160px;padding:12px 18px;border-radius:30px;border:2px solid transparent;cursor:pointer;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:0.9rem;background:linear-gradient(135deg,#7B3FB5,#C25B7A);color:#fff;box-shadow:0 4px 16px rgba(123,63,181,0.30);transition:all 0.25s;">
      🏥 Gynaecologist Clinic
    </button>
    <button class="games-tab-btn" id="gtab2" onclick="switchGameTab(2)" style="flex:1;min-width:160px;padding:12px 18px;border-radius:30px;border:2px solid rgba(46,125,50,0.3);cursor:pointer;font-family:'Baloo 2',sans-serif;font-weight:800;font-size:0.9rem;background:rgba(46,125,50,0.07);color:#2E7D32;transition:all 0.25s;">
      🥗 Nutrition Crossword
    </button>
  </div>

  <!-- Game 1: Gynaecologist Clinic -->
  <div id="gpanel1" class="game-panel" style="display:block;">
    <div style="background:linear-gradient(135deg,rgba(123,63,181,0.09),rgba(194,91,122,0.07));border:1px solid rgba(123,63,181,0.18);border-radius:18px;padding:14px 18px;margin-bottom:14px;display:flex;align-items:center;gap:12px;">
      <span style="font-size:1.7rem">🏥</span>
      <div>
        <div style="font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem;color:#5B2D8E;">The Gynaecologist's Clinic</div>
        <div style="font-size:0.82rem;color:#7F5FAF;margin-top:2px;">Menstrual Cycle Simulation Game — Drag &amp; place cards in the right phase!</div>
      </div>
    </div>
    <div style="border-radius:18px;overflow:hidden;border:2px solid rgba(123,63,181,0.25);box-shadow:0 6px 28px rgba(123,63,181,0.13);">
      <iframe id="game1-frame" src="data:text/html;base64,PCFET0NUWVBFIGh0bWw+CjxodG1sIGxhbmc9ImVuIj4KPGhlYWQ+CjxtZXRhIGNoYXJzZXQ9IlVURi04Ij4KPG1ldGEgbmFtZT0idmlld3BvcnQiIGNvbnRlbnQ9IndpZHRoPWRldmljZS13aWR0aCwgaW5pdGlhbC1zY2FsZT0xLjAiPgo8dGl0bGU+VGhlIEd5bmFlY29sb2dpc3QncyBDbGluaWMg4oCUIE1lbnN0cnVhbCBDeWNsZSBHYW1lPC90aXRsZT4KPGxpbmsgaHJlZj0iaHR0cHM6Ly9mb250cy5nb29nbGVhcGlzLmNvbS9jc3MyP2ZhbWlseT1Mb3JhOml0YWwsd2dodEAwLDQwMDswLDYwMDswLDcwMDsxLDQwMCZmYW1pbHk9RE0rU2Fuczp3Z2h0QDMwMDs0MDA7NTAwOzYwMCZmYW1pbHk9RE0rTW9ubzp3Z2h0QDQwMDs1MDAmZGlzcGxheT1zd2FwIiByZWw9InN0eWxlc2hlZXQiPgo8c3R5bGU+Cjpyb290IHsKICAtLXB1cnBsZTogICAgICM1QjJEOEU7CiAgLS12aW9sZXQ6ICAgICAjN0IzRkI1OwogIC0tbGF2ZW5kZXI6ICAgI0Q5QzZGMDsKICAtLXBhbGUtbGF2OiAgICNGM0VFRjk7CiAgLS1yb3NlOiAgICAgICAjQzIxODVCOwogIC0tcm9zZS1saWdodDogI0ZDRTRFQzsKICAtLXNsYXRlOiAgICAgICMyQzNFNTA7CiAgLS1ncmF5OiAgICAgICAjN0Y4QzhEOwogIC0td2hpdGU6ICAgICAgI0ZFRkVGRTsKICAtLWNyZWFtOiAgICAgICNGREY4RkY7CgogIC0tcGhhc2UtcGluazogICAjRkNFNEVDOwogIC0tcGhhc2UtYmx1ZTogICAjRTNGMkZEOwogIC0tcGhhc2UtZ3JlZW46ICAjRThGNUU5OwogIC0tcGhhc2UteWVsbG93OiAjRkZGOEUxOwoKICAtLXBoYXNlLXBpbmstZGs6ICAgI0U5MUU2MzsKICAtLXBoYXNlLWJsdWUtZGs6ICAgIzE1NjVDMDsKICAtLXBoYXNlLWdyZWVuLWRrOiAgIzJFN0QzMjsKICAtLXBoYXNlLXllbGxvdy1kazogI0Y1N0YxNzsKCiAgLS1zaGFkb3ctc206IDAgMnB4IDhweCByZ2JhKDkxLDQ1LDE0MiwwLjEyKTsKICAtLXNoYWRvdy1tZDogMCA2cHggMjRweCByZ2JhKDkxLDQ1LDE0MiwwLjE4KTsKICAtLXNoYWRvdy1sZzogMCAxNnB4IDQ4cHggcmdiYSg5MSw0NSwxNDIsMC4yMik7CgogIC0tdHJhbnNpdGlvbjogMC4zNXMgY3ViaWMtYmV6aWVyKDAuNCwwLDAuMiwxKTsKfQoKKiwgKjo6YmVmb3JlLCAqOjphZnRlciB7IGJveC1zaXppbmc6IGJvcmRlci1ib3g7IG1hcmdpbjogMDsgcGFkZGluZzogMDsgfQoKYm9keSB7CiAgZm9udC1mYW1pbHk6ICdETSBTYW5zJywgc2Fucy1zZXJpZjsKICBiYWNrZ3JvdW5kOiB2YXIoLS1jcmVhbSk7CiAgY29sb3I6IHZhcigtLXNsYXRlKTsKICBtaW4taGVpZ2h0OiAxMDB2aDsKICBvdmVyZmxvdy14OiBoaWRkZW47Cn0KCi8qIOKUgOKUgCBCQUNLR1JPVU5EUyDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KLmJnLXBhdHRlcm4gewogIHBvc2l0aW9uOiBmaXhlZDsgaW5zZXQ6IDA7IHotaW5kZXg6IDA7IHBvaW50ZXItZXZlbnRzOiBub25lOwogIGJhY2tncm91bmQ6CiAgICByYWRpYWwtZ3JhZGllbnQoZWxsaXBzZSA2MCUgNDAlIGF0IDE1JSAyMCUsIHJnYmEoMjE3LDE5OCwyNDAsMC4zNSkgMCUsIHRyYW5zcGFyZW50IDYwJSksCiAgICByYWRpYWwtZ3JhZGllbnQoZWxsaXBzZSA1MCUgNTAlIGF0IDg1JSA3NSUsIHJnYmEoMjUyLDIyOCwyMzYsMC4zKSAwJSwgdHJhbnNwYXJlbnQgNjAlKSwKICAgIHJhZGlhbC1ncmFkaWVudChlbGxpcHNlIDQwJSA2MCUgYXQgNTAlIDUwJSwgcmdiYSgyMjcsMjQyLDI1MywwLjIpIDAlLCB0cmFuc3BhcmVudCA3MCUpOwp9CgovKiDilIDilIAgU0NSRUVOUyDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KLnNjcmVlbiB7IGRpc3BsYXk6IG5vbmU7IG1pbi1oZWlnaHQ6IDEwMHZoOyBwb3NpdGlvbjogcmVsYXRpdmU7IHotaW5kZXg6IDE7IH0KLnNjcmVlbi5hY3RpdmUgeyBkaXNwbGF5OiBmbGV4OyBmbGV4LWRpcmVjdGlvbjogY29sdW1uOyB9CgovKiDilIDilIAgVElUTEUgU0NSRUVOIOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgCAqLwojc2NyZWVuLXRpdGxlIHsKICBhbGlnbi1pdGVtczogY2VudGVyOyBqdXN0aWZ5LWNvbnRlbnQ6IGNlbnRlcjsKICBwYWRkaW5nOiA0MHB4IDI0cHg7IHRleHQtYWxpZ246IGNlbnRlcjsKfQoudGl0bGUtY2FyZCB7CiAgYmFja2dyb3VuZDogd2hpdGU7CiAgYm9yZGVyLXJhZGl1czogMzJweDsKICBwYWRkaW5nOiA1NnB4IDQ4cHggNDhweDsKICBtYXgtd2lkdGg6IDYwMHB4OwogIHdpZHRoOiAxMDAlOwogIGJveC1zaGFkb3c6IHZhcigtLXNoYWRvdy1sZyk7CiAgYm9yZGVyOiAxcHggc29saWQgcmdiYSgyMTcsMTk4LDI0MCwwLjYpOwogIGFuaW1hdGlvbjogZmxvYXRJbiAwLjhzIGN1YmljLWJlemllcigwLjIyLDEsMC4zNiwxKSBmb3J3YXJkczsKfQpAa2V5ZnJhbWVzIGZsb2F0SW4gewogIGZyb20geyBvcGFjaXR5OiAwOyB0cmFuc2Zvcm06IHRyYW5zbGF0ZVkoMzJweCk7IH0KICB0byAgIHsgb3BhY2l0eTogMTsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKDApOyB9Cn0KLmNsaW5pYy1pY29uIHsKICBmb250LXNpemU6IDcycHg7IGxpbmUtaGVpZ2h0OiAxOyBtYXJnaW4tYm90dG9tOiAyMHB4OwogIGFuaW1hdGlvbjogcHVsc2UgM3MgZWFzZS1pbi1vdXQgaW5maW5pdGU7Cn0KQGtleWZyYW1lcyBwdWxzZSB7CiAgMCUsIDEwMCUgeyB0cmFuc2Zvcm06IHNjYWxlKDEpOyB9CiAgNTAlIHsgdHJhbnNmb3JtOiBzY2FsZSgxLjA2KTsgfQp9Ci50aXRsZS1iYWRnZSB7CiAgZGlzcGxheTogaW5saW5lLWJsb2NrOwogIGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsKICBjb2xvcjogdmFyKC0tdmlvbGV0KTsKICBmb250LXNpemU6IDExcHg7IGZvbnQtd2VpZ2h0OiA2MDA7IGxldHRlci1zcGFjaW5nOiAycHg7IHRleHQtdHJhbnNmb3JtOiB1cHBlcmNhc2U7CiAgcGFkZGluZzogNHB4IDE0cHg7IGJvcmRlci1yYWRpdXM6IDIwcHg7IG1hcmdpbi1ib3R0b206IDE2cHg7CiAgYm9yZGVyOiAxcHggc29saWQgdmFyKC0tbGF2ZW5kZXIpOwp9Ci50aXRsZS1tYWluIHsKICBmb250LWZhbWlseTogJ0xvcmEnLCBzZXJpZjsKICBmb250LXNpemU6IGNsYW1wKDI4cHgsIDV2dywgNDBweCk7CiAgZm9udC13ZWlnaHQ6IDcwMDsgY29sb3I6IHZhcigtLXB1cnBsZSk7CiAgbGluZS1oZWlnaHQ6IDEuMjsgbWFyZ2luLWJvdHRvbTogOHB4Owp9Ci50aXRsZS1zdWIgewogIGZvbnQtc2l6ZTogMTVweDsgY29sb3I6IHZhcigtLWdyYXkpOwogIGZvbnQtZmFtaWx5OiAnRE0gU2FucycsIHNhbnMtc2VyaWY7IGZvbnQtd2VpZ2h0OiA0MDA7CiAgbWFyZ2luLWJvdHRvbTogMzJweDsgbGluZS1oZWlnaHQ6IDEuNjsKfQoucGhhc2UtcHJldmlldyB7CiAgZGlzcGxheTogZ3JpZDsgZ3JpZC10ZW1wbGF0ZS1jb2x1bW5zOiByZXBlYXQoNCwxZnIpOyBnYXA6IDEwcHg7CiAgbWFyZ2luLWJvdHRvbTogMzJweDsKfQoucGhhc2UtY2hpcCB7CiAgYm9yZGVyLXJhZGl1czogMTJweDsgcGFkZGluZzogMTBweCA2cHg7IGZvbnQtc2l6ZTogMTFweDsgZm9udC13ZWlnaHQ6IDYwMDsKICB0ZXh0LWFsaWduOiBjZW50ZXI7IGxpbmUtaGVpZ2h0OiAxLjM7Cn0KLnBoYXNlLWNoaXAucDEgeyBiYWNrZ3JvdW5kOiB2YXIoLS1waGFzZS1waW5rKTsgICBjb2xvcjogdmFyKC0tcGhhc2UtcGluay1kayk7IH0KLnBoYXNlLWNoaXAucDIgeyBiYWNrZ3JvdW5kOiB2YXIoLS1waGFzZS1ibHVlKTsgICBjb2xvcjogdmFyKC0tcGhhc2UtYmx1ZS1kayk7IH0KLnBoYXNlLWNoaXAucDMgeyBiYWNrZ3JvdW5kOiB2YXIoLS1waGFzZS1ncmVlbik7ICBjb2xvcjogdmFyKC0tcGhhc2UtZ3JlZW4tZGspOyB9Ci5waGFzZS1jaGlwLnA0IHsgYmFja2dyb3VuZDogdmFyKC0tcGhhc2UteWVsbG93KTsgY29sb3I6IHZhcigtLXBoYXNlLXllbGxvdy1kayk7IH0KLnBoYXNlLWNoaXAgLmNoaXAtZW1vamkgeyBmb250LXNpemU6IDIwcHg7IGRpc3BsYXk6IGJsb2NrOyBtYXJnaW4tYm90dG9tOiA0cHg7IH0KCi5idG4tcHJpbWFyeSB7CiAgZGlzcGxheTogYmxvY2s7IHdpZHRoOiAxMDAlOwogIGJhY2tncm91bmQ6IGxpbmVhci1ncmFkaWVudCgxMzVkZWcsIHZhcigtLXB1cnBsZSksIHZhcigtLXZpb2xldCkpOwogIGNvbG9yOiB3aGl0ZTsgYm9yZGVyOiBub25lOyBib3JkZXItcmFkaXVzOiAxNnB4OwogIHBhZGRpbmc6IDE2cHggMzJweDsgZm9udC1zaXplOiAxNnB4OyBmb250LXdlaWdodDogNjAwOwogIGZvbnQtZmFtaWx5OiAnRE0gU2FucycsIHNhbnMtc2VyaWY7IGN1cnNvcjogcG9pbnRlcjsKICBib3gtc2hhZG93OiAwIDRweCAxNnB4IHJnYmEoOTEsNDUsMTQyLDAuMzUpOwogIHRyYW5zaXRpb246IHZhcigtLXRyYW5zaXRpb24pOwogIGxldHRlci1zcGFjaW5nOiAwLjNweDsKfQouYnRuLXByaW1hcnk6aG92ZXIgeyB0cmFuc2Zvcm06IHRyYW5zbGF0ZVkoLTJweCk7IGJveC1zaGFkb3c6IDAgOHB4IDI0cHggcmdiYSg5MSw0NSwxNDIsMC40NSk7IH0KLmJ0bi1wcmltYXJ5OmFjdGl2ZSB7IHRyYW5zZm9ybTogdHJhbnNsYXRlWSgwKTsgfQoKLmJ0bi1zZWNvbmRhcnkgewogIGRpc3BsYXk6IGlubGluZS1ibG9jazsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgY29sb3I6IHZhcigtLXZpb2xldCk7IGJvcmRlcjogMnB4IHNvbGlkIHZhcigtLWxhdmVuZGVyKTsKICBib3JkZXItcmFkaXVzOiAxMnB4OyBwYWRkaW5nOiAxMHB4IDI0cHg7IGZvbnQtc2l6ZTogMTRweDsgZm9udC13ZWlnaHQ6IDYwMDsKICBmb250LWZhbWlseTogJ0RNIFNhbnMnLCBzYW5zLXNlcmlmOyBjdXJzb3I6IHBvaW50ZXI7IHRyYW5zaXRpb246IHZhcigtLXRyYW5zaXRpb24pOwp9Ci5idG4tc2Vjb25kYXJ5OmhvdmVyIHsgYmFja2dyb3VuZDogdmFyKC0tcGFsZS1sYXYpOyBib3JkZXItY29sb3I6IHZhcigtLXZpb2xldCk7IH0KCi8qIOKUgOKUgCBHQU1FIEhFQURFUiDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KLmdhbWUtaGVhZGVyIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsKICBib3JkZXItYm90dG9tOiAxcHggc29saWQgcmdiYSgyMTcsMTk4LDI0MCwwLjUpOwogIHBhZGRpbmc6IDE0cHggMjRweDsKICBkaXNwbGF5OiBmbGV4OyBhbGlnbi1pdGVtczogY2VudGVyOyBqdXN0aWZ5LWNvbnRlbnQ6IHNwYWNlLWJldHdlZW47CiAgcG9zaXRpb246IHN0aWNreTsgdG9wOiAwOyB6LWluZGV4OiAxMDA7CiAgYm94LXNoYWRvdzogMCAycHggMTJweCByZ2JhKDkxLDQ1LDE0MiwwLjA4KTsKfQouaGVhZGVyLWxlZnQgeyBkaXNwbGF5OiBmbGV4OyBhbGlnbi1pdGVtczogY2VudGVyOyBnYXA6IDEycHg7IH0KLmhlYWRlci1sb2dvIHsgZm9udC1zaXplOiAyMnB4OyB9Ci5oZWFkZXItdGl0bGUgeyBmb250LWZhbWlseTogJ0xvcmEnLCBzZXJpZjsgZm9udC1zaXplOiAxNnB4OyBmb250LXdlaWdodDogNjAwOyBjb2xvcjogdmFyKC0tcHVycGxlKTsgfQouaGVhZGVyLXN1YnRpdGxlIHsgZm9udC1zaXplOiAxMXB4OyBjb2xvcjogdmFyKC0tZ3JheSk7IG1hcmdpbi10b3A6IDFweDsgfQoueHAtYmFkZ2UgewogIGJhY2tncm91bmQ6IGxpbmVhci1ncmFkaWVudCgxMzVkZWcsIHZhcigtLXB1cnBsZSksIHZhcigtLXZpb2xldCkpOwogIGNvbG9yOiB3aGl0ZTsgcGFkZGluZzogNnB4IDE0cHg7IGJvcmRlci1yYWRpdXM6IDIwcHg7CiAgZm9udC1zaXplOiAxM3B4OyBmb250LXdlaWdodDogNzAwOyBmb250LWZhbWlseTogJ0RNIE1vbm8nLCBtb25vc3BhY2U7CiAgbGV0dGVyLXNwYWNpbmc6IDAuNXB4Owp9Ci5wcm9ncmVzcy1iYXItd3JhcCB7CiAgZmxleDogMTsgbWF4LXdpZHRoOiAyMDBweDsgbWFyZ2luOiAwIDIwcHg7CiAgaGVpZ2h0OiA2cHg7IGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsgYm9yZGVyLXJhZGl1czogNnB4OyBvdmVyZmxvdzogaGlkZGVuOwp9Ci5wcm9ncmVzcy1iYXItZmlsbCB7CiAgaGVpZ2h0OiAxMDAlOyBib3JkZXItcmFkaXVzOiA2cHg7CiAgYmFja2dyb3VuZDogbGluZWFyLWdyYWRpZW50KDkwZGVnLCB2YXIoLS12aW9sZXQpLCB2YXIoLS1yb3NlKSk7CiAgdHJhbnNpdGlvbjogd2lkdGggMC42cyBjdWJpYy1iZXppZXIoMC40LDAsMC4yLDEpOwp9CgovKiDilIDilIAgTEVWRUwgTUFQIOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgCAqLwojc2NyZWVuLW1hcCB7IHBhZGRpbmc6IDI0cHg7IH0KLm1hcC10aXRsZSB7CiAgdGV4dC1hbGlnbjogY2VudGVyOyBtYXJnaW4tYm90dG9tOiAzMnB4Owp9Ci5tYXAtdGl0bGUgaDIgewogIGZvbnQtZmFtaWx5OiAnTG9yYScsIHNlcmlmOyBmb250LXNpemU6IDI2cHg7IGNvbG9yOiB2YXIoLS1wdXJwbGUpOyBmb250LXdlaWdodDogNzAwOwp9Ci5tYXAtdGl0bGUgcCB7IGZvbnQtc2l6ZTogMTRweDsgY29sb3I6IHZhcigtLWdyYXkpOyBtYXJnaW4tdG9wOiA2cHg7IH0KCi5yb29tcy1ncmlkIHsKICBkaXNwbGF5OiBncmlkOyBncmlkLXRlbXBsYXRlLWNvbHVtbnM6IDFmcjsgZ2FwOiAxNHB4OwogIG1heC13aWR0aDogNTYwcHg7IG1hcmdpbjogMCBhdXRvIDI0cHg7Cn0KLnJvb20tY2FyZCB7CiAgYmFja2dyb3VuZDogd2hpdGU7IGJvcmRlci1yYWRpdXM6IDIwcHg7IHBhZGRpbmc6IDIwcHggMjRweDsKICBib3JkZXI6IDJweCBzb2xpZCB0cmFuc3BhcmVudDsgY3Vyc29yOiBwb2ludGVyOwogIHRyYW5zaXRpb246IHZhcigtLXRyYW5zaXRpb24pOyBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctc20pOwogIGRpc3BsYXk6IGZsZXg7IGFsaWduLWl0ZW1zOiBjZW50ZXI7IGdhcDogMThweDsKICBwb3NpdGlvbjogcmVsYXRpdmU7IG92ZXJmbG93OiBoaWRkZW47Cn0KLnJvb20tY2FyZDo6YmVmb3JlIHsKICBjb250ZW50OiAnJzsgcG9zaXRpb246IGFic29sdXRlOyBsZWZ0OiAwOyB0b3A6IDA7IGJvdHRvbTogMDsKICB3aWR0aDogNHB4OyBib3JkZXItcmFkaXVzOiA0cHggMCAwIDRweDsKICB0cmFuc2l0aW9uOiB3aWR0aCB2YXIoLS10cmFuc2l0aW9uKTsKfQoucm9vbS1jYXJkOmhvdmVyOjpiZWZvcmUgeyB3aWR0aDogNnB4OyB9Ci5yb29tLWNhcmQucDE6OmJlZm9yZSB7IGJhY2tncm91bmQ6IHZhcigtLXBoYXNlLXBpbmstZGspOyB9Ci5yb29tLWNhcmQucDI6OmJlZm9yZSB7IGJhY2tncm91bmQ6IHZhcigtLXBoYXNlLWJsdWUtZGspOyB9Ci5yb29tLWNhcmQucDM6OmJlZm9yZSB7IGJhY2tncm91bmQ6IHZhcigtLXBoYXNlLWdyZWVuLWRrKTsgfQoucm9vbS1jYXJkLnA0OjpiZWZvcmUgeyBiYWNrZ3JvdW5kOiB2YXIoLS1waGFzZS15ZWxsb3ctZGspOyB9Cgoucm9vbS1jYXJkLmxvY2tlZCB7IG9wYWNpdHk6IDAuNTsgY3Vyc29yOiBub3QtYWxsb3dlZDsgfQoucm9vbS1jYXJkLmxvY2tlZDpob3ZlciB7IHRyYW5zZm9ybTogbm9uZTsgfQoucm9vbS1jYXJkLmNvbXBsZXRlZCB7IGJvcmRlci1jb2xvcjogcmdiYSg0NiwxMjUsNTAsMC4zKTsgfQoucm9vbS1jYXJkOm5vdCgubG9ja2VkKTpub3QoLmNvbXBsZXRlZCk6aG92ZXIgewogIHRyYW5zZm9ybTogdHJhbnNsYXRlWCg0cHgpOyBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctbWQpOwp9Cgoucm9vbS1pY29uIHsgZm9udC1zaXplOiAzNnB4OyBmbGV4LXNocmluazogMDsgd2lkdGg6IDUycHg7IHRleHQtYWxpZ246IGNlbnRlcjsgfQoucm9vbS1pbmZvIHsgZmxleDogMTsgfQoucm9vbS1waGFzZS1sYWJlbCB7CiAgZm9udC1zaXplOiAxMHB4OyBmb250LXdlaWdodDogNzAwOyBsZXR0ZXItc3BhY2luZzogMS41cHg7IHRleHQtdHJhbnNmb3JtOiB1cHBlcmNhc2U7CiAgbWFyZ2luLWJvdHRvbTogMnB4Owp9Ci5yb29tLWNhcmQucDEgLnJvb20tcGhhc2UtbGFiZWwgeyBjb2xvcjogdmFyKC0tcGhhc2UtcGluay1kayk7IH0KLnJvb20tY2FyZC5wMiAucm9vbS1waGFzZS1sYWJlbCB7IGNvbG9yOiB2YXIoLS1waGFzZS1ibHVlLWRrKTsgfQoucm9vbS1jYXJkLnAzIC5yb29tLXBoYXNlLWxhYmVsIHsgY29sb3I6IHZhcigtLXBoYXNlLWdyZWVuLWRrKTsgfQoucm9vbS1jYXJkLnA0IC5yb29tLXBoYXNlLWxhYmVsIHsgY29sb3I6IHZhcigtLXBoYXNlLXllbGxvdy1kayk7IH0KCi5yb29tLW5hbWUgeyBmb250LWZhbWlseTogJ0xvcmEnLCBzZXJpZjsgZm9udC1zaXplOiAxN3B4OyBmb250LXdlaWdodDogNjAwOyBjb2xvcjogdmFyKC0tc2xhdGUpOyB9Ci5yb29tLWRheXMgeyBmb250LXNpemU6IDEycHg7IGNvbG9yOiB2YXIoLS1ncmF5KTsgbWFyZ2luLXRvcDogMnB4OyB9Ci5yb29tLXN0YXR1cyB7IGZvbnQtc2l6ZTogMjBweDsgZmxleC1zaHJpbms6IDA7IH0KCi5sb2dib29rLWJ0biB7CiAgZGlzcGxheTogYmxvY2s7IG1heC13aWR0aDogNTYwcHg7IG1hcmdpbjogMCBhdXRvOwogIHRleHQtYWxpZ246IGNlbnRlcjsKfQoKLyog4pSA4pSAIExFVkVMIFNDUkVFTiDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KI3NjcmVlbi1sZXZlbCB7IHBhZGRpbmc6IDA7IH0KLmxldmVsLWNvbnRhaW5lciB7IG1heC13aWR0aDogNjgwcHg7IG1hcmdpbjogMCBhdXRvOyBwYWRkaW5nOiAyNHB4OyB9CgoucGhhc2UtYmFubmVyIHsKICBib3JkZXItcmFkaXVzOiAyMHB4OyBwYWRkaW5nOiAyNHB4OyBtYXJnaW4tYm90dG9tOiAyNHB4OwogIHRleHQtYWxpZ246IGNlbnRlcjsKfQoucGhhc2UtYmFubmVyLnAxIHsgYmFja2dyb3VuZDogbGluZWFyLWdyYWRpZW50KDEzNWRlZywgdmFyKC0tcGhhc2UtcGluayksICNGOEJCRDkpOyB9Ci5waGFzZS1iYW5uZXIucDIgeyBiYWNrZ3JvdW5kOiBsaW5lYXItZ3JhZGllbnQoMTM1ZGVnLCB2YXIoLS1waGFzZS1ibHVlKSwgI0JCREVGQik7IH0KLnBoYXNlLWJhbm5lci5wMyB7IGJhY2tncm91bmQ6IGxpbmVhci1ncmFkaWVudCgxMzVkZWcsIHZhcigtLXBoYXNlLWdyZWVuKSwgI0M4RTZDOSk7IH0KLnBoYXNlLWJhbm5lci5wNCB7IGJhY2tncm91bmQ6IGxpbmVhci1ncmFkaWVudCgxMzVkZWcsIHZhcigtLXBoYXNlLXllbGxvdyksICNGRkVDQjMpOyB9CgoucGhhc2UtYmFubmVyLWljb24geyBmb250LXNpemU6IDQ4cHg7IG1hcmdpbi1ib3R0b206IDhweDsgfQoucGhhc2UtYmFubmVyLXRpdGxlIHsKICBmb250LWZhbWlseTogJ0xvcmEnLCBzZXJpZjsgZm9udC1zaXplOiAyMnB4OyBmb250LXdlaWdodDogNzAwOwp9Ci5waGFzZS1iYW5uZXIucDEgLnBoYXNlLWJhbm5lci10aXRsZSB7IGNvbG9yOiB2YXIoLS1waGFzZS1waW5rLWRrKTsgfQoucGhhc2UtYmFubmVyLnAyIC5waGFzZS1iYW5uZXItdGl0bGUgeyBjb2xvcjogdmFyKC0tcGhhc2UtYmx1ZS1kayk7IH0KLnBoYXNlLWJhbm5lci5wMyAucGhhc2UtYmFubmVyLXRpdGxlIHsgY29sb3I6IHZhcigtLXBoYXNlLWdyZWVuLWRrKTsgfQoucGhhc2UtYmFubmVyLnA0IC5waGFzZS1iYW5uZXItdGl0bGUgeyBjb2xvcjogdmFyKC0tcGhhc2UteWVsbG93LWRrKTsgfQoucGhhc2UtYmFubmVyLWRheXMgeyBmb250LXNpemU6IDEzcHg7IGNvbG9yOiB2YXIoLS1ncmF5KTsgbWFyZ2luLXRvcDogNHB4OyB9CgovKiBOUEMgZGlhbG9ndWUgKi8KLm5wYy1jYXJkIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMjBweDsgcGFkZGluZzogMjRweDsKICBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctc20pOyBtYXJnaW4tYm90dG9tOiAyMHB4OwogIGJvcmRlcjogMXB4IHNvbGlkIHJnYmEoMjE3LDE5OCwyNDAsMC40KTsKICBhbmltYXRpb246IHNsaWRlVXAgMC40cyBjdWJpYy1iZXppZXIoMC4yMiwxLDAuMzYsMSkgZm9yd2FyZHM7Cn0KQGtleWZyYW1lcyBzbGlkZVVwIHsKICBmcm9tIHsgb3BhY2l0eTogMDsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKDE2cHgpOyB9CiAgdG8gICB7IG9wYWNpdHk6IDE7IHRyYW5zZm9ybTogdHJhbnNsYXRlWSgwKTsgfQp9Ci5ucGMtaGVhZGVyIHsgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsgZ2FwOiAxNHB4OyBtYXJnaW4tYm90dG9tOiAxNnB4OyB9Ci5ucGMtYXZhdGFyIHsKICB3aWR0aDogNDhweDsgaGVpZ2h0OiA0OHB4OyBib3JkZXItcmFkaXVzOiA1MCU7CiAgYmFja2dyb3VuZDogbGluZWFyLWdyYWRpZW50KDEzNWRlZywgdmFyKC0tbGF2ZW5kZXIpLCB2YXIoLS1wYWxlLWxhdikpOwogIGRpc3BsYXk6IGZsZXg7IGFsaWduLWl0ZW1zOiBjZW50ZXI7IGp1c3RpZnktY29udGVudDogY2VudGVyOwogIGZvbnQtc2l6ZTogMjRweDsgZmxleC1zaHJpbms6IDA7CiAgYm9yZGVyOiAycHggc29saWQgdmFyKC0tbGF2ZW5kZXIpOwp9Ci5ucGMtbmFtZSB7IGZvbnQtd2VpZ2h0OiA3MDA7IGZvbnQtc2l6ZTogMTRweDsgY29sb3I6IHZhcigtLXB1cnBsZSk7IH0KLm5wYy1yb2xlIHsgZm9udC1zaXplOiAxMXB4OyBjb2xvcjogdmFyKC0tZ3JheSk7IG1hcmdpbi10b3A6IDFweDsgfQoubnBjLWJ1YmJsZSB7CiAgYmFja2dyb3VuZDogdmFyKC0tcGFsZS1sYXYpOyBib3JkZXItcmFkaXVzOiAxNnB4OyBwYWRkaW5nOiAxNnB4IDE4cHg7CiAgZm9udC1zaXplOiAxNXB4OyBsaW5lLWhlaWdodDogMS42NTsgY29sb3I6IHZhcigtLXNsYXRlKTsKICBib3JkZXItbGVmdDogM3B4IHNvbGlkIHZhcigtLXZpb2xldCk7CiAgZm9udC1mYW1pbHk6ICdMb3JhJywgc2VyaWY7IGZvbnQtc3R5bGU6IGl0YWxpYzsKfQoubnBjLXF1ZXN0aW9uIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyOiAycHggc29saWQgdmFyKC0tbGF2ZW5kZXIpOwogIGJvcmRlci1yYWRpdXM6IDE0cHg7IHBhZGRpbmc6IDE0cHggMThweDsgbWFyZ2luLXRvcDogMTRweDsKICBmb250LXNpemU6IDE0cHg7IGZvbnQtd2VpZ2h0OiA2MDA7IGNvbG9yOiB2YXIoLS1zbGF0ZSk7IGxpbmUtaGVpZ2h0OiAxLjU7Cn0KLm5wYy1xdWVzdGlvbjo6YmVmb3JlIHsgY29udGVudDogJ/CfqbogJzsgfQoKLyogQW5zd2VyIG9wdGlvbnMgKi8KLm9wdGlvbnMtZ3JpZCB7IGRpc3BsYXk6IGZsZXg7IGZsZXgtZGlyZWN0aW9uOiBjb2x1bW47IGdhcDogMTBweDsgbWFyZ2luLWJvdHRvbTogMjBweDsgfQoub3B0aW9uLWJ0biB7CiAgYmFja2dyb3VuZDogd2hpdGU7IGJvcmRlcjogMnB4IHNvbGlkIHZhcigtLWxhdmVuZGVyKTsKICBib3JkZXItcmFkaXVzOiAxNHB4OyBwYWRkaW5nOiAxNHB4IDE4cHg7CiAgZm9udC1zaXplOiAxNHB4OyBmb250LWZhbWlseTogJ0RNIFNhbnMnLCBzYW5zLXNlcmlmOyBmb250LXdlaWdodDogNTAwOwogIGNvbG9yOiB2YXIoLS1zbGF0ZSk7IGN1cnNvcjogcG9pbnRlcjsgdGV4dC1hbGlnbjogbGVmdDsKICB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsgZ2FwOiAxMnB4Owp9Ci5vcHRpb24tYnRuOmhvdmVyOm5vdCg6ZGlzYWJsZWQpIHsKICBib3JkZXItY29sb3I6IHZhcigtLXZpb2xldCk7IGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsKICB0cmFuc2Zvcm06IHRyYW5zbGF0ZVgoNHB4KTsKfQoub3B0aW9uLWJ0biAub3B0aW9uLWxldHRlciB7CiAgd2lkdGg6IDI4cHg7IGhlaWdodDogMjhweDsgYm9yZGVyLXJhZGl1czogOHB4OwogIGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsgY29sb3I6IHZhcigtLXZpb2xldCk7CiAgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsganVzdGlmeS1jb250ZW50OiBjZW50ZXI7CiAgZm9udC1zaXplOiAxMnB4OyBmb250LXdlaWdodDogNzAwOyBmbGV4LXNocmluazogMDsKICB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsKfQoub3B0aW9uLWJ0bjpob3Zlcjpub3QoOmRpc2FibGVkKSAub3B0aW9uLWxldHRlciB7CiAgYmFja2dyb3VuZDogdmFyKC0tdmlvbGV0KTsgY29sb3I6IHdoaXRlOwp9Ci5vcHRpb24tYnRuLmNvcnJlY3QgewogIGJvcmRlci1jb2xvcjogIzJFN0QzMjsgYmFja2dyb3VuZDogI0U4RjVFOTsKICBhbmltYXRpb246IGNvcnJlY3RQb3AgMC40cyBjdWJpYy1iZXppZXIoMC4yMiwxLDAuMzYsMSk7Cn0KLm9wdGlvbi1idG4uY29ycmVjdCAub3B0aW9uLWxldHRlciB7IGJhY2tncm91bmQ6ICMyRTdEMzI7IGNvbG9yOiB3aGl0ZTsgfQoub3B0aW9uLWJ0bi5pbmNvcnJlY3QgewogIGJvcmRlci1jb2xvcjogI0M2MjgyODsgYmFja2dyb3VuZDogI0ZGRUJFRTsKICBhbmltYXRpb246IHNoYWtlIDAuNHMgZWFzZTsKfQoub3B0aW9uLWJ0bi5pbmNvcnJlY3QgLm9wdGlvbi1sZXR0ZXIgeyBiYWNrZ3JvdW5kOiAjQzYyODI4OyBjb2xvcjogd2hpdGU7IH0KLm9wdGlvbi1idG46ZGlzYWJsZWQgeyBjdXJzb3I6IG5vdC1hbGxvd2VkOyB9CgpAa2V5ZnJhbWVzIGNvcnJlY3RQb3AgewogIDAlIHsgdHJhbnNmb3JtOiBzY2FsZSgxKTsgfQogIDUwJSB7IHRyYW5zZm9ybTogc2NhbGUoMS4wMik7IH0KICAxMDAlIHsgdHJhbnNmb3JtOiBzY2FsZSgxKTsgfQp9CkBrZXlmcmFtZXMgc2hha2UgewogIDAlLCAxMDAlIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVYKDApOyB9CiAgMjAlIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVYKC02cHgpOyB9CiAgNDAlIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVYKDZweCk7IH0KICA2MCUgeyB0cmFuc2Zvcm06IHRyYW5zbGF0ZVgoLTRweCk7IH0KICA4MCUgeyB0cmFuc2Zvcm06IHRyYW5zbGF0ZVgoNHB4KTsgfQp9CgovKiBGZWVkYmFjayBwYW5lbCAqLwouZmVlZGJhY2stcGFuZWwgewogIGJvcmRlci1yYWRpdXM6IDE2cHg7IHBhZGRpbmc6IDE4cHggMjBweDsgbWFyZ2luLWJvdHRvbTogMjBweDsKICBkaXNwbGF5OiBub25lOyBhbmltYXRpb246IHNsaWRlVXAgMC4zNXMgY3ViaWMtYmV6aWVyKDAuMjIsMSwwLjM2LDEpOwp9Ci5mZWVkYmFjay1wYW5lbC5zaG93IHsgZGlzcGxheTogYmxvY2s7IH0KLmZlZWRiYWNrLXBhbmVsLmNvcnJlY3QtZmIgeyBiYWNrZ3JvdW5kOiAjRThGNUU5OyBib3JkZXI6IDJweCBzb2xpZCAjQTVENkE3OyB9Ci5mZWVkYmFjay1wYW5lbC5pbmNvcnJlY3QtZmIgeyBiYWNrZ3JvdW5kOiAjRkZGOEUxOyBib3JkZXI6IDJweCBzb2xpZCAjRkZFMDgyOyB9Ci5mZWVkYmFjay10aXRsZSB7CiAgZm9udC13ZWlnaHQ6IDcwMDsgZm9udC1zaXplOiAxNHB4OyBtYXJnaW4tYm90dG9tOiA4cHg7CiAgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsgZ2FwOiA4cHg7Cn0KLmZlZWRiYWNrLXRleHQgeyBmb250LXNpemU6IDEzcHg7IGxpbmUtaGVpZ2h0OiAxLjY7IGNvbG9yOiB2YXIoLS1zbGF0ZSk7IH0KCi8qIOKUgOKUgCBNSU5JLUdBTUU6IEFOQVRPTUlDQUwgTUFQUElORyDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KLm1pbmlnYW1lLWNvbnRhaW5lciB7CiAgYmFja2dyb3VuZDogd2hpdGU7IGJvcmRlci1yYWRpdXM6IDIwcHg7IHBhZGRpbmc6IDI0cHg7CiAgYm94LXNoYWRvdzogdmFyKC0tc2hhZG93LXNtKTsgbWFyZ2luLWJvdHRvbTogMjBweDsKICBib3JkZXI6IDFweCBzb2xpZCByZ2JhKDIxNywxOTgsMjQwLDAuNCk7CiAgYW5pbWF0aW9uOiBzbGlkZVVwIDAuNHMgY3ViaWMtYmV6aWVyKDAuMjIsMSwwLjM2LDEpIGZvcndhcmRzOwp9Ci5taW5pZ2FtZS10aXRsZSB7CiAgZm9udC1mYW1pbHk6ICdMb3JhJywgc2VyaWY7IGZvbnQtc2l6ZTogMThweDsgZm9udC13ZWlnaHQ6IDcwMDsKICBjb2xvcjogdmFyKC0tcHVycGxlKTsgbWFyZ2luLWJvdHRvbTogNnB4Owp9Ci5taW5pZ2FtZS1pbnN0cnVjdGlvbiB7IGZvbnQtc2l6ZTogMTNweDsgY29sb3I6IHZhcigtLWdyYXkpOyBtYXJnaW4tYm90dG9tOiAyMHB4OyBsaW5lLWhlaWdodDogMS41OyB9CgouYW5hdG9teS1sYXlvdXQgeyBkaXNwbGF5OiBmbGV4OyBnYXA6IDIwcHg7IGZsZXgtd3JhcDogd3JhcDsgfQouYW5hdG9teS1kaWFncmFtIHsKICBmbGV4OiAxOyBtaW4td2lkdGg6IDI0MHB4OwogIGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsgYm9yZGVyLXJhZGl1czogMTZweDsgcGFkZGluZzogMTZweDsKICBwb3NpdGlvbjogcmVsYXRpdmU7IG1pbi1oZWlnaHQ6IDMyMHB4Owp9Ci5hbmF0b215LWRpYWdyYW0gc3ZnIHsgd2lkdGg6IDEwMCU7IGhlaWdodDogYXV0bzsgfQoKLmRyb3Atem9uZXMgeyBkaXNwbGF5OiBmbGV4OyBmbGV4LWRpcmVjdGlvbjogY29sdW1uOyBnYXA6IDEwcHg7IGZsZXg6IDE7IG1pbi13aWR0aDogMTgwcHg7IH0KLmRyb3Atem9uZSB7CiAgYm9yZGVyOiAycHggZGFzaGVkIHZhcigtLWxhdmVuZGVyKTsgYm9yZGVyLXJhZGl1czogMTJweDsKICBwYWRkaW5nOiAxMHB4IDE0cHg7IG1pbi1oZWlnaHQ6IDQ2cHg7IGZvbnQtc2l6ZTogMTNweDsgY29sb3I6IHZhcigtLWdyYXkpOwogIGRpc3BsYXk6IGZsZXg7IGFsaWduLWl0ZW1zOiBjZW50ZXI7IGdhcDogOHB4OyB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsKfQouZHJvcC16b25lLmRyYWctb3ZlciB7IGJvcmRlci1jb2xvcjogdmFyKC0tdmlvbGV0KTsgYmFja2dyb3VuZDogdmFyKC0tcGFsZS1sYXYpOyB9Ci5kcm9wLXpvbmUuZmlsbGVkIHsgYm9yZGVyLWNvbG9yOiAjODFDNzg0OyBiYWNrZ3JvdW5kOiAjRjFGOEU5OyBjb2xvcjogdmFyKC0tc2xhdGUpOyBmb250LXdlaWdodDogNjAwOyB9Ci5kcm9wLXpvbmUud3JvbmctZmlsbCB7IGJvcmRlci1jb2xvcjogI0VGOUE5QTsgYmFja2dyb3VuZDogI0ZGRUJFRTsgYW5pbWF0aW9uOiBzaGFrZSAwLjRzIGVhc2U7IH0KLmRyb3Atem9uZS1sYWJlbCB7IGZvbnQtc2l6ZTogMTBweDsgZm9udC13ZWlnaHQ6IDcwMDsgbGV0dGVyLXNwYWNpbmc6IDFweDsKICB0ZXh0LXRyYW5zZm9ybTogdXBwZXJjYXNlOyBjb2xvcjogdmFyKC0tdmlvbGV0KTsgfQoKLmRyYWctbGFiZWxzIHsKICBkaXNwbGF5OiBmbGV4OyBmbGV4LXdyYXA6IHdyYXA7IGdhcDogOHB4OyBtYXJnaW4tdG9wOiAxNnB4Owp9Ci5kcmFnLWxhYmVsIHsKICBiYWNrZ3JvdW5kOiBsaW5lYXItZ3JhZGllbnQoMTM1ZGVnLCB2YXIoLS1wdXJwbGUpLCB2YXIoLS12aW9sZXQpKTsKICBjb2xvcjogd2hpdGU7IGJvcmRlci1yYWRpdXM6IDEwcHg7IHBhZGRpbmc6IDhweCAxNHB4OwogIGZvbnQtc2l6ZTogMTNweDsgZm9udC13ZWlnaHQ6IDYwMDsgY3Vyc29yOiBncmFiOyB1c2VyLXNlbGVjdDogbm9uZTsKICBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctc20pOyB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsKICBmb250LWZhbWlseTogJ0RNIE1vbm8nLCBtb25vc3BhY2U7Cn0KLmRyYWctbGFiZWw6aG92ZXIgeyB0cmFuc2Zvcm06IHRyYW5zbGF0ZVkoLTJweCk7IGJveC1zaGFkb3c6IHZhcigtLXNoYWRvdy1tZCk7IH0KLmRyYWctbGFiZWw6YWN0aXZlIHsgY3Vyc29yOiBncmFiYmluZzsgdHJhbnNmb3JtOiBzY2FsZSgwLjk3KTsgfQouZHJhZy1sYWJlbC51c2VkIHsgb3BhY2l0eTogMDsgcG9pbnRlci1ldmVudHM6IG5vbmU7IH0KCi8qIOKUgOKUgCBIT1JNT05FIFNMSURFUiDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KLnNsaWRlci1jb250YWluZXIgeyBtYXJnaW4tYm90dG9tOiAyMHB4OyB9Ci5ob3Jtb25lLXJvdyB7CiAgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsgZ2FwOiAxNHB4OyBtYXJnaW4tYm90dG9tOiAxNnB4Owp9Ci5ob3Jtb25lLW5hbWUgewogIG1pbi13aWR0aDogMTEwcHg7IGZvbnQtc2l6ZTogMTNweDsgZm9udC13ZWlnaHQ6IDYwMDsgY29sb3I6IHZhcigtLXNsYXRlKTsKfQouaG9ybW9uZS1zbGlkZXIgewogIGZsZXg6IDE7IC13ZWJraXQtYXBwZWFyYW5jZTogbm9uZTsgYXBwZWFyYW5jZTogbm9uZTsKICBoZWlnaHQ6IDhweDsgYm9yZGVyLXJhZGl1czogOHB4OyBvdXRsaW5lOiBub25lOyBjdXJzb3I6IHBvaW50ZXI7CiAgdHJhbnNpdGlvbjogdmFyKC0tdHJhbnNpdGlvbik7Cn0KLmhvcm1vbmUtc2xpZGVyLmVzdHJvZ2VuIHsKICBiYWNrZ3JvdW5kOiBsaW5lYXItZ3JhZGllbnQoOTBkZWcsIHZhcigtLXBoYXNlLXBpbmspLCB2YXIoLS1waGFzZS1waW5rLWRrKSk7Cn0KLmhvcm1vbmUtc2xpZGVyLnByb2dlc3Rlcm9uZSB7CiAgYmFja2dyb3VuZDogbGluZWFyLWdyYWRpZW50KDkwZGVnLCB2YXIoLS1waGFzZS15ZWxsb3cpLCB2YXIoLS1waGFzZS15ZWxsb3ctZGspKTsKfQouaG9ybW9uZS1zbGlkZXI6Oi13ZWJraXQtc2xpZGVyLXRodW1iIHsKICAtd2Via2l0LWFwcGVhcmFuY2U6IG5vbmU7IHdpZHRoOiAyMnB4OyBoZWlnaHQ6IDIycHg7IGJvcmRlci1yYWRpdXM6IDUwJTsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyOiAzcHggc29saWQgdmFyKC0tdmlvbGV0KTsKICBib3gtc2hhZG93OiAwIDJweCA4cHggcmdiYSg5MSw0NSwxNDIsMC4zKTsgY3Vyc29yOiBwb2ludGVyOwogIHRyYW5zaXRpb246IHZhcigtLXRyYW5zaXRpb24pOwp9Ci5ob3Jtb25lLXNsaWRlcjo6LXdlYmtpdC1zbGlkZXItdGh1bWI6aG92ZXIgewogIHRyYW5zZm9ybTogc2NhbGUoMS4yKTsgYm9yZGVyLWNvbG9yOiB2YXIoLS1yb3NlKTsKfQouaG9ybW9uZS12YWx1ZSB7CiAgbWluLXdpZHRoOiA0MHB4OyB0ZXh0LWFsaWduOiByaWdodDsgZm9udC1mYW1pbHk6ICdETSBNb25vJywgbW9ub3NwYWNlOwogIGZvbnQtc2l6ZTogMTNweDsgZm9udC13ZWlnaHQ6IDYwMDsgY29sb3I6IHZhcigtLXZpb2xldCk7Cn0KCi51dGVydXMtdml6IHsKICBiYWNrZ3JvdW5kOiB2YXIoLS1wYWxlLWxhdik7IGJvcmRlci1yYWRpdXM6IDE2cHg7IHBhZGRpbmc6IDIwcHg7CiAgdGV4dC1hbGlnbjogY2VudGVyOyBtYXJnaW46IDE2cHggMDsKfQoudXRlcnVzLXZpei10aXRsZSB7IGZvbnQtc2l6ZTogMTJweDsgZm9udC13ZWlnaHQ6IDYwMDsgY29sb3I6IHZhcigtLXZpb2xldCk7IG1hcmdpbi1ib3R0b206IDEycHg7IGxldHRlci1zcGFjaW5nOiAxcHg7IHRleHQtdHJhbnNmb3JtOiB1cHBlcmNhc2U7IH0KLmVuZG9tZXRyaXVtLXZpc3VhbCB7CiAgcG9zaXRpb246IHJlbGF0aXZlOyB3aWR0aDogMTYwcHg7IGhlaWdodDogMTYwcHg7IG1hcmdpbjogMCBhdXRvOwp9Ci5lbmRvbWV0cml1bS12aXN1YWwgc3ZnIHsgd2lkdGg6IDEwMCU7IGhlaWdodDogMTAwJTsgfQoKLyog4pSA4pSAIExPR0JPT0sg4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSAICovCiNzY3JlZW4tbG9nYm9vayB7IHBhZGRpbmc6IDI0cHg7IH0KLmxvZ2Jvb2stY29udGFpbmVyIHsgbWF4LXdpZHRoOiA2MjBweDsgbWFyZ2luOiAwIGF1dG87IH0KLmxvZ2Jvb2staGVhZGVyIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMjBweDsgcGFkZGluZzogMjBweCAyNHB4OwogIG1hcmdpbi1ib3R0b206IDIwcHg7IGJveC1zaGFkb3c6IHZhcigtLXNoYWRvdy1zbSk7CiAgYm9yZGVyOiAxcHggc29saWQgcmdiYSgyMTcsMTk4LDI0MCwwLjQpOwp9Ci5sb2dib29rLWhlYWRlciBoMiB7CiAgZm9udC1mYW1pbHk6ICdMb3JhJywgc2VyaWY7IGZvbnQtc2l6ZTogMjJweDsgZm9udC13ZWlnaHQ6IDcwMDsKICBjb2xvcjogdmFyKC0tcHVycGxlKTsgbWFyZ2luLWJvdHRvbTogNHB4Owp9Ci5sb2dib29rLWhlYWRlciBwIHsgZm9udC1zaXplOiAxM3B4OyBjb2xvcjogdmFyKC0tZ3JheSk7IH0KCi5sb2dib29rLWVudHJ5IHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMTZweDsgcGFkZGluZzogMTZweCAyMHB4OwogIG1hcmdpbi1ib3R0b206IDEycHg7IGJveC1zaGFkb3c6IHZhcigtLXNoYWRvdy1zbSk7CiAgYm9yZGVyLWxlZnQ6IDRweCBzb2xpZCB2YXIoLS1sYXZlbmRlcik7CiAgYW5pbWF0aW9uOiBzbGlkZVVwIDAuM3MgY3ViaWMtYmV6aWVyKDAuMjIsMSwwLjM2LDEpOwogIGJvcmRlcjogMXB4IHNvbGlkIHJnYmEoMjE3LDE5OCwyNDAsMC40KTsKICBib3JkZXItbGVmdDogNHB4IHNvbGlkIHZhcigtLXZpb2xldCk7Cn0KLmVudHJ5LWxhYmVsIHsKICBmb250LXNpemU6IDEwcHg7IGZvbnQtd2VpZ2h0OiA3MDA7IGxldHRlci1zcGFjaW5nOiAxLjVweDsKICB0ZXh0LXRyYW5zZm9ybTogdXBwZXJjYXNlOyBjb2xvcjogdmFyKC0tdmlvbGV0KTsgbWFyZ2luLWJvdHRvbTogNHB4Owp9Ci5lbnRyeS10ZXh0IHsgZm9udC1zaXplOiAxM3B4OyBsaW5lLWhlaWdodDogMS42NTsgY29sb3I6IHZhcigtLXNsYXRlKTsgfQouZW50cnktdGV4dCBzdHJvbmcgeyBjb2xvcjogdmFyKC0tcHVycGxlKTsgZm9udC13ZWlnaHQ6IDYwMDsgfQoKLyog4pSA4pSAIFFVSVogU0NSRUVOIOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgCAqLwojc2NyZWVuLXF1aXogeyBwYWRkaW5nOiAyNHB4OyB9Ci5xdWl6LWNvbnRhaW5lciB7IG1heC13aWR0aDogNjYwcHg7IG1hcmdpbjogMCBhdXRvOyB9Ci5xdWl6LWhlYWRlciB7IHRleHQtYWxpZ246IGNlbnRlcjsgbWFyZ2luLWJvdHRvbTogMjhweDsgfQoucXVpei1oZWFkZXIgaDIgewogIGZvbnQtZmFtaWx5OiAnTG9yYScsIHNlcmlmOyBmb250LXNpemU6IDI2cHg7IGZvbnQtd2VpZ2h0OiA3MDA7CiAgY29sb3I6IHZhcigtLXB1cnBsZSk7IG1hcmdpbi1ib3R0b206IDZweDsKfQoucXVpei1wcm9ncmVzcyB7CiAgZGlzcGxheTogZmxleDsgYWxpZ24taXRlbXM6IGNlbnRlcjsgZ2FwOiAxMnB4OyBqdXN0aWZ5LWNvbnRlbnQ6IGNlbnRlcjsgbWFyZ2luLWJvdHRvbTogMjRweDsKfQoucXVpei1kb3QgewogIHdpZHRoOiAxMnB4OyBoZWlnaHQ6IDEycHg7IGJvcmRlci1yYWRpdXM6IDUwJTsKICBiYWNrZ3JvdW5kOiB2YXIoLS1wYWxlLWxhdik7IGJvcmRlcjogMnB4IHNvbGlkIHZhcigtLWxhdmVuZGVyKTsKICB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsKfQoucXVpei1kb3QuYWN0aXZlIHsgYmFja2dyb3VuZDogdmFyKC0tdmlvbGV0KTsgYm9yZGVyLWNvbG9yOiB2YXIoLS12aW9sZXQpOyB0cmFuc2Zvcm06IHNjYWxlKDEuMyk7IH0KLnF1aXotZG90LmRvbmUgeyBiYWNrZ3JvdW5kOiAjMkU3RDMyOyBib3JkZXItY29sb3I6ICMyRTdEMzI7IH0KLnF1aXotZG90Lndyb25nIHsgYmFja2dyb3VuZDogI0M2MjgyODsgYm9yZGVyLWNvbG9yOiAjQzYyODI4OyB9CgoucXVpei1jYXJkIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMjRweDsgcGFkZGluZzogMjhweDsKICBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctbWQpOyBtYXJnaW4tYm90dG9tOiAyMHB4OwogIGJvcmRlcjogMXB4IHNvbGlkIHJnYmEoMjE3LDE5OCwyNDAsMC40KTsKICBhbmltYXRpb246IHNsaWRlVXAgMC4zNXMgY3ViaWMtYmV6aWVyKDAuMjIsMSwwLjM2LDEpOwp9Ci5xdWl6LXEtbnVtYmVyIHsKICBmb250LXNpemU6IDExcHg7IGZvbnQtd2VpZ2h0OiA3MDA7IGxldHRlci1zcGFjaW5nOiAycHg7CiAgdGV4dC10cmFuc2Zvcm06IHVwcGVyY2FzZTsgY29sb3I6IHZhcigtLXJvc2UpOyBtYXJnaW4tYm90dG9tOiAxMHB4Owp9Ci5xdWl6LXEtdGV4dCB7CiAgZm9udC1mYW1pbHk6ICdMb3JhJywgc2VyaWY7IGZvbnQtc2l6ZTogMTdweDsgZm9udC13ZWlnaHQ6IDYwMDsKICBjb2xvcjogdmFyKC0tc2xhdGUpOyBsaW5lLWhlaWdodDogMS41NTsgbWFyZ2luLWJvdHRvbTogMjJweDsKfQoKLyog4pSA4pSAIENFUlRJRklDQVRFIFNDUkVFTiDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAgKi8KI3NjcmVlbi1jZXJ0IHsgcGFkZGluZzogNDBweCAyNHB4OyBhbGlnbi1pdGVtczogY2VudGVyOyBqdXN0aWZ5LWNvbnRlbnQ6IGNlbnRlcjsgfQouY2VydC1jYXJkIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMjhweDsgcGFkZGluZzogNDhweDsKICBtYXgtd2lkdGg6IDYwMHB4OyB3aWR0aDogMTAwJTsKICBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctbGcpOwogIGJvcmRlcjogM3B4IHNvbGlkIHZhcigtLWxhdmVuZGVyKTsKICB0ZXh0LWFsaWduOiBjZW50ZXI7CiAgYW5pbWF0aW9uOiBmbG9hdEluIDAuOHMgY3ViaWMtYmV6aWVyKDAuMjIsMSwwLjM2LDEpOwogIHBvc2l0aW9uOiByZWxhdGl2ZTsgb3ZlcmZsb3c6IGhpZGRlbjsKfQouY2VydC1jYXJkOjpiZWZvcmUgewogIGNvbnRlbnQ6ICcnOwogIHBvc2l0aW9uOiBhYnNvbHV0ZTsgaW5zZXQ6IDA7CiAgYmFja2dyb3VuZDoKICAgIHJhZGlhbC1ncmFkaWVudChjaXJjbGUgYXQgMTAlIDEwJSwgcmdiYSgyMTcsMTk4LDI0MCwwLjI1KSAwJSwgdHJhbnNwYXJlbnQgNDAlKSwKICAgIHJhZGlhbC1ncmFkaWVudChjaXJjbGUgYXQgOTAlIDkwJSwgcmdiYSgyNTIsMjI4LDIzNiwwLjIpIDAlLCB0cmFuc3BhcmVudCA0MCUpOwogIHBvaW50ZXItZXZlbnRzOiBub25lOwp9Ci5jZXJ0LXRyb3BoeSB7IGZvbnQtc2l6ZTogODBweDsgbWFyZ2luLWJvdHRvbTogMTZweDsgYW5pbWF0aW9uOiBib3VuY2UgMnMgZWFzZS1pbi1vdXQgaW5maW5pdGU7IH0KQGtleWZyYW1lcyBib3VuY2UgewogIDAlLCAxMDAlIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKDApOyB9CiAgNTAlIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKC04cHgpOyB9Cn0KLmNlcnQtdGl0bGUgewogIGZvbnQtZmFtaWx5OiAnTG9yYScsIHNlcmlmOyBmb250LXNpemU6IDEzcHg7IGZvbnQtd2VpZ2h0OiA3MDA7CiAgbGV0dGVyLXNwYWNpbmc6IDNweDsgdGV4dC10cmFuc2Zvcm06IHVwcGVyY2FzZTsgY29sb3I6IHZhcigtLXZpb2xldCk7IG1hcmdpbi1ib3R0b206IDhweDsKfQouY2VydC1uYW1lLWxhYmVsIHsKICBmb250LWZhbWlseTogJ0xvcmEnLCBzZXJpZjsgZm9udC1zaXplOiAyOHB4OyBmb250LXdlaWdodDogNzAwOwogIGNvbG9yOiB2YXIoLS1wdXJwbGUpOyBtYXJnaW4tYm90dG9tOiA0cHg7Cn0KLmNlcnQtc3VidGl0bGUgeyBmb250LXNpemU6IDE0cHg7IGNvbG9yOiB2YXIoLS1ncmF5KTsgbWFyZ2luLWJvdHRvbTogMjRweDsgfQouY2VydC1kaXZpZGVyIHsKICB3aWR0aDogODBweDsgaGVpZ2h0OiAzcHg7IGJhY2tncm91bmQ6IGxpbmVhci1ncmFkaWVudCg5MGRlZywgdmFyKC0tdmlvbGV0KSwgdmFyKC0tcm9zZSkpOwogIGJvcmRlci1yYWRpdXM6IDNweDsgbWFyZ2luOiAwIGF1dG8gMjBweDsKfQouY2VydC1jb21wZXRlbmNpZXMgewogIGJhY2tncm91bmQ6IHZhcigtLXBhbGUtbGF2KTsgYm9yZGVyLXJhZGl1czogMTZweDsgcGFkZGluZzogMTZweCAyMHB4OwogIHRleHQtYWxpZ246IGxlZnQ7IG1hcmdpbi1ib3R0b206IDI0cHg7Cn0KLmNlcnQtY29tcGV0ZW5jaWVzIGg0IHsgZm9udC1zaXplOiAxMXB4OyBmb250LXdlaWdodDogNzAwOyBsZXR0ZXItc3BhY2luZzogMS41cHg7CiAgdGV4dC10cmFuc2Zvcm06IHVwcGVyY2FzZTsgY29sb3I6IHZhcigtLXZpb2xldCk7IG1hcmdpbi1ib3R0b206IDEwcHg7IH0KLmNlcnQtY29tcGV0ZW5jaWVzIGxpIHsgZm9udC1zaXplOiAxM3B4OyBjb2xvcjogdmFyKC0tc2xhdGUpOyBtYXJnaW4tYm90dG9tOiA2cHg7IG1hcmdpbi1sZWZ0OiAxNnB4OyBsaW5lLWhlaWdodDogMS41OyB9Ci5jZXJ0LXNjb3JlIHsKICBmb250LWZhbWlseTogJ0RNIE1vbm8nLCBtb25vc3BhY2U7IGZvbnQtc2l6ZTogMzZweDsgZm9udC13ZWlnaHQ6IDYwMDsKICBjb2xvcjogdmFyKC0tcHVycGxlKTsgbWFyZ2luLWJvdHRvbTogNHB4Owp9Ci5jZXJ0LXNjb3JlLWxhYmVsIHsgZm9udC1zaXplOiAxMnB4OyBjb2xvcjogdmFyKC0tZ3JheSk7IG1hcmdpbi1ib3R0b206IDI4cHg7IH0KLmNlcnQtbmNlcnQgeyBmb250LXNpemU6IDExcHg7IGNvbG9yOiB2YXIoLS1ncmF5KTsgbWFyZ2luLXRvcDogMTJweDsgbGluZS1oZWlnaHQ6IDEuNjsgfQoKLyog4pSA4pSAIFVUSUxJVFkg4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSAICovCi5idG4tYmFjayB7CiAgYmFja2dyb3VuZDogbm9uZTsgYm9yZGVyOiBub25lOyBjb2xvcjogdmFyKC0tdmlvbGV0KTsKICBmb250LXNpemU6IDE0cHg7IGZvbnQtd2VpZ2h0OiA2MDA7IGN1cnNvcjogcG9pbnRlcjsKICBkaXNwbGF5OiBmbGV4OyBhbGlnbi1pdGVtczogY2VudGVyOyBnYXA6IDZweDsgcGFkZGluZzogOHB4IDA7CiAgZm9udC1mYW1pbHk6ICdETSBTYW5zJywgc2Fucy1zZXJpZjsgdHJhbnNpdGlvbjogdmFyKC0tdHJhbnNpdGlvbik7Cn0KLmJ0bi1iYWNrOmhvdmVyIHsgY29sb3I6IHZhcigtLXB1cnBsZSk7IHRyYW5zZm9ybTogdHJhbnNsYXRlWCgtM3B4KTsgfQoKLmNvbnRpbnVlLXJvdyB7IGRpc3BsYXk6IGZsZXg7IGp1c3RpZnktY29udGVudDogZmxleC1lbmQ7IG1hcmdpbi10b3A6IDhweDsgfQouYnRuLWNvbnRpbnVlIHsKICBiYWNrZ3JvdW5kOiBsaW5lYXItZ3JhZGllbnQoMTM1ZGVnLCB2YXIoLS1wdXJwbGUpLCB2YXIoLS12aW9sZXQpKTsKICBjb2xvcjogd2hpdGU7IGJvcmRlcjogbm9uZTsgYm9yZGVyLXJhZGl1czogMTJweDsKICBwYWRkaW5nOiAxM3B4IDI4cHg7IGZvbnQtc2l6ZTogMTRweDsgZm9udC13ZWlnaHQ6IDYwMDsKICBmb250LWZhbWlseTogJ0RNIFNhbnMnLCBzYW5zLXNlcmlmOyBjdXJzb3I6IHBvaW50ZXI7CiAgYm94LXNoYWRvdzogMCA0cHggMTRweCByZ2JhKDkxLDQ1LDE0MiwwLjMpOyB0cmFuc2l0aW9uOiB2YXIoLS10cmFuc2l0aW9uKTsKfQouYnRuLWNvbnRpbnVlOmhvdmVyIHsgdHJhbnNmb3JtOiB0cmFuc2xhdGVZKC0ycHgpOyBib3gtc2hhZG93OiAwIDhweCAyMHB4IHJnYmEoOTEsNDUsMTQyLDAuNCk7IH0KCi5oaWRkZW4geyBkaXNwbGF5OiBub25lICFpbXBvcnRhbnQ7IH0KCi8qIOKUgOKUgCBDWUNMRSBESUFHUkFNIOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgCAqLwouY3ljbGUtZGlhZ3JhbS13cmFwcGVyIHsKICBiYWNrZ3JvdW5kOiB3aGl0ZTsgYm9yZGVyLXJhZGl1czogMjBweDsgcGFkZGluZzogMjBweDsKICBtYXJnaW4tYm90dG9tOiAyMHB4OyBib3gtc2hhZG93OiB2YXIoLS1zaGFkb3ctc20pOwogIGJvcmRlcjogMXB4IHNvbGlkIHJnYmEoMjE3LDE5OCwyNDAsMC40KTsKICB0ZXh0LWFsaWduOiBjZW50ZXI7Cn0KLmN5Y2xlLWRpYWdyYW0tdGl0bGUgeyBmb250LXNpemU6IDEycHg7IGZvbnQtd2VpZ2h0OiA3MDA7IGxldHRlci1zcGFjaW5nOiAxLjVweDsKICB0ZXh0LXRyYW5zZm9ybTogdXBwZXJjYXNlOyBjb2xvcjogdmFyKC0tdmlvbGV0KTsgbWFyZ2luLWJvdHRvbTogMTJweDsgfQoKQG1lZGlhIChtYXgtd2lkdGg6IDUyMHB4KSB7CiAgLnRpdGxlLWNhcmQgeyBwYWRkaW5nOiAzNnB4IDI0cHggMzJweDsgfQogIC5hbmF0b215LWxheW91dCB7IGZsZXgtZGlyZWN0aW9uOiBjb2x1bW47IH0KfQo8L3N0eWxlPgo8L2hlYWQ+Cjxib2R5Pgo8ZGl2IGNsYXNzPSJiZy1wYXR0ZXJuIj48L2Rpdj4KCjwhLS0g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIFRJVExFIFNDUkVFTiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgLS0+CjxkaXYgaWQ9InNjcmVlbi10aXRsZSIgY2xhc3M9InNjcmVlbiBhY3RpdmUiPgogIDxkaXYgY2xhc3M9InRpdGxlLWNhcmQiPgogICAgPGRpdiBjbGFzcz0iY2xpbmljLWljb24iPvCfqbo8L2Rpdj4KICAgIDxkaXYgY2xhc3M9InRpdGxlLWJhZGdlIj5DbGFzcyA3IMK3IE5DRVJUIEJpb2xvZ3k8L2Rpdj4KICAgIDxoMSBjbGFzcz0idGl0bGUtbWFpbiI+VGhlIEd5bmFlY29sb2dpc3QncyBDbGluaWM8L2gxPgogICAgPHAgY2xhc3M9InRpdGxlLXN1YiI+QSBiaW9sb2dpY2FsIGlucXVpcnkgZ2FtZSBhYm91dCB0aGUgbWVuc3RydWFsIGN5Y2xlIGFzIGEgdml0YWwgc2lnbiBvZiBoZWFsdGguIEd1aWRlIHlvdXIgd2F5IHRocm91Z2ggZm91ciBjbGluaWMgcm9vbXMgd2l0aCBhIHNwZWNpYWxpc3QgbWVudG9yLjwvcD4KCiAgICA8ZGl2IGNsYXNzPSJwaGFzZS1wcmV2aWV3Ij4KICAgICAgPGRpdiBjbGFzcz0icGhhc2UtY2hpcCBwMSI+PHNwYW4gY2xhc3M9ImNoaXAtZW1vamkiPvCfqbg8L3NwYW4+TWVuc3RydWFsPGJyPkRheXMgMeKAkzU8L2Rpdj4KICAgICAgPGRpdiBjbGFzcz0icGhhc2UtY2hpcCBwMiI+PHNwYW4gY2xhc3M9ImNoaXAtZW1vamkiPvCfjLE8L3NwYW4+Rm9sbGljdWxhcjxicj5EYXlzIDbigJMxMzwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJwaGFzZS1jaGlwIHAzIj48c3BhbiBjbGFzcz0iY2hpcC1lbW9qaSI+8J+lmjwvc3Bhbj5PdnVsYXRpb248YnI+RGF5IDE0PC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InBoYXNlLWNoaXAgcDQiPjxzcGFuIGNsYXNzPSJjaGlwLWVtb2ppIj7wn4yZPC9zcGFuPkx1dGVhbDxicj5EYXlzIDE14oCTMjg8L2Rpdj4KICAgIDwvZGl2PgogICAgPGJ1dHRvbiBjbGFzcz0iYnRuLXByaW1hcnkiIG9uY2xpY2s9InN0YXJ0R2FtZSgpIj5FbnRlciB0aGUgQ2xpbmljIOKGkjwvYnV0dG9uPgogIDwvZGl2Pgo8L2Rpdj4KCjwhLS0g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIEdBTUUgSEVBREVSIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAtLT4KPGhlYWRlciBjbGFzcz0iZ2FtZS1oZWFkZXIgaGlkZGVuIiBpZD0iZ2FtZS1oZWFkZXIiPgogIDxkaXYgY2xhc3M9ImhlYWRlci1sZWZ0Ij4KICAgIDxzcGFuIGNsYXNzPSJoZWFkZXItbG9nbyI+8J+pujwvc3Bhbj4KICAgIDxkaXY+CiAgICAgIDxkaXYgY2xhc3M9ImhlYWRlci10aXRsZSI+VGhlIEd5bmFlY29sb2dpc3QncyBDbGluaWM8L2Rpdj4KICAgICAgPGRpdiBjbGFzcz0iaGVhZGVyLXN1YnRpdGxlIiBpZD0iaGVhZGVyLXN1YnRpdGxlIj5DbGluaWMgTWFwPC9kaXY+CiAgICA8L2Rpdj4KICA8L2Rpdj4KICA8ZGl2IGNsYXNzPSJwcm9ncmVzcy1iYXItd3JhcCI+CiAgICA8ZGl2IGNsYXNzPSJwcm9ncmVzcy1iYXItZmlsbCIgaWQ9InByb2dyZXNzLWJhciIgc3R5bGU9IndpZHRoOjAlIj48L2Rpdj4KICA8L2Rpdj4KICA8ZGl2IGNsYXNzPSJ4cC1iYWRnZSI+4pqhIDxzcGFuIGlkPSJ4cC1kaXNwbGF5Ij4wPC9zcGFuPiBYUDwvZGl2Pgo8L2hlYWRlcj4KCjwhLS0g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIE1BUCBTQ1JFRU4g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIC0tPgo8ZGl2IGlkPSJzY3JlZW4tbWFwIiBjbGFzcz0ic2NyZWVuIj4KICA8ZGl2IGNsYXNzPSJtYXAtdGl0bGUiPgogICAgPGgyPkNob29zZSBZb3VyIENsaW5pYyBSb29tPC9oMj4KICAgIDxwPkNvbXBsZXRlIGVhY2ggcm9vbSBpbiBzZXF1ZW5jZSB0byB1bmxvY2sgdGhlIG5leHQgcGhhc2UuPC9wPgogIDwvZGl2PgogIDxkaXYgY2xhc3M9InJvb21zLWdyaWQiPgogICAgPGRpdiBjbGFzcz0icm9vbS1jYXJkIHAxIiBpZD0icm9vbS1jYXJkLTAiIG9uY2xpY2s9ImVudGVyTGV2ZWwoMCkiPgogICAgICA8ZGl2IGNsYXNzPSJyb29tLWljb24iPvCfqbg8L2Rpdj4KICAgICAgPGRpdiBjbGFzcz0icm9vbS1pbmZvIj4KICAgICAgICA8ZGl2IGNsYXNzPSJyb29tLXBoYXNlLWxhYmVsIj5MZXZlbCAxPC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0icm9vbS1uYW1lIj5NZW5zdHJ1YWwgUGhhc2U8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJyb29tLWRheXMiPkRheXMgMeKAkzUgwrcgRW5kb21ldHJpdW0gc2hlZGRpbmc8L2Rpdj4KICAgICAgPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InJvb20tc3RhdHVzIiBpZD0icm9vbS1zdGF0dXMtMCI+4pa2PC9kaXY+CiAgICA8L2Rpdj4KICAgIDxkaXYgY2xhc3M9InJvb20tY2FyZCBwMiBsb2NrZWQiIGlkPSJyb29tLWNhcmQtMSIgb25jbGljaz0iZW50ZXJMZXZlbCgxKSI+CiAgICAgIDxkaXYgY2xhc3M9InJvb20taWNvbiI+8J+MsTwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJyb29tLWluZm8iPgogICAgICAgIDxkaXYgY2xhc3M9InJvb20tcGhhc2UtbGFiZWwiPkxldmVsIDI8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJyb29tLW5hbWUiPkZvbGxpY3VsYXIgUGhhc2U8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJyb29tLWRheXMiPkRheXMgNuKAkzEzIMK3IEZTSCwgRXN0cm9nZW4gcmlzaW5nPC9kaXY+CiAgICAgIDwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJyb29tLXN0YXR1cyIgaWQ9InJvb20tc3RhdHVzLTEiPvCflJI8L2Rpdj4KICAgIDwvZGl2PgogICAgPGRpdiBjbGFzcz0icm9vbS1jYXJkIHAzIGxvY2tlZCIgaWQ9InJvb20tY2FyZC0yIiBvbmNsaWNrPSJlbnRlckxldmVsKDIpIj4KICAgICAgPGRpdiBjbGFzcz0icm9vbS1pY29uIj7wn6WaPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InJvb20taW5mbyI+CiAgICAgICAgPGRpdiBjbGFzcz0icm9vbS1waGFzZS1sYWJlbCI+TGV2ZWwgMzwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9InJvb20tbmFtZSI+T3Z1bGF0aW9uIFBoYXNlPC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0icm9vbS1kYXlzIj5EYXkgMTQgwrcgRWdnIHJlbGVhc2UsIExIIHN1cmdlPC9kaXY+CiAgICAgIDwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJyb29tLXN0YXR1cyIgaWQ9InJvb20tc3RhdHVzLTIiPvCflJI8L2Rpdj4KICAgIDwvZGl2PgogICAgPGRpdiBjbGFzcz0icm9vbS1jYXJkIHA0IGxvY2tlZCIgaWQ9InJvb20tY2FyZC0zIiBvbmNsaWNrPSJlbnRlckxldmVsKDMpIj4KICAgICAgPGRpdiBjbGFzcz0icm9vbS1pY29uIj7wn4yZPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InJvb20taW5mbyI+CiAgICAgICAgPGRpdiBjbGFzcz0icm9vbS1waGFzZS1sYWJlbCI+TGV2ZWwgNDwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9InJvb20tbmFtZSI+THV0ZWFsIFBoYXNlPC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0icm9vbS1kYXlzIj5EYXlzIDE14oCTMjggwrcgUHJvZ2VzdGVyb25lLCBDb3JwdXMgTHV0ZXVtPC9kaXY+CiAgICAgIDwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJyb29tLXN0YXR1cyIgaWQ9InJvb20tc3RhdHVzLTMiPvCflJI8L2Rpdj4KICAgIDwvZGl2PgogIDwvZGl2PgogIDxkaXYgY2xhc3M9ImxvZ2Jvb2stYnRuIj4KICAgIDxidXR0b24gY2xhc3M9ImJ0bi1zZWNvbmRhcnkiIG9uY2xpY2s9InNob3dMb2dib29rKCkiPvCfk5MgT3BlbiBDbGluaWNhbCBMb2dib29rICg8c3BhbiBpZD0ibG9nYm9vay1jb3VudCI+MDwvc3Bhbj4gZW50cmllcyk8L2J1dHRvbj4KICA8L2Rpdj4KPC9kaXY+Cgo8IS0tIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCBMRVZFTCBTQ1JFRU4g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIC0tPgo8ZGl2IGlkPSJzY3JlZW4tbGV2ZWwiIGNsYXNzPSJzY3JlZW4iPgogIDxkaXYgY2xhc3M9ImxldmVsLWNvbnRhaW5lciI+CiAgICA8YnV0dG9uIGNsYXNzPSJidG4tYmFjayIgb25jbGljaz0ic2hvd01hcCgpIj7ihpAgQmFjayB0byBDbGluaWM8L2J1dHRvbj4KCiAgICA8IS0tIFBoYXNlIEJhbm5lciAtLT4KICAgIDxkaXYgaWQ9InBoYXNlLWJhbm5lciIgY2xhc3M9InBoYXNlLWJhbm5lciBwMSIgc3R5bGU9Im1hcmdpbi10b3A6MTJweCI+CiAgICAgIDxkaXYgY2xhc3M9InBoYXNlLWJhbm5lci1pY29uIiBpZD0icGhhc2UtaWNvbiI+8J+puDwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJwaGFzZS1iYW5uZXItdGl0bGUiIGlkPSJwaGFzZS10aXRsZSI+TWVuc3RydWFsIFBoYXNlPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9InBoYXNlLWJhbm5lci1kYXlzIiBpZD0icGhhc2UtZGF5cyI+RGF5cyAx4oCTNTwvZGl2PgogICAgPC9kaXY+CgogICAgPCEtLSBTdGVwIDE6IE5QQyBJbnF1aXJ5IC0tPgogICAgPGRpdiBpZD0ic3RlcC1pbnF1aXJ5IiBjbGFzcz0ibnBjLWNhcmQiPgogICAgICA8ZGl2IGNsYXNzPSJucGMtaGVhZGVyIj4KICAgICAgICA8ZGl2IGNsYXNzPSJucGMtYXZhdGFyIj7wn5Gp4oCN4pqV77iPPC9kaXY+CiAgICAgICAgPGRpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9Im5wYy1uYW1lIj5Eci4gTWVlcmEgU2hhcm1hPC9kaXY+CiAgICAgICAgICA8ZGl2IGNsYXNzPSJucGMtcm9sZSI+R3luYWVjb2xvZ2lzdCAmYW1wOyBNZW50b3I8L2Rpdj4KICAgICAgICA8L2Rpdj4KICAgICAgPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9Im5wYy1idWJibGUiIGlkPSJucGMtaW50cm8tdGV4dCI+V2VsY29tZSB0byBSb29tIDEuPC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9Im5wYy1xdWVzdGlvbiIgaWQ9Im5wYy1xdWVzdGlvbiI+UXVlc3Rpb24gYXBwZWFycyBoZXJlLjwvZGl2PgogICAgPC9kaXY+CgogICAgPGRpdiBjbGFzcz0ib3B0aW9ucy1ncmlkIiBpZD0ib3B0aW9ucy1jb250YWluZXIiPjwvZGl2PgoKICAgIDxkaXYgY2xhc3M9ImZlZWRiYWNrLXBhbmVsIiBpZD0iZmVlZGJhY2stcGFuZWwiPgogICAgICA8ZGl2IGNsYXNzPSJmZWVkYmFjay10aXRsZSIgaWQ9ImZlZWRiYWNrLXRpdGxlIj7inIUgQ29ycmVjdCE8L2Rpdj4KICAgICAgPGRpdiBjbGFzcz0iZmVlZGJhY2stdGV4dCIgaWQ9ImZlZWRiYWNrLXRleHQiPjwvZGl2PgogICAgPC9kaXY+CgogICAgPCEtLSBTdGVwIDI6IE1pbmktZ2FtZSAoQW5hdG9taWNhbCBNYXBwaW5nIG9yIFNsaWRlcikgLS0+CiAgICA8ZGl2IGlkPSJzdGVwLW1pbmlnYW1lIiBjbGFzcz0iaGlkZGVuIj4KCiAgICAgIDwhLS0gQW5hdG9taWNhbCBNYXBwaW5nIChsZXZlbHMgMSAmIDMpIC0tPgogICAgICA8ZGl2IGlkPSJtaW5pZ2FtZS1hbmF0b215IiBjbGFzcz0ibWluaWdhbWUtY29udGFpbmVyIGhpZGRlbiI+CiAgICAgICAgPGRpdiBjbGFzcz0ibWluaWdhbWUtdGl0bGUiPvCfl7rvuI8gQW5hdG9taWNhbCBNYXBwaW5nPC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0ibWluaWdhbWUtaW5zdHJ1Y3Rpb24iPkRyYWcgZWFjaCBsYWJlbCB0byB0aGUgY29ycmVjdCBkcm9wIHpvbmUgdG8gbGFiZWwgdGhlIGZlbWFsZSByZXByb2R1Y3RpdmUgc3lzdGVtLjwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9ImFuYXRvbXktbGF5b3V0Ij4KICAgICAgICAgIDxkaXYgY2xhc3M9ImFuYXRvbXktZGlhZ3JhbSI+CiAgICAgICAgICAgIDwhLS0gU2ltcGxlIGNsaW5pY2FsIFNWRyBkaWFncmFtIC0tPgogICAgICAgICAgICA8c3ZnIHZpZXdCb3g9IjAgMCAyMDAgMjIwIiBmaWxsPSJub25lIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPgogICAgICAgICAgICAgIDwhLS0gVXRlcnVzIGJvZHkgLS0+CiAgICAgICAgICAgICAgPHBhdGggZD0iTTc1IDgwIFE3MCA2MCA4MCA1MCBRMTAwIDM1IDEyMCA1MCBRMTMwIDYwIDEyNSA4MCBMMTIwIDEzMCBRMTAwIDE0NSA4MCAxMzAgWiIKICAgICAgICAgICAgICAgIGZpbGw9IiNGOEJCRDkiIHN0cm9rZT0iI0MyMTg1QiIgc3Ryb2tlLXdpZHRoPSIyIi8+CiAgICAgICAgICAgICAgPCEtLSBDZXJ2aXggLS0+CiAgICAgICAgICAgICAgPHJlY3QgeD0iODgiIHk9IjEzMCIgd2lkdGg9IjI0IiBoZWlnaHQ9IjI4IiByeD0iNiIgZmlsbD0iI0Y0OEZCMSIgc3Ryb2tlPSIjQzIxODVCIiBzdHJva2Utd2lkdGg9IjEuNSIvPgogICAgICAgICAgICAgIDwhLS0gVmFnaW5hbCBjYW5hbCBpbmRpY2F0b3IgLS0+CiAgICAgICAgICAgICAgPGxpbmUgeDE9IjEwMCIgeTE9IjE1OCIgeDI9IjEwMCIgeTI9IjE3OCIgc3Ryb2tlPSIjQzIxODVCIiBzdHJva2Utd2lkdGg9IjEuNSIgc3Ryb2tlLWRhc2hhcnJheT0iNCwzIi8+CiAgICAgICAgICAgICAgPCEtLSBMZWZ0IEZhbGxvcGlhbiBUdWJlIC0tPgogICAgICAgICAgICAgIDxwYXRoIGQ9Ik03NSA3NSBRNTUgNjUgNDAgNTUgUTI4IDQ4IDIwIDU4IiBzdHJva2U9IiM3QjNGQjUiIHN0cm9rZS13aWR0aD0iMi41IiBmaWxsPSJub25lIiBzdHJva2UtbGluZWNhcD0icm91bmQiLz4KICAgICAgICAgICAgICA8IS0tIFJpZ2h0IEZhbGxvcGlhbiBUdWJlIC0tPgogICAgICAgICAgICAgIDxwYXRoIGQ9Ik0xMjUgNzUgUTE0NSA2NSAxNjAgNTUgUTE3MiA0OCAxODAgNTgiIHN0cm9rZT0iIzdCM0ZCNSIgc3Ryb2tlLXdpZHRoPSIyLjUiIGZpbGw9Im5vbmUiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgogICAgICAgICAgICAgIDwhLS0gTGVmdCBPdmFyeSAtLT4KICAgICAgICAgICAgICA8ZWxsaXBzZSBjeD0iMTYiIGN5PSI2MiIgcng9IjEyIiByeT0iOSIgZmlsbD0iI0JCREVGQiIgc3Ryb2tlPSIjMTU2NUMwIiBzdHJva2Utd2lkdGg9IjEuNSIvPgogICAgICAgICAgICAgIDwhLS0gUmlnaHQgT3ZhcnkgLS0+CiAgICAgICAgICAgICAgPGVsbGlwc2UgY3g9IjE4NCIgY3k9IjYyIiByeD0iMTIiIHJ5PSI5IiBmaWxsPSIjQkJERUZCIiBzdHJva2U9IiMxNTY1QzAiIHN0cm9rZS13aWR0aD0iMS41Ii8+CiAgICAgICAgICAgICAgPCEtLSBFbmRvbWV0cml1bSBsaW5pbmcgKGlubmVyKSAtLT4KICAgICAgICAgICAgICA8cGF0aCBkPSJNODMgODIgUTgyIDY4IDg4IDYwIFExMDAgNTAgMTEyIDYwIFExMTggNjggMTE3IDgyIEwxMTMgMTIyIFExMDAgMTMzIDg3IDEyMiBaIgogICAgICAgICAgICAgICAgZmlsbD0iI0ZDRTRFQyIgc3Ryb2tlPSIjRTkxRTYzIiBzdHJva2Utd2lkdGg9IjEiIHN0cm9rZS1kYXNoYXJyYXk9IjMsMiIvPgogICAgICAgICAgICAgIDwhLS0gTGFiZWxzIC0tPgogICAgICAgICAgICAgIDx0ZXh0IHg9IjE2IiB5PSI4NSIgZm9udC1zaXplPSI3IiBmaWxsPSIjMTU2NUMwIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIiBmb250LWZhbWlseT0iRE0gU2FucyI+QTwvdGV4dD4KICAgICAgICAgICAgICA8dGV4dCB4PSIxODQiIHk9Ijg1IiBmb250LXNpemU9IjciIGZpbGw9IiMxNTY1QzAiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtZmFtaWx5PSJETSBTYW5zIj5CPC90ZXh0PgogICAgICAgICAgICAgIDx0ZXh0IHg9IjEwMCIgeT0iMTA1IiBmb250LXNpemU9IjciIGZpbGw9IiNDMjE4NUIiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtZmFtaWx5PSJETSBTYW5zIj5DPC90ZXh0PgogICAgICAgICAgICAgIDx0ZXh0IHg9IjEwMCIgeT0iMTQ4IiBmb250LXNpemU9IjciIGZpbGw9IiM3QjNGQjUiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtZmFtaWx5PSJETSBTYW5zIj5EPC90ZXh0PgogICAgICAgICAgICAgIDx0ZXh0IHg9IjEwMCIgeT0iMTc2IiBmb250LXNpemU9IjciIGZpbGw9IiM1NTUiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtZmFtaWx5PSJETSBTYW5zIj5FPC90ZXh0PgogICAgICAgICAgICAgIDwhLS0gVHViZSBsYWJlbHMgLS0+CiAgICAgICAgICAgICAgPHRleHQgeD0iNDUiIHk9IjQ1IiBmb250LXNpemU9IjYuNSIgZmlsbD0iIzdCM0ZCNSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZm9udC1mYW1pbHk9IkRNIFNhbnMiPuKGkFR1YmU8L3RleHQ+CiAgICAgICAgICAgICAgPHRleHQgeD0iMTU1IiB5PSI0NSIgZm9udC1zaXplPSI2LjUiIGZpbGw9IiM3QjNGQjUiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtZmFtaWx5PSJETSBTYW5zIj5UdWJl4oaSPC90ZXh0PgogICAgICAgICAgICA8L3N2Zz4KICAgICAgICAgIDwvZGl2PgogICAgICAgICAgPGRpdj4KICAgICAgICAgICAgPGRpdiBjbGFzcz0iZHJvcC16b25lcyIgaWQ9ImRyb3Atem9uZXMtY29udGFpbmVyIj48L2Rpdj4KICAgICAgICAgIDwvZGl2PgogICAgICAgIDwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9ImRyYWctbGFiZWxzIiBpZD0iZHJhZy1sYWJlbHMtY29udGFpbmVyIj48L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJmZWVkYmFjay1wYW5lbCIgaWQ9ImFuYXRvbXktZmVlZGJhY2siIHN0eWxlPSJtYXJnaW4tdG9wOjE0cHgiPjwvZGl2PgogICAgICA8L2Rpdj4KCiAgICAgIDwhLS0gSG9ybW9uZSBTbGlkZXIgKGxldmVscyAyICYgNCkgLS0+CiAgICAgIDxkaXYgaWQ9Im1pbmlnYW1lLXNsaWRlciIgY2xhc3M9Im1pbmlnYW1lLWNvbnRhaW5lciBoaWRkZW4iPgogICAgICAgIDxkaXYgY2xhc3M9Im1pbmlnYW1lLXRpdGxlIj7impfvuI8gSG9ybW9uZSBCYWxhbmNpbmcgU2xpZGVyPC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0ibWluaWdhbWUtaW5zdHJ1Y3Rpb24iIGlkPSJzbGlkZXItaW5zdHJ1Y3Rpb24iPkFkanVzdCB0aGUgaG9ybW9uZSBsZXZlbHMgdG8gc2VlIGhvdyB0aGV5IGFmZmVjdCB0aGUgZW5kb21ldHJpdW0gaW4gcmVhbCB0aW1lLiBUaGVuIGFuc3dlciB0aGUgcG9wIHF1aXouPC9kaXY+CgogICAgICAgIDxkaXYgY2xhc3M9InNsaWRlci1jb250YWluZXIiPgogICAgICAgICAgPGRpdiBjbGFzcz0iaG9ybW9uZS1yb3ciPgogICAgICAgICAgICA8ZGl2IGNsYXNzPSJob3Jtb25lLW5hbWUiPvCfqbcgRXN0cm9nZW48L2Rpdj4KICAgICAgICAgICAgPGlucHV0IHR5cGU9InJhbmdlIiBjbGFzcz0iaG9ybW9uZS1zbGlkZXIgZXN0cm9nZW4iIGlkPSJlc3Ryb2dlbi1zbGlkZXIiIG1pbj0iMCIgbWF4PSIxMDAiIHZhbHVlPSIyMCIgb25pbnB1dD0idXBkYXRlU2xpZGVycygpIj4KICAgICAgICAgICAgPGRpdiBjbGFzcz0iaG9ybW9uZS12YWx1ZSIgaWQ9ImVzdHJvZ2VuLXZhbCI+MjAlPC9kaXY+CiAgICAgICAgICA8L2Rpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9Imhvcm1vbmUtcm93IiBpZD0icHJvZ2VzdGVyb25lLXJvdyI+CiAgICAgICAgICAgIDxkaXYgY2xhc3M9Imhvcm1vbmUtbmFtZSI+8J+SmyBQcm9nZXN0ZXJvbmU8L2Rpdj4KICAgICAgICAgICAgPGlucHV0IHR5cGU9InJhbmdlIiBjbGFzcz0iaG9ybW9uZS1zbGlkZXIgcHJvZ2VzdGVyb25lIiBpZD0icHJvZ2VzdGVyb25lLXNsaWRlciIgbWluPSIwIiBtYXg9IjEwMCIgdmFsdWU9IjEwIiBvbmlucHV0PSJ1cGRhdGVTbGlkZXJzKCkiPgogICAgICAgICAgICA8ZGl2IGNsYXNzPSJob3Jtb25lLXZhbHVlIiBpZD0icHJvZ2VzdGVyb25lLXZhbCI+MTAlPC9kaXY+CiAgICAgICAgICA8L2Rpdj4KICAgICAgICA8L2Rpdj4KCiAgICAgICAgPGRpdiBjbGFzcz0idXRlcnVzLXZpeiI+CiAgICAgICAgICA8ZGl2IGNsYXNzPSJ1dGVydXMtdml6LXRpdGxlIj5FbmRvbWV0cml1bSBUaGlja25lc3M8L2Rpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9ImVuZG9tZXRyaXVtLXZpc3VhbCI+CiAgICAgICAgICAgIDxzdmcgaWQ9InV0ZXJ1cy1zdmciIHZpZXdCb3g9IjAgMCAxNjAgMTYwIiB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciPgogICAgICAgICAgICAgIDwhLS0gT3V0ZXIgdXRlcnVzIC0tPgogICAgICAgICAgICAgIDxwYXRoIGQ9Ik00MCA1NSBRMzUgMzUgNTUgMjIgUTgwIDEwIDEwNSAyMiBRMTI1IDM1IDEyMCA1NSBMMTE1IDExMCBRODAgMTMwIDQ1IDExMCBaIiBmaWxsPSIjRkNFNEVDIiBzdHJva2U9IiNFOTFFNjMiIHN0cm9rZS13aWR0aD0iMiIvPgogICAgICAgICAgICAgIDwhLS0gRW5kb21ldHJpdW0gZHluYW1pYyBsYXllciAtLT4KICAgICAgICAgICAgICA8cGF0aCBpZD0iZW5kby1sYXllciIgZD0iTTU1IDU4IFE1MiA0MiA2MiAzMiBRODAgMjIgOTggMzIgUTEwOCA0MiAxMDUgNTggTDEwMSAxMDMgUTgwIDExOCA1OSAxMDMgWiIgZmlsbD0iI0Y0OEZCMSIgc3Ryb2tlPSIjQzIxODVCIiBzdHJva2Utd2lkdGg9IjEuNSIgb3BhY2l0eT0iMC41Ii8+CiAgICAgICAgICAgICAgPCEtLSBMYWJlbCAtLT4KICAgICAgICAgICAgICA8dGV4dCB4PSI4MCIgeT0iNzUiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGZvbnQtc2l6ZT0iOSIgZmlsbD0iIzg4MEU0RiIgZm9udC1mYW1pbHk9IkRNIFNhbnMiIGZvbnQtd2VpZ2h0PSI2MDAiPkVuZG9tZXRyaXVtPC90ZXh0PgogICAgICAgICAgICA8L3N2Zz4KICAgICAgICAgIDwvZGl2PgogICAgICAgICAgPGRpdiBpZD0iZW5kby1zdGF0dXMiIHN0eWxlPSJmb250LXNpemU6MTNweDtjb2xvcjp2YXIoLS12aW9sZXQpO2ZvbnQtd2VpZ2h0OjYwMDttYXJnaW4tdG9wOjhweCI+VGhpbiAobG93IGhvcm1vbmVzKTwvZGl2PgogICAgICAgIDwvZGl2PgoKICAgICAgICA8IS0tIFNsaWRlciBwb3AgcXVpeiAtLT4KICAgICAgICA8ZGl2IGlkPSJzbGlkZXItcXVpeiIgY2xhc3M9ImhpZGRlbiI+CiAgICAgICAgICA8ZGl2IGNsYXNzPSJxdWl6LXEtbnVtYmVyIj7impfvuI8gSE9STU9ORSBQT1AgUVVJWjwvZGl2PgogICAgICAgICAgPGRpdiBjbGFzcz0icXVpei1xLXRleHQiIGlkPSJzbGlkZXItcXVpei1xIj48L2Rpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9Im9wdGlvbnMtZ3JpZCIgaWQ9InNsaWRlci1vcHRpb25zIj48L2Rpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9ImZlZWRiYWNrLXBhbmVsIiBpZD0ic2xpZGVyLWZlZWRiYWNrIj48L2Rpdj4KICAgICAgICA8L2Rpdj4KICAgICAgPC9kaXY+CgogICAgPC9kaXY+CgogICAgPCEtLSBDb250aW51ZSBidXR0b24gLS0+CiAgICA8ZGl2IGNsYXNzPSJjb250aW51ZS1yb3cgaGlkZGVuIiBpZD0iY29udGludWUtcm93Ij4KICAgICAgPGJ1dHRvbiBjbGFzcz0iYnRuLWNvbnRpbnVlIiBpZD0iY29udGludWUtYnRuIiBvbmNsaWNrPSJjb250aW51ZUxldmVsKCkiPkNvbnRpbnVlIOKGkjwvYnV0dG9uPgogICAgPC9kaXY+CiAgPC9kaXY+CjwvZGl2PgoKPCEtLSDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgTE9HQk9PSyBTQ1JFRU4g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIC0tPgo8ZGl2IGlkPSJzY3JlZW4tbG9nYm9vayIgY2xhc3M9InNjcmVlbiI+CiAgPGRpdiBjbGFzcz0ibG9nYm9vay1jb250YWluZXIiPgogICAgPGJ1dHRvbiBjbGFzcz0iYnRuLWJhY2siIG9uY2xpY2s9InNob3dNYXAoKSI+4oaQIEJhY2sgdG8gQ2xpbmljPC9idXR0b24+CiAgICA8ZGl2IGNsYXNzPSJsb2dib29rLWhlYWRlciIgc3R5bGU9Im1hcmdpbi10b3A6MTJweCI+CiAgICAgIDxoMj7wn5OTIENsaW5pY2FsIExvZ2Jvb2s8L2gyPgogICAgICA8cD5LZXkgZmFjdHMgcmVjb3JkZWQgZnJvbSB5b3VyIGNvbnZlcnNhdGlvbnMgd2l0aCBEci4gU2hhcm1hPC9wPgogICAgPC9kaXY+CiAgICA8ZGl2IGlkPSJsb2dib29rLWVudHJpZXMiPjwvZGl2PgogIDwvZGl2Pgo8L2Rpdj4KCjwhLS0g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIFFVSVogU0NSRUVOIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAtLT4KPGRpdiBpZD0ic2NyZWVuLXF1aXoiIGNsYXNzPSJzY3JlZW4iPgogIDxkaXYgY2xhc3M9InF1aXotY29udGFpbmVyIj4KICAgIDxidXR0b24gY2xhc3M9ImJ0bi1iYWNrIiBvbmNsaWNrPSJzaG93TWFwKCkiPuKGkCBCYWNrIHRvIENsaW5pYzwvYnV0dG9uPgogICAgPGRpdiBjbGFzcz0icXVpei1oZWFkZXIiIHN0eWxlPSJtYXJnaW4tdG9wOjEycHgiPgogICAgICA8aDI+8J+PpSBDbGluaWNhbCBSZXZpZXcgUXVpejwvaDI+CiAgICAgIDxwIHN0eWxlPSJjb2xvcjp2YXIoLS1ncmF5KTtmb250LXNpemU6MTRweDttYXJnaW4tdG9wOjZweCI+MTAgcXVlc3Rpb25zIMK3IFBhc3MgNy8xMCB0byBlYXJuIHlvdXIgY2VydGlmaWNhdGU8L3A+CiAgICA8L2Rpdj4KICAgIDxkaXYgY2xhc3M9InF1aXotcHJvZ3Jlc3MiIGlkPSJxdWl6LXByb2dyZXNzIj48L2Rpdj4KICAgIDxkaXYgaWQ9InF1aXotY2FyZC13cmFwIj48L2Rpdj4KICA8L2Rpdj4KPC9kaXY+Cgo8IS0tIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCBDRVJUSUZJQ0FURSBTQ1JFRU4g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQIC0tPgo8ZGl2IGlkPSJzY3JlZW4tY2VydCIgY2xhc3M9InNjcmVlbiI+CiAgPGRpdiBjbGFzcz0iY2VydC1jYXJkIj4KICAgIDxkaXYgY2xhc3M9ImNlcnQtdHJvcGh5Ij7wn4+GPC9kaXY+CiAgICA8ZGl2IGNsYXNzPSJjZXJ0LXRpdGxlIj5NZW5zdHJ1YWwgSGVhbHRoIExpdGVyYWN5IENlcnRpZmljYXRlPC9kaXY+CiAgICA8ZGl2IGNsYXNzPSJjZXJ0LW5hbWUtbGFiZWwiPkNsYXNzIDcgQmlvbG9naXN0PC9kaXY+CiAgICA8ZGl2IGNsYXNzPSJjZXJ0LXN1YnRpdGxlIj5oYXMgc3VjY2Vzc2Z1bGx5IGNvbXBsZXRlZDwvZGl2PgogICAgPGRpdiBjbGFzcz0iY2VydC1kaXZpZGVyIj48L2Rpdj4KICAgIDxwIHN0eWxlPSJmb250LWZhbWlseTonTG9yYScsc2VyaWY7Zm9udC1zaXplOjE4cHg7Zm9udC13ZWlnaHQ6NjAwO2NvbG9yOnZhcigtLXB1cnBsZSk7bWFyZ2luLWJvdHRvbToyMHB4Ij5UaGUgR3luYWVjb2xvZ2lzdCdzIENsaW5pYzxicj48c3BhbiBzdHlsZT0iZm9udC1zaXplOjE0cHg7Zm9udC13ZWlnaHQ6NDAwO2NvbG9yOnZhcigtLWdyYXkpIj5NZW5zdHJ1YWwgQ3ljbGUgQmlvbG9naWNhbCBJbnF1aXJ5IEdhbWU8L3NwYW4+PC9wPgogICAgPGRpdiBjbGFzcz0iY2VydC1jb21wZXRlbmNpZXMiPgogICAgICA8aDQ+Q29tcGV0ZW5jaWVzIERlbW9uc3RyYXRlZDwvaDQ+CiAgICAgIDx1bD4KICAgICAgICA8bGk+SWRlbnRpZmllZCBhbmQgc2VxdWVuY2VkIHRoZSBmb3VyIHBoYXNlcyBvZiB0aGUgbWVuc3RydWFsIGN5Y2xlPC9saT4KICAgICAgICA8bGk+RGVzY3JpYmVkIHRoZSByb2xlcyBvZiBFc3Ryb2dlbiwgUHJvZ2VzdGVyb25lLCBGU0gsIGFuZCBMSDwvbGk+CiAgICAgICAgPGxpPkV4cGxhaW5lZCB0aGUgZnVuY3Rpb24gb2YgdGhlIEVuZG9tZXRyaXVtPC9saT4KICAgICAgICA8bGk+Q29ycmVjdGx5IGxhYmVsbGVkIHRoZSBmZW1hbGUgcmVwcm9kdWN0aXZlIHN5c3RlbSBhbmF0b215PC9saT4KICAgICAgICA8bGk+QXBwbGllZCBtZW5zdHJ1YWwgaHlnaWVuZSBrbm93bGVkZ2UgaW5jbHVkaW5nIFRTUyBwcmV2ZW50aW9uPC9saT4KICAgICAgPC91bD4KICAgIDwvZGl2PgogICAgPGRpdiBjbGFzcz0iY2VydC1zY29yZSIgaWQ9ImNlcnQtc2NvcmUiPuKAlDwvZGl2PgogICAgPGRpdiBjbGFzcz0iY2VydC1zY29yZS1sYWJlbCI+RmluYWwgU2NvcmU8L2Rpdj4KICAgIDxkaXYgY2xhc3M9ImNlcnQtbmNlcnQiPkN1cnJpY3VsdW0gQWxpZ25tZW50OiBOQ0VSVCBDbGFzcyA3IFNjaWVuY2U8YnI+QWRvbGVzY2VuY2U6IEEgU3RhZ2Ugb2YgR3Jvd3RoIGFuZCBDaGFuZ2U8L2Rpdj4KICAgIDxidXR0b24gY2xhc3M9ImJ0bi1wcmltYXJ5IiBzdHlsZT0ibWFyZ2luLXRvcDoyOHB4IiBvbmNsaWNrPSJyZXN0YXJ0R2FtZSgpIj7wn5SEIFBsYXkgQWdhaW48L2J1dHRvbj4KICA8L2Rpdj4KPC9kaXY+Cgo8c2NyaXB0PgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIEdBTUUgREFUQQovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKY29uc3QgTEVWRUxTID0gWwogIHsKICAgIGlkOiAwLCBwaGFzZUNsYXNzOiAicDEiLCBpY29uOiAi8J+puCIsCiAgICB0aXRsZTogIk1lbnN0cnVhbCBQaGFzZSIsIGRheXM6ICJEYXlzIDHigJM1IiwKICAgIG5wY0ludHJvOiAiV2VsY29tZSB0byBSb29tIDEgb2YgdGhlIGNsaW5pYy4gRHVyaW5nIHRoZSBtZW5zdHJ1YWwgcGhhc2UsIHlvdXIgYm9keSBpcyByZXNldHRpbmcgZm9yIGEgbmV3IGN5Y2xlLiBMZXQncyB1bmRlcnN0YW5kIGV4YWN0bHkgd2hhdCBpcyBoYXBwZW5pbmcgaW5zaWRlIHRoZSB1dGVydXMgcmlnaHQgbm93LiIsCiAgICBxdWVzdGlvbjogIldoZW4gYW4gZWdnIGlzIG5vdCBmZXJ0aWxpc2VkLCB3aGljaCBsYXllciBvZiB0aGUgdXRlcnVzIGlzIHNoZWQgdGhyb3VnaCB0aGUgdmFnaW5hPyIsCiAgICBvcHRpb25zOiBbIk15b21ldHJpdW0iLCAiRW5kb21ldHJpdW0iLCAiUGVyaW1ldHJpdW0iLCAiRmFsbG9waWFuIGxpbmluZyJdLAogICAgY29ycmVjdDogMSwKICAgIGZlZWRiYWNrOiB7CiAgICAgIGNvcnJlY3Q6ICLinIUgRXhhY3RseSByaWdodCEgVGhlIEVuZG9tZXRyaXVtIOKAlCB0aGUgaW5uZXIgbXVjb3NhbCBsaW5pbmcgb2YgdGhlIHV0ZXJ1cyDigJQgaXMgc2hlZCBiZWNhdXNlIG5vIGZlcnRpbGlzZWQgZWdnIGhhcyBpbXBsYW50ZWQuIFRoaXMgc2hlZGRpbmcgYXBwZWFycyBhcyBtZW5zdHJ1YWwgYmxvb2QgKGJsb29kICsgdGlzc3VlKSBmbG93aW5nIG91dCB0aHJvdWdoIHRoZSB2YWdpbmEgb3ZlciAz4oCTNyBkYXlzLiBCb3RoIEVzdHJvZ2VuIGFuZCBQcm9nZXN0ZXJvbmUgYXJlIGF0IHRoZWlyIGxvd2VzdCByaWdodCBub3cuIiwKICAgICAgaW5jb3JyZWN0OiAi8J+SoSBUaGUgY29ycmVjdCBhbnN3ZXIgaXMgdGhlIEVuZG9tZXRyaXVtIOKAlCB0aGUgaW5uZXJtb3N0IGxpbmluZyBsYXllciBvZiB0aGUgdXRlcnVzLiBUaGUgTXlvbWV0cml1bSBpcyB0aGUgbXVzY3VsYXIgb3V0ZXIgd2FsbC4gVGhlIEVuZG9tZXRyaXVtIHRoaWNrZW5zIGVhY2ggY3ljbGUgYW5kIGlzIHNoZWQgd2hlbiBubyBmZXJ0aWxpc2F0aW9uIG9jY3Vycy4iCiAgICB9LAogICAgbWluaWdhbWU6ICJhbmF0b215IiwKICAgIGxvZ2Jvb2tFbnRyeTogeyBsYWJlbDogIkxldmVsIDEg4oCUIE1lbnN0cnVhbCBQaGFzZSIsIHRleHQ6ICJUaGUgPHN0cm9uZz5FbmRvbWV0cml1bTwvc3Ryb25nPiBpcyB0aGUgaW5uZXIgbGluaW5nIG9mIHRoZSB1dGVydXMsIHNoZWQgZHVyaW5nIG1lbnN0cnVhdGlvbi4gTWVuc3RydWFsIGJsZWVkaW5nIGxhc3RzIDPigJM3IGRheXMuIEVzdHJvZ2VuIGFuZCBQcm9nZXN0ZXJvbmUgYXJlIGF0IHRoZWlyIGxvd2VzdC4gQXZlcmFnZSBjeWNsZTogPHN0cm9uZz4yMeKAkzQ1IGRheXM8L3N0cm9uZz4gZm9yIGFkb2xlc2NlbnRzLiBDaGFuZ2Ugc2FuaXRhcnkgcHJvZHVjdHMgZXZlcnkgPHN0cm9uZz404oCTOCBob3Vyczwvc3Ryb25nPiB0byBwcmV2ZW50IFRTUy4iIH0KICB9LAogIHsKICAgIGlkOiAxLCBwaGFzZUNsYXNzOiAicDIiLCBpY29uOiAi8J+MsSIsCiAgICB0aXRsZTogIkZvbGxpY3VsYXIgUGhhc2UiLCBkYXlzOiAiRGF5cyA24oCTMTMiLAogICAgbnBjSW50cm86ICJXZWxjb21lIHRvIFJvb20gMi4gVGhlIGJvZHkgaGFzIGZpbmlzaGVkIG1lbnN0cnVhdGlvbiBhbmQgaXMgbm93IHByZXBhcmluZyBhIG5ldyBlZ2cuIEEga2V5IGhvcm1vbmUgaXMgc2lnbmFsbGluZyB0aGUgdXRlcmluZSBsaW5pbmcgdG8gcmVidWlsZC4gQ2FuIHlvdSBpZGVudGlmeSBpdD8iLAogICAgcXVlc3Rpb246ICJXaGljaCBob3Jtb25lIGlzIHJlc3BvbnNpYmxlIGZvciBzaWduYWxsaW5nIHRoZSB1dGVyaW5lIGxpbmluZyB0byB0aGlja2VuIGFuZCBwcmVwYXJlIGZvciBhIHBvdGVudGlhbCBwcmVnbmFuY3k/IiwKICAgIG9wdGlvbnM6IFsiUHJvZ2VzdGVyb25lIiwgIkZTSCIsICJFc3Ryb2dlbiIsICJMSCJdLAogICAgY29ycmVjdDogMiwKICAgIGZlZWRiYWNrOiB7CiAgICAgIGNvcnJlY3Q6ICLinIUgQ29ycmVjdCEgRXN0cm9nZW4g4oCUIHByb2R1Y2VkIGJ5IHRoZSBkZXZlbG9waW5nIGZvbGxpY2xlIOKAlCBzaWduYWxzIHRoZSBFbmRvbWV0cml1bSB0byB0aGlja2VuIGFuZCByZXBhaXIgYWZ0ZXIgbWVuc3RydWF0aW9uLiBGU0ggZnJvbSB0aGUgUGl0dWl0YXJ5IEdsYW5kIHRyaWdnZXJzIGZvbGxpY2xlIG1hdHVyYXRpb24sIHdoaWNoIGNhdXNlcyBFc3Ryb2dlbiB0byByaXNlLiBBcyBFc3Ryb2dlbiBwZWFrcyBuZWFyIERheSAxMywgaXQgdHJpZ2dlcnMgYW4gTEggc3VyZ2UuIiwKICAgICAgaW5jb3JyZWN0OiAi8J+SoSBUaGUgYW5zd2VyIGlzIEVzdHJvZ2VuLiBXaGlsZSBGU0ggaW5pdGlhdGVzIGZvbGxpY2xlIGRldmVsb3BtZW50LCBpdCBpcyBFc3Ryb2dlbiAocHJvZHVjZWQgYnkgdGhlIG1hdHVyaW5nIGZvbGxpY2xlKSB0aGF0IGRpcmVjdGx5IHNpZ25hbHMgdGhlIGVuZG9tZXRyaWFsIGxpbmluZyB0byB0aGlja2VuLiBQcm9nZXN0ZXJvbmUgY29tZXMgbGF0ZXIgaW4gdGhlIEx1dGVhbCBQaGFzZS4iCiAgICB9LAogICAgbWluaWdhbWU6ICJzbGlkZXIiLAogICAgc2xpZGVyRm9jdXM6ICJlc3Ryb2dlbiIsCiAgICBzbGlkZXJJbnN0cnVjdGlvbjogIkRyYWcgdGhlIEVzdHJvZ2VuIHNsaWRlciB1cCB0byBEYXlzIDbigJMxMyBsZXZlbHMgKGFyb3VuZCA3MCUpLiBXYXRjaCBob3cgdGhlIGVuZG9tZXRyaXVtIHRoaWNrZW5zIGluIHJlYWwgdGltZS4iLAogICAgc2xpZGVyUXVpejogewogICAgICBxdWVzdGlvbjogIkFzIEVzdHJvZ2VuIHJpc2VzIGR1cmluZyB0aGUgRm9sbGljdWxhciBQaGFzZSwgd2hhdCBoYXBwZW5zIHRvIHRoZSBFbmRvbWV0cml1bT8iLAogICAgICBvcHRpb25zOiBbIkl0IHRoaW5zIGFuZCBzaGVkcyIsICJJdCB0aGlja2VucyBhbmQgcmVidWlsZHMiLCAiSXQgc3RheXMgdW5jaGFuZ2VkIiwgIkl0IHByb2R1Y2VzIEZTSCJdLAogICAgICBjb3JyZWN0OiAxLAogICAgICBmZWVkYmFjazogIuKchSBDb3JyZWN0ISBSaXNpbmcgRXN0cm9nZW4gc2lnbmFscyB0aGUgRW5kb21ldHJpdW0gdG8gZ3JvdyB0aGlja2VyIOKAlCBwcmVwYXJpbmcgdGhlIHV0ZXJ1cyBpbiBjYXNlIGEgZmVydGlsaXNlZCBlZ2cgYXJyaXZlcy4gVGhpcyBpcyB0aGUgcmVwYWlyIHBoYXNlIGFmdGVyIG1lbnN0cnVhdGlvbi4iCiAgICB9LAogICAgbG9nYm9va0VudHJ5OiB7IGxhYmVsOiAiTGV2ZWwgMiDigJQgRm9sbGljdWxhciBQaGFzZSIsIHRleHQ6ICI8c3Ryb25nPkZTSDwvc3Ryb25nPiAoRm9sbGljbGUtU3RpbXVsYXRpbmcgSG9ybW9uZSkgZnJvbSB0aGUgUGl0dWl0YXJ5IEdsYW5kIHN0aW11bGF0ZXMgZm9sbGljbGUgbWF0dXJhdGlvbi4gVGhlIG1hdHVyaW5nIGZvbGxpY2xlIHNlY3JldGVzIDxzdHJvbmc+RXN0cm9nZW48L3N0cm9uZz4sIHdoaWNoIHNpZ25hbHMgdGhlIEVuZG9tZXRyaXVtIHRvIHRoaWNrZW4uIEZTSCByaXNlcyDihpIgRXN0cm9nZW4gcmlzZXMg4oaSIEVuZG9tZXRyaXVtIHRoaWNrZW5zLiIgfQogIH0sCiAgewogICAgaWQ6IDIsIHBoYXNlQ2xhc3M6ICJwMyIsIGljb246ICLwn6WaIiwKICAgIHRpdGxlOiAiT3Z1bGF0aW9uIFBoYXNlIiwgZGF5czogIkRheSAxNCIsCiAgICBucGNJbnRybzogIldlbGNvbWUgdG8gUm9vbSAzIOKAlCB0aGUgbW9zdCBmZXJ0aWxlIG1vbWVudCBvZiB0aGUgY3ljbGUuIEFuIExIIHN1cmdlIGZyb20gdGhlIFBpdHVpdGFyeSBHbGFuZCBpcyBhYm91dCB0byB0cmlnZ2VyIGEgcmVtYXJrYWJsZSBldmVudC4gTGV0J3MgcGlucG9pbnQgZXhhY3RseSB3aGVuIHRoaXMgaGFwcGVucy4iLAogICAgcXVlc3Rpb246ICJPbiB3aGljaCBkYXkgb2YgYSBzdGFuZGFyZCAyOC1kYXkgY3ljbGUgZG9lcyB0aGUgb3ZhcnkgdHlwaWNhbGx5IHJlbGVhc2UgYSBtYXR1cmUgZWdnIGNlbGw/IiwKICAgIG9wdGlvbnM6IFsiRGF5IDEiLCAiRGF5IDciLCAiRGF5IDE0IiwgIkRheSAyMSJdLAogICAgY29ycmVjdDogMiwKICAgIGZlZWRiYWNrOiB7CiAgICAgIGNvcnJlY3Q6ICLinIUgUGVyZmVjdCEgT3Z1bGF0aW9uIG9jY3VycyBhcm91bmQgRGF5IDE0LiBBbiBMSCAoTHV0ZWluaXNpbmcgSG9ybW9uZSkgc3VyZ2UgY2F1c2VzIHRoZSBkb21pbmFudCBmb2xsaWNsZSB0byBydXB0dXJlIGFuZCByZWxlYXNlIGEgbWF0dXJlIGVnZyAob3Z1bSkgaW50byB0aGUgRmFsbG9waWFuIHR1YmUuIFRoZSBlZ2cgY2FuIGJlIGZlcnRpbGlzZWQgd2l0aGluIDEy4oCTMjQgaG91cnMuIEFmdGVyIHJlbGVhc2UsIHRoZSBydXB0dXJlZCBmb2xsaWNsZSBiZWNvbWVzIHRoZSBDb3JwdXMgTHV0ZXVtLiIsCiAgICAgIGluY29ycmVjdDogIvCfkqEgVGhlIGFuc3dlciBpcyBEYXkgMTQuIFRoaXMgaXMgd2hlbiB0aGUgTEggc3VyZ2UgdHJpZ2dlcnMgdGhlIGRvbWluYW50IGZvbGxpY2xlIHRvIHJlbGVhc2UgdGhlIG1hdHVyZSBlZ2cgKG92dW0pIGludG8gdGhlIEZhbGxvcGlhbiB0dWJlLiBJdCBpcyB0aGUgbW9zdCBmZXJ0aWxlIHBvaW50IG9mIHRoZSAyOC1kYXkgY3ljbGUuIgogICAgfSwKICAgIG1pbmlnYW1lOiAiYW5hdG9teSIsCiAgICBsb2dib29rRW50cnk6IHsgbGFiZWw6ICJMZXZlbCAzIOKAlCBPdnVsYXRpb24gUGhhc2UiLCB0ZXh0OiAiPHN0cm9uZz5PdnVsYXRpb248L3N0cm9uZz4gb2NjdXJzIG9uIERheSAxNC4gQW4gPHN0cm9uZz5MSCBzdXJnZTwvc3Ryb25nPiBmcm9tIHRoZSBQaXR1aXRhcnkgR2xhbmQgY2F1c2VzIHRoZSBkb21pbmFudCBmb2xsaWNsZSB0byBydXB0dXJlIGFuZCByZWxlYXNlIHRoZSBlZ2cgaW50byB0aGUgRmFsbG9waWFuIHR1YmUuIFRoZSBlZ2cgbGl2ZXMgMTLigJMyNCBob3Vycy4gVGhlIHJ1cHR1cmVkIGZvbGxpY2xlIHRyYW5zZm9ybXMgaW50byB0aGUgPHN0cm9uZz5Db3JwdXMgTHV0ZXVtPC9zdHJvbmc+LiIgfQogIH0sCiAgewogICAgaWQ6IDMsIHBoYXNlQ2xhc3M6ICJwNCIsIGljb246ICLwn4yZIiwKICAgIHRpdGxlOiAiTHV0ZWFsIFBoYXNlIiwgZGF5czogIkRheXMgMTXigJMyOCIsCiAgICBucGNJbnRybzogIldlbGNvbWUgdG8gUm9vbSA0IOKAlCB0aGUgZmluYWwgcGhhc2Ugb2YgdGhlIGN5Y2xlLiBUaGUgQ29ycHVzIEx1dGV1bSBpcyBwcm9kdWNpbmcgUHJvZ2VzdGVyb25lIHRvIG1haW50YWluIHRoZSBsaW5pbmcuIEJ1dCB3aGF0IGhhcHBlbnMgd2hlbiB0aGUgZWdnIGlzIG5vdCBmZXJ0aWxpc2VkPyIsCiAgICBxdWVzdGlvbjogIklmIHRoZSBlZ2cgaXMgbm90IGZlcnRpbGlzZWQgaW4gdGhlIEZhbGxvcGlhbiB0dWJlLCB3aGF0IGhhcHBlbnMgdG8gdGhlIHRoaWNrZW5lZCB1dGVyaW5lIGxpbmluZyBuZXh0PyIsCiAgICBvcHRpb25zOiBbIkl0IHN0YXlzIHRoaWNrIHBlcm1hbmVudGx5IiwgIkl0IHJlbGVhc2VzIG1vcmUgUHJvZ2VzdGVyb25lIiwgIkl0IHNoZWRzIOKAlCBtZW5zdHJ1YXRpb24gYmVnaW5zIiwgIkl0IGJlY29tZXMgdGhlIENvcnB1cyBMdXRldW0iXSwKICAgIGNvcnJlY3Q6IDIsCiAgICBmZWVkYmFjazogewogICAgICBjb3JyZWN0OiAi4pyFIEV4YWN0bHkhIFdpdGhvdXQgZmVydGlsaXNhdGlvbiwgdGhlIENvcnB1cyBMdXRldW0gZGVnZW5lcmF0ZXMgKGFyb3VuZCBEYXkgMjTigJMyNikuIFByb2dlc3Rlcm9uZSBkcm9wcywgdGhlIEVuZG9tZXRyaXVtIGNhbiBubyBsb25nZXIgYmUgbWFpbnRhaW5lZCwgYW5kIGl0IHNoZWRzIOKAlCBzdGFydGluZyB0aGUgbmV4dCBjeWNsZSAoTGV2ZWwgMSkuIFRoZSBiaW9sb2dpY2FsIGN5Y2xlIHJlc2V0cyBjb21wbGV0ZWx5LiIsCiAgICAgIGluY29ycmVjdDogIvCfkqEgVGhlIGNvcnJlY3QgYW5zd2VyOiB0aGUgbGluaW5nIHNoZWRzIChtZW5zdHJ1YXRpb24gYmVnaW5zKS4gV2l0aG91dCBmZXJ0aWxpc2F0aW9uLCB0aGUgQ29ycHVzIEx1dGV1bSBkZWdlbmVyYXRlcywgUHJvZ2VzdGVyb25lIGZhbGxzLCBhbmQgdGhlIEVuZG9tZXRyaXVtIGlzIHNoZWQgYXMgbWVuc3RydWFsIGJsb29kIOKAlCBjb21wbGV0aW5nIHRoZSBjeWNsZSBhbmQgc3RhcnRpbmcgdGhlIG5leHQgb25lLiIKICAgIH0sCiAgICBtaW5pZ2FtZTogInNsaWRlciIsCiAgICBzbGlkZXJGb2N1czogInByb2dlc3Rlcm9uZSIsCiAgICBzbGlkZXJJbnN0cnVjdGlvbjogIkRyYWcgUHJvZ2VzdGVyb25lIFVQIHRvIERheSAxNeKAkzI0IGxldmVscywgdGhlbiBET1dOIHRvIERheSAyOCDigJQgd2F0Y2ggdGhlIGVuZG9tZXRyaXVtIG1haW50YWluIGFuZCB0aGVuIHNoZWQuIiwKICAgIHNsaWRlclF1aXo6IHsKICAgICAgcXVlc3Rpb246ICJXaGljaCBob3Jtb25lIGRvZXMgdGhlIENvcnB1cyBMdXRldW0gcHJvZHVjZSB0byBtYWludGFpbiB0aGUgZW5kb21ldHJpYWwgbGluaW5nPyIsCiAgICAgIG9wdGlvbnM6IFsiRXN0cm9nZW4iLCAiRlNIIiwgIkxIIiwgIlByb2dlc3Rlcm9uZSJdLAogICAgICBjb3JyZWN0OiAzLAogICAgICBmZWVkYmFjazogIuKchSBDb3JyZWN0ISBUaGUgQ29ycHVzIEx1dGV1bSBwcm9kdWNlcyBQcm9nZXN0ZXJvbmUgYWZ0ZXIgb3Z1bGF0aW9uLiBQcm9nZXN0ZXJvbmUga2VlcHMgdGhlIEVuZG9tZXRyaXVtIHRoaWNrIGFuZCByZWFkeS4gV2hlbiBQcm9nZXN0ZXJvbmUgZHJvcHMgKG5vIGZlcnRpbGlzYXRpb24pLCBtZW5zdHJ1YXRpb24gYmVnaW5zLiIKICAgIH0sCiAgICBsb2dib29rRW50cnk6IHsgbGFiZWw6ICJMZXZlbCA0IOKAlCBMdXRlYWwgUGhhc2UiLCB0ZXh0OiAiVGhlIDxzdHJvbmc+Q29ycHVzIEx1dGV1bTwvc3Ryb25nPiBmb3JtcyBmcm9tIHRoZSBydXB0dXJlZCBmb2xsaWNsZSBhbmQgc2VjcmV0ZXMgPHN0cm9uZz5Qcm9nZXN0ZXJvbmU8L3N0cm9uZz4uIFByb2dlc3Rlcm9uZSBtYWludGFpbnMgdGhlIEVuZG9tZXRyaXVtLiBJZiBubyBmZXJ0aWxpc2F0aW9uOiBDb3JwdXMgTHV0ZXVtIGRlZ2VuZXJhdGVzIOKGkiBQcm9nZXN0ZXJvbmUgZHJvcHMg4oaSIEVuZG9tZXRyaXVtIHNoZWRzIOKGkiBuZXcgY3ljbGUgYmVnaW5zLiIgfQogIH0KXTsKCmNvbnN0IEFOQVRPTVlfTEFCRUxTID0gWwogIHsgaWQ6ICJvdmFyaWVzIiwgICB0ZXh0OiAiT3ZhcmllcyIsICAgICAgIGhpbnQ6ICJBICYgQiDigJQgZWdnLXByb2R1Y2luZyBnbGFuZHMiIH0sCiAgeyBpZDogInV0ZXJ1cyIsICAgIHRleHQ6ICJVdGVydXMiLCAgICAgICAgaGludDogIkMg4oCUIGhvbGxvdyBtdXNjdWxhciBvcmdhbiIgfSwKICB7IGlkOiAiY2Vydml4IiwgICAgdGV4dDogIkNlcnZpeCIsICAgICAgICBoaW50OiAiRCDigJQgbmFycm93IGxvd2VyIHV0ZXJ1cyIgfSwKICB7IGlkOiAiZmFsbG9waWFuIiwgdGV4dDogIkZhbGxvcGlhbiBUdWJlcyIsaGludDogIuKGkCBUdWJlcyDihpIgY29ubmVjdGluZyBvdmFyaWVzIHRvIHV0ZXJ1cyIgfSwKICB7IGlkOiAiZW5kbyIsICAgICAgdGV4dDogIkVuZG9tZXRyaXVtIiwgICBoaW50OiAiSW5uZXIgbGluaW5nIGluc2lkZSB0aGUgdXRlcnVzIiB9LApdOwpjb25zdCBBTkFUT01ZX1pPTkVTID0gWwogIHsgaWQ6ICJvdmFyaWVzIiwgICBsYWJlbDogIkEgJiBCIiwgIGNvcnJlY3Q6ICJvdmFyaWVzIiB9LAogIHsgaWQ6ICJ1dGVydXMiLCAgICBsYWJlbDogIkMiLCAgICAgIGNvcnJlY3Q6ICJ1dGVydXMiIH0sCiAgeyBpZDogImNlcnZpeCIsICAgIGxhYmVsOiAiRCIsICAgICAgY29ycmVjdDogImNlcnZpeCIgfSwKICB7IGlkOiAiZmFsbG9waWFuIiwgbGFiZWw6ICLihpAgVHViZXMg4oaSIiwgY29ycmVjdDogImZhbGxvcGlhbiIgfSwKICB7IGlkOiAiZW5kbyIsICAgICAgbGFiZWw6ICJJbm5lciBsaW5pbmciLCBjb3JyZWN0OiAiZW5kbyIgfSwKXTsKCmNvbnN0IFFVSVpfUVVFU1RJT05TID0gWwogIHsgcTogIldoaWNoIGxheWVyIG9mIHRoZSB1dGVydXMgaXMgc2hlZCBkdXJpbmcgbWVuc3RydWF0aW9uPyIsIG9wdHM6IFsiTXlvbWV0cml1bSIsIlBlcmltZXRyaXVtIiwiRW5kb21ldHJpdW0iLCJDZXJ2aXgiXSwgY29ycmVjdDogMiB9LAogIHsgcTogIldoYXQgaXMgdGhlIG1lZGljYWwgdGVybSBmb3IgdGhlIGZpcnN0LWV2ZXIgb2NjdXJyZW5jZSBvZiBtZW5zdHJ1YXRpb24/Iiwgb3B0czogWyJNZW5vcGF1c2UiLCJNZW5hcmNoZSIsIk92dWxhdGlvbiIsIlB1YmVydHkiXSwgY29ycmVjdDogMSB9LAogIHsgcTogIldoaWNoIGdsYW5kIHByb2R1Y2VzIEZTSCBhbmQgTEggdG8gcmVndWxhdGUgdGhlIG1lbnN0cnVhbCBjeWNsZT8iLCBvcHRzOiBbIlRoeXJvaWQgR2xhbmQiLCJBZHJlbmFsIEdsYW5kIiwiUGl0dWl0YXJ5IEdsYW5kIiwiQ29ycHVzIEx1dGV1bSJdLCBjb3JyZWN0OiAyIH0sCiAgeyBxOiAiV2hpY2ggaG9ybW9uZSBzaWduYWxzIHRoZSBlbmRvbWV0cml1bSB0byB0aGlja2VuIGR1cmluZyB0aGUgRm9sbGljdWxhciBQaGFzZT8iLCBvcHRzOiBbIlByb2dlc3Rlcm9uZSIsIkxIIiwiRlNIIiwiRXN0cm9nZW4iXSwgY29ycmVjdDogMyB9LAogIHsgcTogIk9uIHdoaWNoIGFwcHJveGltYXRlIGRheSBvZiBhIDI4LWRheSBjeWNsZSBkb2VzIG92dWxhdGlvbiB0eXBpY2FsbHkgb2NjdXI/Iiwgb3B0czogWyJEYXkgNSIsIkRheSAxMCIsIkRheSAxNCIsIkRheSAyMSJdLCBjb3JyZWN0OiAyIH0sCiAgeyBxOiAiV2hhdCBzdHJ1Y3R1cmUgZm9ybXMgZnJvbSB0aGUgcnVwdHVyZWQgZm9sbGljbGUgYWZ0ZXIgb3Z1bGF0aW9uPyIsIG9wdHM6IFsiRW5kb21ldHJpdW0iLCJGb2xsaWNsZSIsIkNvcnB1cyBMdXRldW0iLCJDZXJ2aXgiXSwgY29ycmVjdDogMiB9LAogIHsgcTogIldoaWNoIGhvcm1vbmUgZG9lcyB0aGUgQ29ycHVzIEx1dGV1bSBzZWNyZXRlIHRvIG1haW50YWluIHRoZSB1dGVyaW5lIGxpbmluZz8iLCBvcHRzOiBbIkVzdHJvZ2VuIiwiRlNIIiwiTEgiLCJQcm9nZXN0ZXJvbmUiXSwgY29ycmVjdDogMyB9LAogIHsgcTogIldoeSBpcyBpdCBtZWRpY2FsbHkgaW1wb3J0YW50IHRvIGNoYW5nZSBzYW5pdGFyeSBwcm9kdWN0cyBldmVyeSA04oCTOCBob3Vycz8iLCBvcHRzOiBbIkl0IHJlZHVjZXMgZmxvdyIsIlRvIHByZXZlbnQgVG94aWMgU2hvY2sgU3luZHJvbWUgKFRTUykiLCJJdCBpcyBtb3JlIGNvbWZvcnRhYmxlIiwiU2Nob29sIHJ1bGVzIHJlcXVpcmUgaXQiXSwgY29ycmVjdDogMSB9LAogIHsgcTogIldoYXQgaGFwcGVucyB0byBQcm9nZXN0ZXJvbmUgbGV2ZWxzIGlmIHRoZSBlZ2cgaXMgTk9UIGZlcnRpbGlzZWQ/Iiwgb3B0czogWyJQcm9nZXN0ZXJvbmUgcmlzZXMgc2hhcnBseSIsIlByb2dlc3Rlcm9uZSBzdGF5cyBoaWdoIiwiUHJvZ2VzdGVyb25lIGRyb3BzLCB0cmlnZ2VyaW5nIG1lbnN0cnVhdGlvbiIsIlByb2dlc3Rlcm9uZSBjb252ZXJ0cyB0byBFc3Ryb2dlbiJdLCBjb3JyZWN0OiAyIH0sCiAgeyBxOiAiV2hhdCBpcyB0aGUgbm9ybWFsIHJhbmdlIGZvciBtZW5zdHJ1YWwgY3ljbGUgbGVuZ3RoIGluIGFkb2xlc2NlbnRzPyIsIG9wdHM6IFsiT25seSBleGFjdGx5IDI4IGRheXMiLCIyMOKAkzI1IGRheXMiLCIyMeKAkzQ1IGRheXMiLCIzMOKAkzYwIGRheXMiXSwgY29ycmVjdDogMiB9LApdOwoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBTVEFURQovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKbGV0IHN0YXRlID0gewogIHhwOiAwLAogIGxldmVsc0NvbXBsZXRlZDogW10sCiAgbG9nYm9va0VudHJpZXM6IFtdLAogIGN1cnJlbnRMZXZlbDogbnVsbCwKICBsZXZlbFN0ZXA6ICJpbnF1aXJ5IiwgICAgLy8gImlucXVpcnkiIHwgIm1pbmlnYW1lIiB8ICJkb25lIgogIGlucXVpcnlBbnN3ZXJlZDogZmFsc2UsCiAgYW5hdG9teUNvcnJlY3Q6IDAsCiAgc2xpZGVyUXVpekFuc3dlcmVkOiBmYWxzZSwKICBxdWl6SW5kZXg6IDAsCiAgcXVpekFuc3dlcnM6IFtdLAogIHF1aXpTY29yZTogMCwKfTsKCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgTkFWSUdBVElPTgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKZnVuY3Rpb24gc2hvd1NjcmVlbihpZCkgewogIGRvY3VtZW50LnF1ZXJ5U2VsZWN0b3JBbGwoJy5zY3JlZW4nKS5mb3JFYWNoKHMgPT4gcy5jbGFzc0xpc3QucmVtb3ZlKCdhY3RpdmUnKSk7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoaWQpLmNsYXNzTGlzdC5hZGQoJ2FjdGl2ZScpOwogIGNvbnN0IGlzVGl0bGUgPSBpZCA9PT0gJ3NjcmVlbi10aXRsZSc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2dhbWUtaGVhZGVyJykuY2xhc3NMaXN0LnRvZ2dsZSgnaGlkZGVuJywgaXNUaXRsZSk7Cn0KCmZ1bmN0aW9uIHN0YXJ0R2FtZSgpIHsKICBzaG93U2NyZWVuKCdzY3JlZW4tbWFwJyk7CiAgdXBkYXRlSGVhZGVyKCJDbGluaWMgTWFwIik7Cn0KCmZ1bmN0aW9uIHNob3dNYXAoKSB7CiAgc2hvd1NjcmVlbignc2NyZWVuLW1hcCcpOwogIHVwZGF0ZUhlYWRlcigiQ2xpbmljIE1hcCIpOwogIHVwZGF0ZU1hcFVJKCk7Cn0KCmZ1bmN0aW9uIHNob3dMb2dib29rKCkgewogIHNob3dTY3JlZW4oJ3NjcmVlbi1sb2dib29rJyk7CiAgdXBkYXRlSGVhZGVyKCJDbGluaWNhbCBMb2dib29rIik7CiAgcmVuZGVyTG9nYm9vaygpOwp9CgpmdW5jdGlvbiB1cGRhdGVIZWFkZXIoc3VidGl0bGUpIHsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnaGVhZGVyLXN1YnRpdGxlJykudGV4dENvbnRlbnQgPSBzdWJ0aXRsZTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgneHAtZGlzcGxheScpLnRleHRDb250ZW50ID0gc3RhdGUueHA7CiAgY29uc3QgcHJvZyA9ICgoc3RhdGUubGV2ZWxzQ29tcGxldGVkLmxlbmd0aCAvIDQpICogMTAwKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgncHJvZ3Jlc3MtYmFyJykuc3R5bGUud2lkdGggPSBwcm9nICsgJyUnOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsb2dib29rLWNvdW50JykudGV4dENvbnRlbnQgPSBzdGF0ZS5sb2dib29rRW50cmllcy5sZW5ndGg7Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgTUFQIFVJCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApmdW5jdGlvbiB1cGRhdGVNYXBVSSgpIHsKICBMRVZFTFMuZm9yRWFjaCgobHZsLCBpKSA9PiB7CiAgICBjb25zdCBjYXJkID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3Jvb20tY2FyZC0nICsgaSk7CiAgICBjb25zdCBzdGF0dXMgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgncm9vbS1zdGF0dXMtJyArIGkpOwogICAgY29uc3QgaXNDb21wbGV0ZWQgPSBzdGF0ZS5sZXZlbHNDb21wbGV0ZWQuaW5jbHVkZXMoaSk7CiAgICBjb25zdCBpc1VubG9ja2VkID0gaSA9PT0gMCB8fCBzdGF0ZS5sZXZlbHNDb21wbGV0ZWQuaW5jbHVkZXMoaSAtIDEpOwoKICAgIGNhcmQuY2xhc3NMaXN0LnJlbW92ZSgnbG9ja2VkJywgJ2NvbXBsZXRlZCcpOwogICAgaWYgKGlzQ29tcGxldGVkKSB7IGNhcmQuY2xhc3NMaXN0LmFkZCgnY29tcGxldGVkJyk7IHN0YXR1cy50ZXh0Q29udGVudCA9ICfinIUnOyB9CiAgICBlbHNlIGlmICghaXNVbmxvY2tlZCkgeyBjYXJkLmNsYXNzTGlzdC5hZGQoJ2xvY2tlZCcpOyBzdGF0dXMudGV4dENvbnRlbnQgPSAn8J+Ukic7IH0KICAgIGVsc2UgeyBzdGF0dXMudGV4dENvbnRlbnQgPSAn4pa2JzsgfQogIH0pOwoKICAvLyBTaG93IHF1aXogYnV0dG9uIGlmIGFsbCA0IGRvbmUKICBjb25zdCBleGlzdGluZ1F1aXpCdG4gPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgncXVpei1sYXVuY2gtYnRuJyk7CiAgaWYgKHN0YXRlLmxldmVsc0NvbXBsZXRlZC5sZW5ndGggPT09IDQgJiYgIWV4aXN0aW5nUXVpekJ0bikgewogICAgY29uc3QgZ3JpZCA9IGRvY3VtZW50LnF1ZXJ5U2VsZWN0b3IoJy5yb29tcy1ncmlkJyk7CiAgICBjb25zdCBidG4gPSBkb2N1bWVudC5jcmVhdGVFbGVtZW50KCdkaXYnKTsKICAgIGJ0bi5pZCA9ICdxdWl6LWxhdW5jaC1idG4nOwogICAgYnRuLmlubmVySFRNTCA9IGA8YnV0dG9uIGNsYXNzPSJidG4tcHJpbWFyeSIgb25jbGljaz0ic3RhcnRRdWl6KCkiIHN0eWxlPSJtYXgtd2lkdGg6NTYwcHg7bWFyZ2luOjAgYXV0bztkaXNwbGF5OmJsb2NrIj7wn4+lIFRha2UgdGhlIENsaW5pY2FsIFJldmlldyBRdWl6IOKGkjwvYnV0dG9uPmA7CiAgICBncmlkLmFmdGVyKGJ0bik7CiAgfQogIHVwZGF0ZUhlYWRlcigiQ2xpbmljIE1hcCIpOwp9CgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIEVOVEVSIExFVkVMCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApmdW5jdGlvbiBlbnRlckxldmVsKGlkeCkgewogIGNvbnN0IGlzVW5sb2NrZWQgPSBpZHggPT09IDAgfHwgc3RhdGUubGV2ZWxzQ29tcGxldGVkLmluY2x1ZGVzKGlkeCAtIDEpOwogIGlmICghaXNVbmxvY2tlZCkgcmV0dXJuOwoKICBzdGF0ZS5jdXJyZW50TGV2ZWwgPSBpZHg7CiAgc3RhdGUubGV2ZWxTdGVwID0gImlucXVpcnkiOwogIHN0YXRlLmlucXVpcnlBbnN3ZXJlZCA9IGZhbHNlOwogIHN0YXRlLmFuYXRvbXlDb3JyZWN0ID0gMDsKICBzdGF0ZS5zbGlkZXJRdWl6QW5zd2VyZWQgPSBmYWxzZTsKCiAgY29uc3QgbHZsID0gTEVWRUxTW2lkeF07CiAgc2hvd1NjcmVlbignc2NyZWVuLWxldmVsJyk7CiAgdXBkYXRlSGVhZGVyKGx2bC50aXRsZSk7CgogIC8vIFBoYXNlIGJhbm5lcgogIGNvbnN0IGJhbm5lciA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwaGFzZS1iYW5uZXInKTsKICBiYW5uZXIuY2xhc3NOYW1lID0gJ3BoYXNlLWJhbm5lciAnICsgbHZsLnBoYXNlQ2xhc3M7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3BoYXNlLWljb24nKS50ZXh0Q29udGVudCA9IGx2bC5pY29uOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwaGFzZS10aXRsZScpLnRleHRDb250ZW50ID0gbHZsLnRpdGxlOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwaGFzZS1kYXlzJykudGV4dENvbnRlbnQgPSBsdmwuZGF5czsKCiAgLy8gTlBDCiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ25wYy1pbnRyby10ZXh0JykudGV4dENvbnRlbnQgPSBsdmwubnBjSW50cm87CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ25wYy1xdWVzdGlvbicpLnRleHRDb250ZW50ID0gbHZsLnF1ZXN0aW9uOwoKICAvLyBPcHRpb25zCiAgcmVuZGVyT3B0aW9ucyhsdmwsICdvcHRpb25zLWNvbnRhaW5lcicsIChpc0NvcnJlY3QsIGlkeDIpID0+IHsKICAgIGhhbmRsZUlucXVpcnlBbnN3ZXIoaXNDb3JyZWN0LCBsdmwpOwogIH0pOwoKICAvLyBSZXNldCBwYW5lbHMKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnZmVlZGJhY2stcGFuZWwnKS5jbGFzc05hbWUgPSAnZmVlZGJhY2stcGFuZWwnOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdmZWVkYmFjay1wYW5lbCcpLmNsYXNzTGlzdC5yZW1vdmUoJ3Nob3cnKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc3RlcC1taW5pZ2FtZScpLmNsYXNzTGlzdC5hZGQoJ2hpZGRlbicpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdjb250aW51ZS1yb3cnKS5jbGFzc0xpc3QuYWRkKCdoaWRkZW4nKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc3RlcC1pbnF1aXJ5Jykuc3R5bGUuZGlzcGxheSA9ICcnOwp9CgpmdW5jdGlvbiByZW5kZXJPcHRpb25zKGx2bCwgY29udGFpbmVySWQsIG9uQW5zd2VyKSB7CiAgY29uc3QgY29udGFpbmVyID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoY29udGFpbmVySWQpOwogIGNvbnRhaW5lci5pbm5lckhUTUwgPSAnJzsKICBsdmwub3B0aW9ucy5mb3JFYWNoKChvcHQsIGkpID0+IHsKICAgIGNvbnN0IGJ0biA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2J1dHRvbicpOwogICAgYnRuLmNsYXNzTmFtZSA9ICdvcHRpb24tYnRuJzsKICAgIGJ0bi5pbm5lckhUTUwgPSBgPHNwYW4gY2xhc3M9Im9wdGlvbi1sZXR0ZXIiPiR7U3RyaW5nLmZyb21DaGFyQ29kZSg2NStpKX08L3NwYW4+JHtvcHR9YDsKICAgIGJ0bi5vbmNsaWNrID0gKCkgPT4gewogICAgICBpZiAoYnRuLmRpc2FibGVkKSByZXR1cm47CiAgICAgIGNvbnRhaW5lci5xdWVyeVNlbGVjdG9yQWxsKCcub3B0aW9uLWJ0bicpLmZvckVhY2goYiA9PiBiLmRpc2FibGVkID0gdHJ1ZSk7CiAgICAgIGNvbnN0IGlzQ29ycmVjdCA9IGkgPT09IGx2bC5jb3JyZWN0OwogICAgICBidG4uY2xhc3NMaXN0LmFkZChpc0NvcnJlY3QgPyAnY29ycmVjdCcgOiAnaW5jb3JyZWN0Jyk7CiAgICAgIGlmICghaXNDb3JyZWN0KSBjb250YWluZXIucXVlcnlTZWxlY3RvckFsbCgnLm9wdGlvbi1idG4nKVtsdmwuY29ycmVjdF0uY2xhc3NMaXN0LmFkZCgnY29ycmVjdCcpOwogICAgICBvbkFuc3dlcihpc0NvcnJlY3QsIGkpOwogICAgfTsKICAgIGNvbnRhaW5lci5hcHBlbmRDaGlsZChidG4pOwogIH0pOwp9CgpmdW5jdGlvbiBoYW5kbGVJbnF1aXJ5QW5zd2VyKGlzQ29ycmVjdCwgbHZsKSB7CiAgc3RhdGUuaW5xdWlyeUFuc3dlcmVkID0gdHJ1ZTsKICBjb25zdCBwYW5lbCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdmZWVkYmFjay1wYW5lbCcpOwogIGNvbnN0IHRpdGxlID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2ZlZWRiYWNrLXRpdGxlJyk7CiAgY29uc3QgdGV4dCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdmZWVkYmFjay10ZXh0Jyk7CgogIGlmIChpc0NvcnJlY3QpIHsKICAgIHN0YXRlLnhwICs9IDEwOwogICAgcGFuZWwuY2xhc3NOYW1lID0gJ2ZlZWRiYWNrLXBhbmVsIGNvcnJlY3QtZmIgc2hvdyc7CiAgICB0aXRsZS50ZXh0Q29udGVudCA9ICfinIUgQ29ycmVjdCEgKzEwIFhQJzsKICAgIHRleHQudGV4dENvbnRlbnQgPSBsdmwuZmVlZGJhY2suY29ycmVjdDsKICB9IGVsc2UgewogICAgcGFuZWwuY2xhc3NOYW1lID0gJ2ZlZWRiYWNrLXBhbmVsIGluY29ycmVjdC1mYiBzaG93JzsKICAgIHRpdGxlLnRleHRDb250ZW50ID0gIvCfkqEgTm90IHF1aXRlIOKAlCBoZXJlJ3MgdGhlIGV4cGxhbmF0aW9uOiI7CiAgICB0ZXh0LnRleHRDb250ZW50ID0gbHZsLmZlZWRiYWNrLmluY29ycmVjdDsKICB9CgogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCd4cC1kaXNwbGF5JykudGV4dENvbnRlbnQgPSBzdGF0ZS54cDsKCiAgLy8gQWRkIGxvZ2Jvb2sgZW50cnkKICBpZiAoIXN0YXRlLmxvZ2Jvb2tFbnRyaWVzLmZpbmQoZSA9PiBlLmxhYmVsID09PSBsdmwubG9nYm9va0VudHJ5LmxhYmVsKSkgewogICAgc3RhdGUubG9nYm9va0VudHJpZXMucHVzaChsdmwubG9nYm9va0VudHJ5KTsKICAgIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsb2dib29rLWNvdW50JykudGV4dENvbnRlbnQgPSBzdGF0ZS5sb2dib29rRW50cmllcy5sZW5ndGg7CiAgfQoKICAvLyBTaG93IG1pbmktZ2FtZSBhZnRlciBzaG9ydCBkZWxheQogIHNldFRpbWVvdXQoKCkgPT4gewogICAgc2hvd01pbmlnYW1lKGx2bCk7CiAgfSwgOTAwKTsKfQoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBNSU5JLUdBTUVTCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApmdW5jdGlvbiBzaG93TWluaWdhbWUobHZsKSB7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3N0ZXAtbWluaWdhbWUnKS5jbGFzc0xpc3QucmVtb3ZlKCdoaWRkZW4nKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbWluaWdhbWUtYW5hdG9teScpLmNsYXNzTGlzdC5hZGQoJ2hpZGRlbicpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtaW5pZ2FtZS1zbGlkZXInKS5jbGFzc0xpc3QuYWRkKCdoaWRkZW4nKTsKCiAgaWYgKGx2bC5taW5pZ2FtZSA9PT0gJ2FuYXRvbXknKSB7CiAgICBzZXR1cEFuYXRvbXkobHZsKTsKICB9IGVsc2UgewogICAgc2V0dXBTbGlkZXIobHZsKTsKICB9Cn0KCi8vIOKUgOKUgCBBTkFUT01ZIE1BUFBJTkcg4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSACmxldCBkcmFnSXRlbSA9IG51bGw7CgpmdW5jdGlvbiBzZXR1cEFuYXRvbXkobHZsKSB7CiAgY29uc3Qgd3JhcCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtaW5pZ2FtZS1hbmF0b215Jyk7CiAgd3JhcC5jbGFzc0xpc3QucmVtb3ZlKCdoaWRkZW4nKTsKICBzdGF0ZS5hbmF0b215Q29ycmVjdCA9IDA7CgogIC8vIERyb3Agem9uZXMKICBjb25zdCBkekNvbnRhaW5lciA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdkcm9wLXpvbmVzLWNvbnRhaW5lcicpOwogIGR6Q29udGFpbmVyLmlubmVySFRNTCA9ICcnOwogIEFOQVRPTVlfWk9ORVMuZm9yRWFjaCh6b25lID0+IHsKICAgIGNvbnN0IGR6ID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnZGl2Jyk7CiAgICBkei5jbGFzc05hbWUgPSAnZHJvcC16b25lJzsKICAgIGR6LmRhdGFzZXQuem9uZUlkID0gem9uZS5pZDsKICAgIGR6LmlubmVySFRNTCA9IGA8c3BhbiBjbGFzcz0iZHJvcC16b25lLWxhYmVsIj4ke3pvbmUubGFiZWx9PC9zcGFuPjxzcGFuIGNsYXNzPSJkei10ZXh0IiBzdHlsZT0iY29sb3I6dmFyKC0tZ3JheSkiPkRyb3AgbGFiZWwgaGVyZTwvc3Bhbj5gOwogICAgZHouYWRkRXZlbnRMaXN0ZW5lcignZHJhZ292ZXInLCBlID0+IHsgZS5wcmV2ZW50RGVmYXVsdCgpOyBkei5jbGFzc0xpc3QuYWRkKCdkcmFnLW92ZXInKTsgfSk7CiAgICBkei5hZGRFdmVudExpc3RlbmVyKCdkcmFnbGVhdmUnLCAoKSA9PiBkei5jbGFzc0xpc3QucmVtb3ZlKCdkcmFnLW92ZXInKSk7CiAgICBkei5hZGRFdmVudExpc3RlbmVyKCdkcm9wJywgZSA9PiB7IGUucHJldmVudERlZmF1bHQoKTsgZHouY2xhc3NMaXN0LnJlbW92ZSgnZHJhZy1vdmVyJyk7IGhhbmRsZURyb3AoZHosIHpvbmUpOyB9KTsKICAgIC8vIFRvdWNoIHN1cHBvcnQKICAgIGR6LmFkZEV2ZW50TGlzdGVuZXIoJ3RvdWNoZW5kJywgKCkgPT4gaGFuZGxlVG91Y2hEcm9wKGR6LCB6b25lKSk7CiAgICBkekNvbnRhaW5lci5hcHBlbmRDaGlsZChkeik7CiAgfSk7CgogIC8vIERyYWcgbGFiZWxzIChzaHVmZmxlZCkKICBjb25zdCBsYWJlbENvbnRhaW5lciA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdkcmFnLWxhYmVscy1jb250YWluZXInKTsKICBsYWJlbENvbnRhaW5lci5pbm5lckhUTUwgPSAnJzsKICBjb25zdCBzaHVmZmxlZCA9IFsuLi5BTkFUT01ZX0xBQkVMU10uc29ydCgoKSA9PiBNYXRoLnJhbmRvbSgpIC0gMC41KTsKICBzaHVmZmxlZC5mb3JFYWNoKGxibCA9PiB7CiAgICBjb25zdCBlbCA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2RpdicpOwogICAgZWwuY2xhc3NOYW1lID0gJ2RyYWctbGFiZWwnOwogICAgZWwuaWQgPSAnbGJsLScgKyBsYmwuaWQ7CiAgICBlbC50ZXh0Q29udGVudCA9IGxibC50ZXh0OwogICAgZWwuZHJhZ2dhYmxlID0gdHJ1ZTsKICAgIGVsLmRhdGFzZXQubGFiZWxJZCA9IGxibC5pZDsKICAgIGVsLmFkZEV2ZW50TGlzdGVuZXIoJ2RyYWdzdGFydCcsICgpID0+IHsgZHJhZ0l0ZW0gPSBsYmwuaWQ7IGVsLnN0eWxlLm9wYWNpdHkgPSAnMC41JzsgfSk7CiAgICBlbC5hZGRFdmVudExpc3RlbmVyKCdkcmFnZW5kJywgKCkgPT4geyBlbC5zdHlsZS5vcGFjaXR5ID0gJyc7IH0pOwogICAgZWwuYWRkRXZlbnRMaXN0ZW5lcigndG91Y2hzdGFydCcsICgpID0+IHsgZHJhZ0l0ZW0gPSBsYmwuaWQ7IH0pOwogICAgbGFiZWxDb250YWluZXIuYXBwZW5kQ2hpbGQoZWwpOwogIH0pOwoKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYW5hdG9teS1mZWVkYmFjaycpLmNsYXNzTGlzdC5yZW1vdmUoJ3Nob3cnKTsKfQoKZnVuY3Rpb24gaGFuZGxlRHJvcChkeiwgem9uZSkgewogIGlmICghZHJhZ0l0ZW0pIHJldHVybjsKICBjb25zdCBmYiA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdhbmF0b215LWZlZWRiYWNrJyk7CgogIGlmIChkcmFnSXRlbSA9PT0gem9uZS5jb3JyZWN0KSB7CiAgICBjb25zdCBsYmwgPSBBTkFUT01ZX0xBQkVMUy5maW5kKGwgPT4gbC5pZCA9PT0gZHJhZ0l0ZW0pOwogICAgZHouaW5uZXJIVE1MID0gYDxzcGFuIGNsYXNzPSJkcm9wLXpvbmUtbGFiZWwiPiR7em9uZS5sYWJlbH08L3NwYW4+PHN0cm9uZz4ke2xibC50ZXh0fTwvc3Ryb25nPiDinIVgOwogICAgZHouY2xhc3NMaXN0LmFkZCgnZmlsbGVkJyk7CiAgICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbGJsLScgKyBkcmFnSXRlbSkuY2xhc3NMaXN0LmFkZCgndXNlZCcpOwogICAgc3RhdGUuYW5hdG9teUNvcnJlY3QrKzsKICAgIHN0YXRlLnhwICs9IDU7CiAgICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgneHAtZGlzcGxheScpLnRleHRDb250ZW50ID0gc3RhdGUueHA7CgogICAgaWYgKHN0YXRlLmFuYXRvbXlDb3JyZWN0ID09PSBBTkFUT01ZX1pPTkVTLmxlbmd0aCkgewogICAgICBmYi5jbGFzc05hbWUgPSAnZmVlZGJhY2stcGFuZWwgY29ycmVjdC1mYiBzaG93JzsKICAgICAgZmIuaW5uZXJIVE1MID0gJzxkaXYgY2xhc3M9ImZlZWRiYWNrLXRpdGxlIj7wn46JIEFsbCBsYWJlbHMgcGxhY2VkIGNvcnJlY3RseSEgKzI1IFhQIGJvbnVzITwvZGl2Pic7CiAgICAgIHN0YXRlLnhwICs9IDI1IC0gNSAqIEFOQVRPTVlfWk9ORVMubGVuZ3RoOyAvLyBuZXQgdG8gMjUgdG90YWwKICAgICAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3hwLWRpc3BsYXknKS50ZXh0Q29udGVudCA9IHN0YXRlLnhwOwogICAgICBzZXRUaW1lb3V0KCgpID0+IHNob3dDb250aW51ZUJ0bigpLCA2MDApOwogICAgfQogIH0gZWxzZSB7CiAgICBkei5jbGFzc0xpc3QuYWRkKCd3cm9uZy1maWxsJyk7CiAgICBzZXRUaW1lb3V0KCgpID0+IGR6LmNsYXNzTGlzdC5yZW1vdmUoJ3dyb25nLWZpbGwnKSwgNjAwKTsKICAgIGZiLmNsYXNzTmFtZSA9ICdmZWVkYmFjay1wYW5lbCBpbmNvcnJlY3QtZmIgc2hvdyc7CiAgICBmYi5pbm5lckhUTUwgPSBgPGRpdiBjbGFzcz0iZmVlZGJhY2stdGl0bGUiPvCfkqEgTm90IHF1aXRlITwvZGl2PjxkaXYgY2xhc3M9ImZlZWRiYWNrLXRleHQiPlRyeSBhbm90aGVyIHpvbmUuIEhpbnQ6IDxlbT4ke0FOQVRPTVlfTEFCRUxTLmZpbmQobD0+bC5pZD09PWRyYWdJdGVtKS5oaW50fTwvZW0+PC9kaXY+YDsKICB9CiAgZHJhZ0l0ZW0gPSBudWxsOwp9CgpmdW5jdGlvbiBoYW5kbGVUb3VjaERyb3AoZHosIHpvbmUpIHsgaGFuZGxlRHJvcChkeiwgem9uZSk7IH0KCi8vIOKUgOKUgCBIT1JNT05FIFNMSURFUiDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIDilIAKZnVuY3Rpb24gc2V0dXBTbGlkZXIobHZsKSB7CiAgY29uc3Qgd3JhcCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtaW5pZ2FtZS1zbGlkZXInKTsKICB3cmFwLmNsYXNzTGlzdC5yZW1vdmUoJ2hpZGRlbicpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdzbGlkZXItaW5zdHJ1Y3Rpb24nKS50ZXh0Q29udGVudCA9IGx2bC5zbGlkZXJJbnN0cnVjdGlvbjsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc2xpZGVyLXF1aXonKS5jbGFzc0xpc3QuYWRkKCdoaWRkZW4nKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc2xpZGVyLWZlZWRiYWNrJykuY2xhc3NMaXN0LnJlbW92ZSgnc2hvdycpOwoKICBjb25zdCBwcm9nUm93ID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3Byb2dlc3Rlcm9uZS1yb3cnKTsKICBpZiAobHZsLnNsaWRlckZvY3VzID09PSAnZXN0cm9nZW4nKSB7CiAgICBwcm9nUm93LnN0eWxlLm9wYWNpdHkgPSAnMC40JzsKICAgIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwcm9nZXN0ZXJvbmUtc2xpZGVyJykuZGlzYWJsZWQgPSB0cnVlOwogIH0gZWxzZSB7CiAgICBwcm9nUm93LnN0eWxlLm9wYWNpdHkgPSAnMSc7CiAgICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgncHJvZ2VzdGVyb25lLXNsaWRlcicpLmRpc2FibGVkID0gZmFsc2U7CiAgfQoKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnZXN0cm9nZW4tc2xpZGVyJykudmFsdWUgPSAyMDsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgncHJvZ2VzdGVyb25lLXNsaWRlcicpLnZhbHVlID0gMTA7CiAgdXBkYXRlU2xpZGVycygpOwoKICAvLyBTaG93IHNsaWRlciBxdWl6IGFmdGVyIGludGVyYWN0aW9uCiAgbGV0IGludGVyYWN0ZWQgPSBmYWxzZTsKICBjb25zdCBvbkludGVyYWN0ID0gKCkgPT4gewogICAgaWYgKCFpbnRlcmFjdGVkKSB7CiAgICAgIGludGVyYWN0ZWQgPSB0cnVlOwogICAgICBzZXRUaW1lb3V0KCgpID0+IHNob3dTbGlkZXJRdWl6KGx2bCksIDEyMDApOwogICAgfQogIH07CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2VzdHJvZ2VuLXNsaWRlcicpLmFkZEV2ZW50TGlzdGVuZXIoJ2lucHV0Jywgb25JbnRlcmFjdCwgeyBvbmNlOiB0cnVlIH0pOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwcm9nZXN0ZXJvbmUtc2xpZGVyJykuYWRkRXZlbnRMaXN0ZW5lcignaW5wdXQnLCBvbkludGVyYWN0LCB7IG9uY2U6IHRydWUgfSk7Cn0KCmZ1bmN0aW9uIHVwZGF0ZVNsaWRlcnMoKSB7CiAgY29uc3QgZVZhbCA9IHBhcnNlSW50KGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdlc3Ryb2dlbi1zbGlkZXInKS52YWx1ZSk7CiAgY29uc3QgcFZhbCA9IHBhcnNlSW50KGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdwcm9nZXN0ZXJvbmUtc2xpZGVyJykudmFsdWUpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdlc3Ryb2dlbi12YWwnKS50ZXh0Q29udGVudCA9IGVWYWwgKyAnJSc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3Byb2dlc3Rlcm9uZS12YWwnKS50ZXh0Q29udGVudCA9IHBWYWwgKyAnJSc7CgogIC8vIFVwZGF0ZSB1dGVydXMgdmlzdWFsaXNhdGlvbgogIGNvbnN0IGNvbWJpbmVkID0gKGVWYWwgKiAwLjYgKyBwVmFsICogMC40KSAvIDEwMDsKICBjb25zdCBtaW5SID0gMjgsIG1heFIgPSA1ODsKICBjb25zdCByID0gbWluUiArIChtYXhSIC0gbWluUikgKiBjb21iaW5lZDsKICBjb25zdCBvcGFjaXR5ID0gMC4zICsgMC43ICogY29tYmluZWQ7CgogIC8vIFJlYnVpbGQgZW5kb21ldHJpdW0gcGF0aCBiYXNlZCBvbiByCiAgY29uc3QgY3ggPSA4MCwgY3kgPSA4MDsKICBjb25zdCBwYXRoID0gYE0ke2N4LXIqMC43fSAke2N5LXIqMC40fSBRJHtjeC1yKjAuOH0gJHtjeS1yKjAuOX0gJHtjeH0gJHtjeS1yfSBRJHtjeCtyKjAuOH0gJHtjeS1yKjAuOX0gJHtjeCtyKjAuN30gJHtjeS1yKjAuNH0gTCR7Y3grciowLjY1fSAke2N5K3IqMC41NX0gUSR7Y3h9ICR7Y3krcn0gJHtjeC1yKjAuNjV9ICR7Y3krciowLjU1fSBaYDsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnZW5kby1sYXllcicpLnNldEF0dHJpYnV0ZSgnZCcsIHBhdGgpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdlbmRvLWxheWVyJykuc2V0QXR0cmlidXRlKCdvcGFjaXR5Jywgb3BhY2l0eSk7CgogIC8vIENvbG91ciBzaGlmdAogIGNvbnN0IHJfID0gTWF0aC5yb3VuZCgyNDQgLSBjb21iaW5lZCAqIDYwKTsKICBjb25zdCBnXyA9IE1hdGgucm91bmQoMTQzIC0gY29tYmluZWQgKiA1MCk7CiAgY29uc3QgYl8gPSBNYXRoLnJvdW5kKDE3NyAtIGNvbWJpbmVkICogODApOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdlbmRvLWxheWVyJykuc2V0QXR0cmlidXRlKCdmaWxsJywgYHJnYigke3JffSwke2dffSwke2JffSlgKTsKCiAgLy8gU3RhdHVzIHRleHQKICBsZXQgc3RhdHVzID0gJyc7CiAgaWYgKGNvbWJpbmVkIDwgMC4yKSBzdGF0dXMgPSAn8J+UtCBWZXJ5IHRoaW4g4oCUIGxvdyBob3Jtb25lcyAobWVuc3RydWFsIHBoYXNlKSc7CiAgZWxzZSBpZiAoY29tYmluZWQgPCAwLjQ1KSBzdGF0dXMgPSAn8J+foSBCdWlsZGluZyB1cCDigJQgaG9ybW9uZXMgcmlzaW5nJzsKICBlbHNlIGlmIChjb21iaW5lZCA8IDAuNykgc3RhdHVzID0gJ/Cfn6IgVGhpY2tlbmluZyDigJQgcHJlcGFyaW5nIGZvciBwb3RlbnRpYWwgcHJlZ25hbmN5JzsKICBlbHNlIHN0YXR1cyA9ICfwn5KcIFRoaWNrIGFuZCBtYWludGFpbmVkIOKAlCBoaWdoIFByb2dlc3Rlcm9uZSc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2VuZG8tc3RhdHVzJykudGV4dENvbnRlbnQgPSBzdGF0dXM7Cn0KCmZ1bmN0aW9uIHNob3dTbGlkZXJRdWl6KGx2bCkgewogIGNvbnN0IHF1aXogPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc2xpZGVyLXF1aXonKTsKICBxdWl6LmNsYXNzTGlzdC5yZW1vdmUoJ2hpZGRlbicpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdzbGlkZXItcXVpei1xJykudGV4dENvbnRlbnQgPSBsdmwuc2xpZGVyUXVpei5xdWVzdGlvbjsKCiAgY29uc3QgY29udGFpbmVyID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3NsaWRlci1vcHRpb25zJyk7CiAgY29udGFpbmVyLmlubmVySFRNTCA9ICcnOwogIGNvbnN0IGZiID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3NsaWRlci1mZWVkYmFjaycpOwoKICBsdmwuc2xpZGVyUXVpei5vcHRpb25zLmZvckVhY2goKG9wdCwgaSkgPT4gewogICAgY29uc3QgYnRuID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnYnV0dG9uJyk7CiAgICBidG4uY2xhc3NOYW1lID0gJ29wdGlvbi1idG4nOwogICAgYnRuLmlubmVySFRNTCA9IGA8c3BhbiBjbGFzcz0ib3B0aW9uLWxldHRlciI+JHtTdHJpbmcuZnJvbUNoYXJDb2RlKDY1K2kpfTwvc3Bhbj4ke29wdH1gOwogICAgYnRuLm9uY2xpY2sgPSAoKSA9PiB7CiAgICAgIGlmIChidG4uZGlzYWJsZWQgfHwgc3RhdGUuc2xpZGVyUXVpekFuc3dlcmVkKSByZXR1cm47CiAgICAgIHN0YXRlLnNsaWRlclF1aXpBbnN3ZXJlZCA9IHRydWU7CiAgICAgIGNvbnRhaW5lci5xdWVyeVNlbGVjdG9yQWxsKCcub3B0aW9uLWJ0bicpLmZvckVhY2goYiA9PiBiLmRpc2FibGVkID0gdHJ1ZSk7CiAgICAgIGNvbnN0IGlzQ29ycmVjdCA9IGkgPT09IGx2bC5zbGlkZXJRdWl6LmNvcnJlY3Q7CiAgICAgIGJ0bi5jbGFzc0xpc3QuYWRkKGlzQ29ycmVjdCA/ICdjb3JyZWN0JyA6ICdpbmNvcnJlY3QnKTsKICAgICAgaWYgKCFpc0NvcnJlY3QpIGNvbnRhaW5lci5xdWVyeVNlbGVjdG9yQWxsKCcub3B0aW9uLWJ0bicpW2x2bC5zbGlkZXJRdWl6LmNvcnJlY3RdLmNsYXNzTGlzdC5hZGQoJ2NvcnJlY3QnKTsKICAgICAgaWYgKGlzQ29ycmVjdCkgeyBzdGF0ZS54cCArPSAxMDsgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3hwLWRpc3BsYXknKS50ZXh0Q29udGVudCA9IHN0YXRlLnhwOyB9CiAgICAgIGZiLmNsYXNzTmFtZSA9IGBmZWVkYmFjay1wYW5lbCAke2lzQ29ycmVjdD8nY29ycmVjdC1mYic6J2luY29ycmVjdC1mYid9IHNob3dgOwogICAgICBmYi5pbm5lckhUTUwgPSBgPGRpdiBjbGFzcz0iZmVlZGJhY2stdGl0bGUiPiR7aXNDb3JyZWN0PyfinIUgQ29ycmVjdCEgKzEwIFhQJzon8J+SoSBSZXZpZXc6J308L2Rpdj48ZGl2IGNsYXNzPSJmZWVkYmFjay10ZXh0Ij4ke2x2bC5zbGlkZXJRdWl6LmZlZWRiYWNrfTwvZGl2PmA7CiAgICAgIHNldFRpbWVvdXQoKCkgPT4gc2hvd0NvbnRpbnVlQnRuKCksIDcwMCk7CiAgICB9OwogICAgY29udGFpbmVyLmFwcGVuZENoaWxkKGJ0bik7CiAgfSk7Cn0KCmZ1bmN0aW9uIHNob3dDb250aW51ZUJ0bigpIHsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnY29udGludWUtcm93JykuY2xhc3NMaXN0LnJlbW92ZSgnaGlkZGVuJyk7Cn0KCmZ1bmN0aW9uIGNvbnRpbnVlTGV2ZWwoKSB7CiAgY29uc3QgaWR4ID0gc3RhdGUuY3VycmVudExldmVsOwogIGlmICghc3RhdGUubGV2ZWxzQ29tcGxldGVkLmluY2x1ZGVzKGlkeCkpIHsKICAgIHN0YXRlLmxldmVsc0NvbXBsZXRlZC5wdXNoKGlkeCk7CiAgfQogIHNob3dNYXAoKTsKfQoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBMT0dCT09LCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApmdW5jdGlvbiByZW5kZXJMb2dib29rKCkgewogIGNvbnN0IGNvbnRhaW5lciA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsb2dib29rLWVudHJpZXMnKTsKICBpZiAoc3RhdGUubG9nYm9va0VudHJpZXMubGVuZ3RoID09PSAwKSB7CiAgICBjb250YWluZXIuaW5uZXJIVE1MID0gJzxkaXYgc3R5bGU9InRleHQtYWxpZ246Y2VudGVyO3BhZGRpbmc6NDBweDtjb2xvcjp2YXIoLS1ncmF5KTtmb250LXNpemU6MTRweCI+8J+TkyBDb21wbGV0ZSBjbGluaWMgcm9vbXMgdG8gYWRkIGVudHJpZXMgaGVyZS48L2Rpdj4nOwogICAgcmV0dXJuOwogIH0KCiAgLy8gU3RhdGljIGVudHJpZXMgYWx3YXlzIHNob3duCiAgY29uc3Qgc3RhdGljRW50cmllcyA9IFsKICAgIHsgbGFiZWw6ICJHZW5lcmFsIOKAlCBDeWNsZSBGYWN0cyIsIHRleHQ6ICJBdmVyYWdlIGN5Y2xlIGxlbmd0aDogPHN0cm9uZz4yMeKAkzQ1IGRheXM8L3N0cm9uZz4gZm9yIGFkb2xlc2NlbnRzLiBNZW5zdHJ1YWwgYmxlZWRpbmc6IDxzdHJvbmc+M+KAkzcgZGF5czwvc3Ryb25nPi4gVGhlIGZvdXIgcGhhc2VzIGluIHNlcXVlbmNlOiBNZW5zdHJ1YWwg4oaSIEZvbGxpY3VsYXIg4oaSIE92dWxhdGlvbiDihpIgTHV0ZWFsLiIgfSwKICAgIHsgbGFiZWw6ICJIeWdpZW5lIOKAlCBNZWRpY2FsIEZhY3QiLCB0ZXh0OiAiQ2hhbmdlIHNhbml0YXJ5IHByb2R1Y3RzIGV2ZXJ5IDxzdHJvbmc+NOKAkzggaG91cnM8L3N0cm9uZz4uIFByb2xvbmdlZCB1c2UgY3JlYXRlcyBjb25kaXRpb25zIGZvciBiYWN0ZXJpYWwgdG94aW5zLCByaXNraW5nIDxzdHJvbmc+VG94aWMgU2hvY2sgU3luZHJvbWUgKFRTUyk8L3N0cm9uZz4uIFRoaXMgaXMgYSBtZWRpY2FsIG5lY2Vzc2l0eSwgbm90IGEgcHJlZmVyZW5jZS4gV2FzaCBoYW5kcyBiZWZvcmUgYW5kIGFmdGVyIGNoYW5naW5nIHByb2R1Y3RzLiIgfSwKICBdOwoKICBjb25zdCBhbGwgPSBbLi4uc3RhdGljRW50cmllcywgLi4uc3RhdGUubG9nYm9va0VudHJpZXNdOwogIGNvbnRhaW5lci5pbm5lckhUTUwgPSBhbGwubWFwKGUgPT4gYAogICAgPGRpdiBjbGFzcz0ibG9nYm9vay1lbnRyeSI+CiAgICAgIDxkaXYgY2xhc3M9ImVudHJ5LWxhYmVsIj4ke2UubGFiZWx9PC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9ImVudHJ5LXRleHQiPiR7ZS50ZXh0fTwvZGl2PgogICAgPC9kaXY+CiAgYCkuam9pbignJyk7Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgQ0xJTklDQUwgUkVWSUVXIFFVSVoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIHN0YXJ0UXVpeigpIHsKICBzdGF0ZS5xdWl6SW5kZXggPSAwOwogIHN0YXRlLnF1aXpBbnN3ZXJzID0gW107CiAgc3RhdGUucXVpelNjb3JlID0gMDsKICBzaG93U2NyZWVuKCdzY3JlZW4tcXVpeicpOwogIHVwZGF0ZUhlYWRlcigiQ2xpbmljYWwgUmV2aWV3IFF1aXoiKTsKICByZW5kZXJRdWl6UXVlc3Rpb24oKTsKICByZW5kZXJRdWl6UHJvZ3Jlc3MoKTsKfQoKZnVuY3Rpb24gcmVuZGVyUXVpelByb2dyZXNzKCkgewogIGNvbnN0IGNvbnRhaW5lciA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdxdWl6LXByb2dyZXNzJyk7CiAgY29udGFpbmVyLmlubmVySFRNTCA9ICcnOwogIFFVSVpfUVVFU1RJT05TLmZvckVhY2goKF8sIGkpID0+IHsKICAgIGNvbnN0IGRvdCA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2RpdicpOwogICAgZG90LmNsYXNzTmFtZSA9ICdxdWl6LWRvdCc7CiAgICBkb3QuaWQgPSAncWRvdC0nICsgaTsKICAgIGlmIChpID09PSBzdGF0ZS5xdWl6SW5kZXgpIGRvdC5jbGFzc0xpc3QuYWRkKCdhY3RpdmUnKTsKICAgIGVsc2UgaWYgKHN0YXRlLnF1aXpBbnN3ZXJzW2ldICE9PSB1bmRlZmluZWQpIHsKICAgICAgZG90LmNsYXNzTGlzdC5hZGQoc3RhdGUucXVpekFuc3dlcnNbaV0gPyAnZG9uZScgOiAnd3JvbmcnKTsKICAgIH0KICAgIGNvbnRhaW5lci5hcHBlbmRDaGlsZChkb3QpOwogIH0pOwp9CgpmdW5jdGlvbiByZW5kZXJRdWl6UXVlc3Rpb24oKSB7CiAgY29uc3QgcSA9IFFVSVpfUVVFU1RJT05TW3N0YXRlLnF1aXpJbmRleF07CiAgY29uc3Qgd3JhcCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdxdWl6LWNhcmQtd3JhcCcpOwogIHdyYXAuaW5uZXJIVE1MID0gYAogICAgPGRpdiBjbGFzcz0icXVpei1jYXJkIj4KICAgICAgPGRpdiBjbGFzcz0icXVpei1xLW51bWJlciI+UVVFU1RJT04gJHtzdGF0ZS5xdWl6SW5kZXggKyAxfSBPRiAke1FVSVpfUVVFU1RJT05TLmxlbmd0aH08L2Rpdj4KICAgICAgPGRpdiBjbGFzcz0icXVpei1xLXRleHQiPiR7cS5xfTwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJvcHRpb25zLWdyaWQiIGlkPSJxdWl6LW9wdGlvbnMiPjwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJmZWVkYmFjay1wYW5lbCIgaWQ9InF1aXotZmVlZGJhY2siPjwvZGl2PgogICAgPC9kaXY+CiAgYDsKCiAgY29uc3QgY29udGFpbmVyID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3F1aXotb3B0aW9ucycpOwogIHEub3B0cy5mb3JFYWNoKChvcHQsIGkpID0+IHsKICAgIGNvbnN0IGJ0biA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2J1dHRvbicpOwogICAgYnRuLmNsYXNzTmFtZSA9ICdvcHRpb24tYnRuJzsKICAgIGJ0bi5pbm5lckhUTUwgPSBgPHNwYW4gY2xhc3M9Im9wdGlvbi1sZXR0ZXIiPiR7U3RyaW5nLmZyb21DaGFyQ29kZSg2NStpKX08L3NwYW4+JHtvcHR9YDsKICAgIGJ0bi5vbmNsaWNrID0gKCkgPT4gewogICAgICBjb250YWluZXIucXVlcnlTZWxlY3RvckFsbCgnLm9wdGlvbi1idG4nKS5mb3JFYWNoKGIgPT4gYi5kaXNhYmxlZCA9IHRydWUpOwogICAgICBjb25zdCBpc0NvcnJlY3QgPSBpID09PSBxLmNvcnJlY3Q7CiAgICAgIGJ0bi5jbGFzc0xpc3QuYWRkKGlzQ29ycmVjdCA/ICdjb3JyZWN0JyA6ICdpbmNvcnJlY3QnKTsKICAgICAgaWYgKCFpc0NvcnJlY3QpIGNvbnRhaW5lci5xdWVyeVNlbGVjdG9yQWxsKCcub3B0aW9uLWJ0bicpW3EuY29ycmVjdF0uY2xhc3NMaXN0LmFkZCgnY29ycmVjdCcpOwogICAgICBzdGF0ZS5xdWl6QW5zd2Vyc1tzdGF0ZS5xdWl6SW5kZXhdID0gaXNDb3JyZWN0OwogICAgICBpZiAoaXNDb3JyZWN0KSBzdGF0ZS5xdWl6U2NvcmUrKzsKCiAgICAgIGNvbnN0IGZiID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3F1aXotZmVlZGJhY2snKTsKICAgICAgZmIuY2xhc3NOYW1lID0gYGZlZWRiYWNrLXBhbmVsICR7aXNDb3JyZWN0Pydjb3JyZWN0LWZiJzonaW5jb3JyZWN0LWZiJ30gc2hvd2A7CiAgICAgIGZiLmlubmVySFRNTCA9IGA8ZGl2IGNsYXNzPSJmZWVkYmFjay10aXRsZSI+JHtpc0NvcnJlY3QgPyAn4pyFIENvcnJlY3QhJyA6ICfinYwgSW5jb3JyZWN0J308L2Rpdj48ZGl2IGNsYXNzPSJmZWVkYmFjay10ZXh0Ij5UaGUgY29ycmVjdCBhbnN3ZXIgaXM6IDxzdHJvbmc+JHtxLm9wdHNbcS5jb3JyZWN0XX08L3N0cm9uZz48L2Rpdj5gOwoKICAgICAgcmVuZGVyUXVpelByb2dyZXNzKCk7CgogICAgICBzZXRUaW1lb3V0KCgpID0+IHsKICAgICAgICBzdGF0ZS5xdWl6SW5kZXgrKzsKICAgICAgICBpZiAoc3RhdGUucXVpekluZGV4ID49IFFVSVpfUVVFU1RJT05TLmxlbmd0aCkgewogICAgICAgICAgZmluaXNoUXVpeigpOwogICAgICAgIH0gZWxzZSB7CiAgICAgICAgICByZW5kZXJRdWl6UXVlc3Rpb24oKTsKICAgICAgICAgIHJlbmRlclF1aXpQcm9ncmVzcygpOwogICAgICAgIH0KICAgICAgfSwgMTQwMCk7CiAgICB9OwogICAgY29udGFpbmVyLmFwcGVuZENoaWxkKGJ0bik7CiAgfSk7Cn0KCmZ1bmN0aW9uIGZpbmlzaFF1aXooKSB7CiAgY29uc3Qgc2NvcmUgPSBzdGF0ZS5xdWl6U2NvcmU7CiAgY29uc3QgcGFzc2VkID0gc2NvcmUgPj0gNzsKICBzdGF0ZS54cCArPSBzY29yZSAqIDEwOwogIHNob3dTY3JlZW4oJ3NjcmVlbi1jZXJ0Jyk7CiAgdXBkYXRlSGVhZGVyKCJDZXJ0aWZpY2F0ZSIpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdjZXJ0LXNjb3JlJykudGV4dENvbnRlbnQgPSBgJHtzY29yZX0vMTAgwrcgJHtzY29yZSoxMH0gWFBgOwogIGlmICghcGFzc2VkKSB7CiAgICBkb2N1bWVudC5xdWVyeVNlbGVjdG9yKCcuY2VydC10cm9waHknKS50ZXh0Q29udGVudCA9IHNjb3JlID49IDUgPyAn8J+MnycgOiAn8J+Tmic7CiAgICBkb2N1bWVudC5xdWVyeVNlbGVjdG9yKCcuY2VydC1uYW1lLWxhYmVsJykudGV4dENvbnRlbnQgPSBzY29yZSA+PSA1ID8gJ0dvb2QgRWZmb3J0IScgOiAnS2VlcCBTdHVkeWluZyEnOwogICAgZG9jdW1lbnQucXVlcnlTZWxlY3RvcignLmNlcnQtc3VidGl0bGUnKS50ZXh0Q29udGVudCA9IHNjb3JlID49IDUKICAgICAgPyBgWW91IHNjb3JlZCAke3Njb3JlfS8xMC4gWW91IG5lZWQgNy8xMCB0byBlYXJuIHRoZSBjZXJ0aWZpY2F0ZS4gVHJ5IGFnYWluIWAKICAgICAgOiBgWW91IHNjb3JlZCAke3Njb3JlfS8xMC4gUmV2aWV3IHRoZSBjbGluaWMgcm9vbXMgYW5kIHRyeSBhZ2Fpbi5gOwogIH0KfQoKZnVuY3Rpb24gcmVzdGFydEdhbWUoKSB7CiAgc3RhdGUgPSB7IHhwOjAsIGxldmVsc0NvbXBsZXRlZDpbXSwgbG9nYm9va0VudHJpZXM6W10sIGN1cnJlbnRMZXZlbDpudWxsLAogICAgbGV2ZWxTdGVwOiJpbnF1aXJ5IiwgaW5xdWlyeUFuc3dlcmVkOmZhbHNlLCBhbmF0b215Q29ycmVjdDowLAogICAgc2xpZGVyUXVpekFuc3dlcmVkOmZhbHNlLCBxdWl6SW5kZXg6MCwgcXVpekFuc3dlcnM6W10sIHF1aXpTY29yZTowIH07CiAgY29uc3QgcUJ0biA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdxdWl6LWxhdW5jaC1idG4nKTsKICBpZiAocUJ0bikgcUJ0bi5yZW1vdmUoKTsKICBzaG93U2NyZWVuKCdzY3JlZW4tdGl0bGUnKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnZ2FtZS1oZWFkZXInKS5jbGFzc0xpc3QuYWRkKCdoaWRkZW4nKTsKfQo8L3NjcmlwdD4KPC9ib2R5Pgo8L2h0bWw+Cg==" 
        style="width:100%;height:680px;border:none;display:block;" 
        title="Gynaecologist Clinic Game" 
        sandbox="allow-scripts allow-same-origin allow-forms">
      </iframe>
    </div>
  </div>

  <!-- Game 2: Nutrition Crossword -->
  <div id="gpanel2" class="game-panel" style="display:none;">
    <div style="background:linear-gradient(135deg,rgba(46,125,50,0.09),rgba(102,187,106,0.07));border:1px solid rgba(46,125,50,0.18);border-radius:18px;padding:14px 18px;margin-bottom:14px;display:flex;align-items:center;gap:12px;">
      <span style="font-size:1.7rem">🥗</span>
      <div>
        <div style="font-family:'Baloo 2',sans-serif;font-weight:800;font-size:1rem;color:#2E7D32;">Adolescent Nutrition &amp; Hygiene Crossword</div>
        <div style="font-size:0.82rem;color:#558B2F;margin-top:2px;">Interactive crossword puzzle covering nutrition and hygiene topics from Class 7 Biology</div>
      </div>
    </div>
    <div style="border-radius:18px;overflow:hidden;border:2px solid rgba(46,125,50,0.25);box-shadow:0 6px 28px rgba(46,125,50,0.13);">
      <iframe id="game2-frame" src="data:text/html;base64,PCFET0NUWVBFIGh0bWw+CjxodG1sIGxhbmc9ImVuIj4KPGhlYWQ+CjxtZXRhIGNoYXJzZXQ9IlVURi04Ij4KPG1ldGEgbmFtZT0idmlld3BvcnQiIGNvbnRlbnQ9IndpZHRoPWRldmljZS13aWR0aCwgaW5pdGlhbC1zY2FsZT0xLjAsIG1heGltdW0tc2NhbGU9MS4wLCB1c2VyLXNjYWxhYmxlPW5vIj4KPHRpdGxlPvCfjLEgQWRvbGVzY2VudCBOdXRyaXRpb24gJiBIeWdpZW5lIENyb3Nzd29yZCB8IENsYXNzIDcgQmlvbG9neSB8IE9NTklHUklEPC90aXRsZT4KPGxpbmsgaHJlZj0iaHR0cHM6Ly9mb250cy5nb29nbGVhcGlzLmNvbS9jc3MyP2ZhbWlseT1OdW5pdG86d2dodEA0MDA7NjAwOzcwMDs4MDA7OTAwJmZhbWlseT1CYWxvbysyOndnaHRANjAwOzcwMDs4MDAmZGlzcGxheT1zd2FwIiByZWw9InN0eWxlc2hlZXQiPgo8c3R5bGU+Cjpyb290ewogIC0tYmc6I0U4RjVFOTsKICAtLWNyZWFtOiNGREZDRjU7CiAgLS13aGl0ZTojRkZGRkZGOwogIC0tZ3JpZC1ib3JkZXI6IzU1OEIyRjsKICAtLWdyaWQtY2VsbDojRkZGRkZGOwogIC0tZ3JpZC1jZWxsLWhvdmVyOiNGMUY4RTk7CiAgLS1hY3RpdmUtY2VsbDojRkZGOUM0OwogIC0tYWN0aXZlLXdvcmQ6I0ZGRkRFNzsKICAtLWNvcnJlY3Q6I0Q1RjBEQzsKICAtLWNvcnJlY3QtZGVlcDojMkU3RDMyOwogIC0td3Jvbmc6I0ZDRTRENjsKICAtLXdyb25nLWRlZXA6I0M2MjgyODsKICAtLWhpbnQ6I0ZGRTBCMjsKICAtLWhpbnQtZGVlcDojRTY1MTAwOwogIC0tcHJpbWFyeTojMkU3RDMyOwogIC0tcHJpbWFyeS1kOiMxQjVFMjA7CiAgLS1wcmltYXJ5LWw6IzY2QkI2QTsKICAtLWFjY2VudDojNTU4QjJGOwogIC0tb3JhbmdlOiNGQjhDMDA7CiAgLS1vcmFuZ2UtZDojRTY1MTAwOwogIC0tdGV4dDojMUIyQTFGOwogIC0tdGV4dC1tdXRlZDojNUQ2RDVFOwogIC0tYm9yZGVyOnJnYmEoNDYsMTI1LDUwLDAuMTUpOwogIC0tcmFkaXVzOjE4cHg7CiAgLS1zaGFkb3c6MCA0cHggMjBweCByZ2JhKDQ2LDEyNSw1MCwwLjA4KTsKICAtLXNoYWRvdy1sZzowIDEycHggNDBweCByZ2JhKDQ2LDEyNSw1MCwwLjE2KTsKfQoqe21hcmdpbjowO3BhZGRpbmc6MDtib3gtc2l6aW5nOmJvcmRlci1ib3g7LXdlYmtpdC10YXAtaGlnaGxpZ2h0LWNvbG9yOnRyYW5zcGFyZW50O30KaHRtbCxib2R5e2hlaWdodDoxMDAlO292ZXJzY3JvbGwtYmVoYXZpb3I6bm9uZTt9CmJvZHl7CiAgZm9udC1mYW1pbHk6J051bml0bycsc2Fucy1zZXJpZjsKICBiYWNrZ3JvdW5kOnZhcigtLWJnKTsKICBjb2xvcjp2YXIoLS10ZXh0KTsKICBtaW4taGVpZ2h0OjEwMHZoOwogIG92ZXJmbG93LXg6aGlkZGVuOwogIGxpbmUtaGVpZ2h0OjEuNTsKfQpib2R5OjpiZWZvcmV7CiAgY29udGVudDonJztwb3NpdGlvbjpmaXhlZDtpbnNldDowO3BvaW50ZXItZXZlbnRzOm5vbmU7ei1pbmRleDowOwogIGJhY2tncm91bmQtaW1hZ2U6CiAgICByYWRpYWwtZ3JhZGllbnQoY2lyY2xlIGF0IDEyJSAxOCUsIHJnYmEoMTAyLDE4NywxMDYsMC4wOCkgMCwgdHJhbnNwYXJlbnQgNjAlKSwKICAgIHJhZGlhbC1ncmFkaWVudChjaXJjbGUgYXQgODglIDgwJSwgcmdiYSgxNjUsMjE0LDE2NywwLjEwKSAwLCB0cmFuc3BhcmVudCA1NSUpOwp9CgovKiBsZWFmIHBhdHRlcm4gb3ZlcmxheSAqLwoubGVhdmVzewogIHBvc2l0aW9uOmZpeGVkO2luc2V0OjA7cG9pbnRlci1ldmVudHM6bm9uZTt6LWluZGV4OjA7b3BhY2l0eTowLjE4OwogIGJhY2tncm91bmQtaW1hZ2U6dXJsKCJkYXRhOmltYWdlL3N2Zyt4bWw7dXRmOCw8c3ZnIHhtbG5zPSdodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2Zycgd2lkdGg9JzYwJyBoZWlnaHQ9JzYwJyB2aWV3Qm94PScwIDAgNjAgNjAnPjxnIGZpbGw9JyUyMzU1OEIyRicgb3BhY2l0eT0nMC4zNSc+PHBhdGggZD0nTTEwIDMwIFExNSAxOCAyOCAyMiBRMjYgMzIgMTQgMzYgWicvPjxwYXRoIGQ9J000MCA4IFE0OCAxMiA0NiAyMiBRMzggMjIgMzYgMTQgWicvPjxwYXRoIGQ9J000NSA0OCBRNTIgNTAgNTIgNTggUTQ0IDU4IDQyIDUyIFonLz48L2c+PC9zdmc+Iik7CiAgYmFja2dyb3VuZC1zaXplOjEyMHB4IDEyMHB4Owp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgQVBQIEhFQURFUgogICDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KLmFwcC1oZWFkZXJ7CiAgcG9zaXRpb246c3RpY2t5O3RvcDowO3otaW5kZXg6NTA7CiAgYmFja2dyb3VuZDpyZ2JhKDIzMiwyNDUsMjMzLDAuOTUpOwogIGJhY2tkcm9wLWZpbHRlcjpibHVyKDE0cHgpOwogIGJvcmRlci1ib3R0b206MnB4IHNvbGlkIHZhcigtLWJvcmRlcik7CiAgcGFkZGluZzoxMHB4IDE4cHg7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6MTRweDsKfQouYnJhbmR7CiAgZm9udC1mYW1pbHk6J0JhbG9vIDInLHNhbnMtc2VyaWY7Zm9udC13ZWlnaHQ6ODAwOwogIGZvbnQtc2l6ZToxLjI1cmVtO2NvbG9yOnZhcigtLXByaW1hcnktZCk7CiAgbGV0dGVyLXNwYWNpbmc6MnB4Owp9Ci5icmFuZC10YWd7Zm9udC1zaXplOjAuNzRyZW07Y29sb3I6dmFyKC0tdGV4dC1tdXRlZCk7ZmxleDoxO2ZvbnQtd2VpZ2h0OjYwMDt9Ci54cC1kaXNwbGF5ewogIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDEzNWRlZyx2YXIoLS1wcmltYXJ5KSx2YXIoLS1wcmltYXJ5LWwpKTsKICBjb2xvcjojZmZmO3BhZGRpbmc6NnB4IDE0cHg7Ym9yZGVyLXJhZGl1czo1MHB4OwogIGZvbnQtd2VpZ2h0OjgwMDtmb250LXNpemU6MC44NXJlbTsKICBkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2dhcDo2cHg7CiAgYm94LXNoYWRvdzowIDNweCAxMnB4IHJnYmEoNDYsMTI1LDUwLDAuMyk7CiAgbWluLWhlaWdodDozMnB4Owp9Ci54cC1kaXNwbGF5IC54cC1pY29ue2ZvbnQtc2l6ZToxLjA1cmVtO30KCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBTQ1JFRU4gTUFOQUdFTUVOVAogICDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KLnNjcmVlbntkaXNwbGF5Om5vbmU7cG9zaXRpb246cmVsYXRpdmU7ei1pbmRleDoxO30KLnNjcmVlbi5hY3RpdmV7ZGlzcGxheTpibG9jazthbmltYXRpb246ZmFkZUluIC4zNXMgZWFzZS1vdXQ7fQpAa2V5ZnJhbWVzIGZhZGVJbntmcm9te29wYWNpdHk6MDt0cmFuc2Zvcm06dHJhbnNsYXRlWSg4cHgpO310b3tvcGFjaXR5OjE7dHJhbnNmb3JtOnRyYW5zbGF0ZVkoMCk7fX0KCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBXRUxDT01FIFNDUkVFTgogICDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KLndlbGNvbWV7cGFkZGluZzozMHB4IDIycHggNjBweDttYXgtd2lkdGg6NzYwcHg7bWFyZ2luOjAgYXV0bzt0ZXh0LWFsaWduOmNlbnRlcjt9Ci53ZWxjb21lLWhlcm97CiAgYmFja2dyb3VuZDpsaW5lYXItZ3JhZGllbnQoMTM1ZGVnLHZhcigtLXByaW1hcnkpLHZhcigtLXByaW1hcnktbCkpOwogIGNvbG9yOiNmZmY7Ym9yZGVyLXJhZGl1czoyNHB4O3BhZGRpbmc6MzhweCAyOHB4IDMycHg7CiAgcG9zaXRpb246cmVsYXRpdmU7b3ZlcmZsb3c6aGlkZGVuOwogIGJveC1zaGFkb3c6dmFyKC0tc2hhZG93LWxnKTttYXJnaW4tYm90dG9tOjMwcHg7Cn0KLndlbGNvbWUtaGVybzo6YmVmb3JlLC53ZWxjb21lLWhlcm86OmFmdGVyewogIGNvbnRlbnQ6Jyc7cG9zaXRpb246YWJzb2x1dGU7Ym9yZGVyLXJhZGl1czo1MCU7CiAgYmFja2dyb3VuZDpyZ2JhKDI1NSwyNTUsMjU1LDAuMDgpOwp9Ci53ZWxjb21lLWhlcm86OmJlZm9yZXt0b3A6LTYwcHg7cmlnaHQ6LTMwcHg7d2lkdGg6MjAwcHg7aGVpZ2h0OjIwMHB4O30KLndlbGNvbWUtaGVybzo6YWZ0ZXJ7Ym90dG9tOi01MHB4O2xlZnQ6LTQwcHg7d2lkdGg6MTYwcHg7aGVpZ2h0OjE2MHB4O30KLndlbGNvbWUtaWNvbntmb250LXNpemU6My40cmVtO21hcmdpbi1ib3R0b206MTBweDtkaXNwbGF5OmJsb2NrO30KLndlbGNvbWUtaGVybyBoMXsKICBmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7CiAgZm9udC1zaXplOmNsYW1wKDEuNXJlbSw0LjZ2dywyLjFyZW0pO2xpbmUtaGVpZ2h0OjEuMTU7CiAgbWFyZ2luLWJvdHRvbTo4cHg7cG9zaXRpb246cmVsYXRpdmU7ei1pbmRleDoxOwp9Ci53ZWxjb21lLWhlcm8gLnRhZ2xpbmV7Zm9udC1zaXplOjFyZW07b3BhY2l0eTowLjk1O3Bvc2l0aW9uOnJlbGF0aXZlO3otaW5kZXg6MTt9Ci53ZWxjb21lLW1ldGF7CiAgZGlzcGxheTpmbGV4O2p1c3RpZnktY29udGVudDpjZW50ZXI7Z2FwOjhweDtmbGV4LXdyYXA6d3JhcDsKICBtYXJnaW4tdG9wOjE4cHg7cG9zaXRpb246cmVsYXRpdmU7ei1pbmRleDoxOwp9Ci5tZXRhLXBpbGx7CiAgYmFja2dyb3VuZDpyZ2JhKDI1NSwyNTUsMjU1LDAuMjIpOwogIHBhZGRpbmc6NXB4IDEycHg7Ym9yZGVyLXJhZGl1czo1MHB4OwogIGZvbnQtc2l6ZTowLjc4cmVtO2ZvbnQtd2VpZ2h0OjcwMDsKICBib3JkZXI6MXB4IHNvbGlkIHJnYmEoMjU1LDI1NSwyNTUsMC4zNSk7Cn0KCi5sZXZlbC1jYXJkc3tkaXNwbGF5OmdyaWQ7Z3JpZC10ZW1wbGF0ZS1jb2x1bW5zOjFmciAxZnI7Z2FwOjE2cHg7bWFyZ2luLWJvdHRvbToyOHB4O30KLmxldmVsLWNhcmR7CiAgYmFja2dyb3VuZDp2YXIoLS13aGl0ZSk7Ym9yZGVyLXJhZGl1czp2YXIoLS1yYWRpdXMpOwogIHBhZGRpbmc6MjJweCAxOHB4O3RleHQtYWxpZ246bGVmdDsKICBib3gtc2hhZG93OnZhcigtLXNoYWRvdyk7CiAgYm9yZGVyOjJweCBzb2xpZCB0cmFuc3BhcmVudDsKICBjdXJzb3I6cG9pbnRlcjt0cmFuc2l0aW9uOmFsbCAuMjVzOwogIHBvc2l0aW9uOnJlbGF0aXZlO292ZXJmbG93OmhpZGRlbjsKICBtaW4taGVpZ2h0OjIwMHB4OwogIGRpc3BsYXk6ZmxleDtmbGV4LWRpcmVjdGlvbjpjb2x1bW47Cn0KLmxldmVsLWNhcmQ6bm90KC5sb2NrZWQpOmhvdmVyewogIHRyYW5zZm9ybTp0cmFuc2xhdGVZKC00cHgpOwogIGJveC1zaGFkb3c6dmFyKC0tc2hhZG93LWxnKTsKICBib3JkZXItY29sb3I6dmFyKC0tcHJpbWFyeS1sKTsKfQoubGV2ZWwtY2FyZC5sb2NrZWR7b3BhY2l0eTowLjU1O2N1cnNvcjpub3QtYWxsb3dlZDt9Ci5sZXZlbC1jYXJkLmNvbXBsZXRlZHtib3JkZXItY29sb3I6dmFyKC0tY29ycmVjdC1kZWVwKTt9Ci5sdmwtbnVtewogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICBmb250LXNpemU6MC43OHJlbTtjb2xvcjp2YXIoLS1wcmltYXJ5KTtsZXR0ZXItc3BhY2luZzoxLjVweDsKfQoubHZsLXRpdGxlewogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICBmb250LXNpemU6MS4xNXJlbTtjb2xvcjp2YXIoLS1wcmltYXJ5LWQpOwogIG1hcmdpbjo0cHggMCA2cHg7bGluZS1oZWlnaHQ6MS4yOwp9Ci5sdmwtZGVzY3tmb250LXNpemU6MC44NHJlbTtjb2xvcjp2YXIoLS10ZXh0LW11dGVkKTttYXJnaW4tYm90dG9tOjE0cHg7ZmxleDoxO30KLmx2bC1zdGF0c3tkaXNwbGF5OmZsZXg7anVzdGlmeS1jb250ZW50OnNwYWNlLWJldHdlZW47YWxpZ24taXRlbXM6Y2VudGVyO2ZvbnQtc2l6ZTowLjc4cmVtO2NvbG9yOnZhcigtLXRleHQtbXV0ZWQpO30KLmx2bC1zdGF0cyBzdHJvbmd7Y29sb3I6dmFyKC0tcHJpbWFyeS1kKTtmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7Zm9udC1zaXplOjFyZW07fQoubHZsLWFjdGlvbnsKICBtYXJnaW4tdG9wOjEycHg7YmFja2dyb3VuZDp2YXIoLS1wcmltYXJ5KTtjb2xvcjojZmZmOwogIGJvcmRlcjpub25lO3BhZGRpbmc6MTBweCAxNnB4O2JvcmRlci1yYWRpdXM6NTBweDsKICBmb250LWZhbWlseTonTnVuaXRvJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDtmb250LXNpemU6MC44OHJlbTsKICBjdXJzb3I6cG9pbnRlcjt0cmFuc2l0aW9uOmFsbCAuMnM7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtqdXN0aWZ5LWNvbnRlbnQ6Y2VudGVyO2dhcDo2cHg7CiAgbWluLWhlaWdodDo0NHB4Owp9Ci5sdmwtYWN0aW9uOmhvdmVye2JhY2tncm91bmQ6dmFyKC0tcHJpbWFyeS1kKTt0cmFuc2Zvcm06dHJhbnNsYXRlWSgtMXB4KTt9Ci5sZXZlbC1jYXJkLmxvY2tlZCAubHZsLWFjdGlvbntiYWNrZ3JvdW5kOnZhcigtLXRleHQtbXV0ZWQpO2N1cnNvcjpub3QtYWxsb3dlZDt9Ci5sdmwtYmFkZ2V7CiAgcG9zaXRpb246YWJzb2x1dGU7dG9wOjEycHg7cmlnaHQ6MTJweDsKICBmb250LXNpemU6MC43cmVtO2ZvbnQtd2VpZ2h0OjgwMDtsZXR0ZXItc3BhY2luZzowLjVweDsKICBwYWRkaW5nOjRweCAxMHB4O2JvcmRlci1yYWRpdXM6NTBweDsKfQoubHZsLWJhZGdlLnN0YXJ0ZXJ7YmFja2dyb3VuZDojRkZGOEUxO2NvbG9yOiNGNTdGMTc7fQoubHZsLWJhZGdlLmFkdmFuY2Vke2JhY2tncm91bmQ6I0ZDRTRFQztjb2xvcjojQUQxNDU3O30KLmx2bC1iYWRnZS5sb2NrZWR7YmFja2dyb3VuZDojRUNFRkYxO2NvbG9yOiM1NDZFN0E7fQoubHZsLWJhZGdlLmRvbmV7YmFja2dyb3VuZDp2YXIoLS1jb3JyZWN0KTtjb2xvcjp2YXIoLS1jb3JyZWN0LWRlZXApO30KCi8qIFN0YXRzIHBhbmVsICovCi5zdGF0cy1ncmlkewogIGRpc3BsYXk6Z3JpZDtncmlkLXRlbXBsYXRlLWNvbHVtbnM6cmVwZWF0KDQsMWZyKTtnYXA6MTBweDsKICBiYWNrZ3JvdW5kOnZhcigtLXdoaXRlKTtib3JkZXItcmFkaXVzOnZhcigtLXJhZGl1cyk7CiAgcGFkZGluZzoxOHB4IDE0cHg7bWFyZ2luLWJvdHRvbToyMnB4O2JveC1zaGFkb3c6dmFyKC0tc2hhZG93KTsKfQouc3RhdC1pdGVte3RleHQtYWxpZ246Y2VudGVyO3BhZGRpbmc6NnB4IDRweDt9Ci5zdGF0LW51bXsKICBmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7Zm9udC1zaXplOjEuNnJlbTsKICBjb2xvcjp2YXIoLS1wcmltYXJ5LWQpO2xpbmUtaGVpZ2h0OjE7CiAgZGlzcGxheTpibG9jazttYXJnaW4tYm90dG9tOjRweDsKfQouc3RhdC1sYmx7Zm9udC1zaXplOjAuNzJyZW07Y29sb3I6dmFyKC0tdGV4dC1tdXRlZCk7Zm9udC13ZWlnaHQ6NzAwO30KCi53ZWxjb21lLWluZm97CiAgYmFja2dyb3VuZDp2YXIoLS1jcmVhbSk7Ym9yZGVyLXJhZGl1czp2YXIoLS1yYWRpdXMpOwogIHBhZGRpbmc6MThweCAyMnB4O3RleHQtYWxpZ246bGVmdDsKICBib3JkZXItbGVmdDo0cHggc29saWQgdmFyKC0tcHJpbWFyeSk7CiAgZm9udC1zaXplOjAuODhyZW07Y29sb3I6dmFyKC0tdGV4dCk7Cn0KLndlbGNvbWUtaW5mbyBzdHJvbmd7CiAgZGlzcGxheTpibG9jaztmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjsKICBjb2xvcjp2YXIoLS1wcmltYXJ5LWQpO2ZvbnQtc2l6ZToxcmVtO21hcmdpbi1ib3R0b206NnB4Owp9CgovKiDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgR0FNRSBTQ1JFRU4KICAg4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQICovCi5nYW1le3BhZGRpbmc6MTRweCAxNHB4IDkwcHg7bWF4LXdpZHRoOjEyODBweDttYXJnaW46MCBhdXRvO30KCi5nYW1lLXRvb2xiYXJ7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtnYXA6MTBweDsKICBiYWNrZ3JvdW5kOnZhcigtLXdoaXRlKTtib3JkZXItcmFkaXVzOnZhcigtLXJhZGl1cyk7CiAgcGFkZGluZzoxMHB4IDE0cHg7bWFyZ2luLWJvdHRvbToxNHB4OwogIGJveC1zaGFkb3c6dmFyKC0tc2hhZG93KTtmbGV4LXdyYXA6d3JhcDsKfQoudGItYmFja3sKICBiYWNrZ3JvdW5kOnRyYW5zcGFyZW50O2JvcmRlcjpub25lO2NvbG9yOnZhcigtLXByaW1hcnktZCk7CiAgZm9udC13ZWlnaHQ6ODAwO2ZvbnQtc2l6ZTowLjlyZW07Y3Vyc29yOnBvaW50ZXI7CiAgcGFkZGluZzo4cHggMTJweDtib3JkZXItcmFkaXVzOjUwcHg7bWluLWhlaWdodDo0MHB4Owp9Ci50Yi1iYWNrOmhvdmVye2JhY2tncm91bmQ6dmFyKC0tYmcpO30KLnRiLWx2bHsKICBmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7Y29sb3I6dmFyKC0tcHJpbWFyeS1kKTsKICBmb250LXNpemU6MXJlbTtmbGV4OjE7Cn0KLnRiLXByb2dyZXNzewogIGRpc3BsYXk6ZmxleDthbGlnbi1pdGVtczpjZW50ZXI7Z2FwOjhweDsKICBmb250LXNpemU6MC44MnJlbTtjb2xvcjp2YXIoLS10ZXh0LW11dGVkKTtmb250LXdlaWdodDo3MDA7Cn0KLnRiLXByb2dyZXNzIC5maWxsZWR7Y29sb3I6dmFyKC0tcHJpbWFyeS1kKTt9CgouZ2FtZS1sYXlvdXR7CiAgZGlzcGxheTpncmlkOwogIGdyaWQtdGVtcGxhdGUtY29sdW1uczoxZnIgMzgwcHg7CiAgZ2FwOjE4cHg7CiAgYWxpZ24taXRlbXM6c3RhcnQ7Cn0KQG1lZGlhKG1heC13aWR0aDo5ODBweCl7CiAgLmdhbWUtbGF5b3V0e2dyaWQtdGVtcGxhdGUtY29sdW1uczoxZnI7fQp9CgovKiBHcmlkIHBhbmVsICovCi5ncmlkLXBhbmVsewogIGJhY2tncm91bmQ6dmFyKC0td2hpdGUpO2JvcmRlci1yYWRpdXM6dmFyKC0tcmFkaXVzKTsKICBwYWRkaW5nOjE2cHg7Ym94LXNoYWRvdzp2YXIoLS1zaGFkb3cpOwogIGRpc3BsYXk6ZmxleDtmbGV4LWRpcmVjdGlvbjpjb2x1bW47YWxpZ24taXRlbXM6Y2VudGVyOwp9Ci5ncmlkLXdyYXB7CiAgZGlzcGxheTpncmlkOwogIGdhcDoycHg7CiAgYmFja2dyb3VuZDp2YXIoLS1ncmlkLWJvcmRlcik7CiAgcGFkZGluZzoycHg7CiAgYm9yZGVyLXJhZGl1czo4cHg7CiAgd2lkdGg6MTAwJTttYXgtd2lkdGg6NjAwcHg7CiAgYXNwZWN0LXJhdGlvOjEvMTsKfQouY2VsbHsKICBiYWNrZ3JvdW5kOnZhcigtLWdyaWQtY2VsbCk7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtqdXN0aWZ5LWNvbnRlbnQ6Y2VudGVyOwogIHBvc2l0aW9uOnJlbGF0aXZlOwogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICB0ZXh0LXRyYW5zZm9ybTp1cHBlcmNhc2U7CiAgY29sb3I6dmFyKC0tdGV4dCk7CiAgY3Vyc29yOnBvaW50ZXI7CiAgdXNlci1zZWxlY3Q6bm9uZTsKICB0cmFuc2l0aW9uOmJhY2tncm91bmQgLjEycywgdHJhbnNmb3JtIC4xMnMsIGNvbG9yIC4xMnM7CiAgYm9yZGVyLXJhZGl1czozcHg7CiAgZm9udC1zaXplOmNsYW1wKDAuNnJlbSwgMi40dncsIDEuMXJlbSk7Cn0KLmNlbGwuYmxvY2tlZHtiYWNrZ3JvdW5kOnZhcigtLWdyaWQtYm9yZGVyKTtjdXJzb3I6ZGVmYXVsdDt9Ci5jZWxsLmluLXdvcmR7YmFja2dyb3VuZDp2YXIoLS1hY3RpdmUtd29yZCk7fQouY2VsbC5hY3RpdmV7YmFja2dyb3VuZDp2YXIoLS1hY3RpdmUtY2VsbCk7Ym94LXNoYWRvdzowIDAgMCAycHggdmFyKC0tb3JhbmdlKSBpbnNldDt9Ci5jZWxsLmNvcnJlY3R7YmFja2dyb3VuZDp2YXIoLS1jb3JyZWN0KTtjb2xvcjp2YXIoLS1jb3JyZWN0LWRlZXApO30KLmNlbGwud3Jvbmd7YmFja2dyb3VuZDp2YXIoLS13cm9uZyk7YW5pbWF0aW9uOndyb25nU2hha2UgLjM1cyBlYXNlLWluLW91dDt9Ci5jZWxsLmhpbnR7YmFja2dyb3VuZDp2YXIoLS1oaW50KTtjb2xvcjp2YXIoLS1oaW50LWRlZXApO30KLmNlbGwucmV2ZWFsZWR7YmFja2dyb3VuZDp2YXIoLS1oaW50KTtjb2xvcjp2YXIoLS1oaW50LWRlZXApO30KLmNlbGw6bm90KC5ibG9ja2VkKTpob3ZlcntiYWNrZ3JvdW5kOnZhcigtLWdyaWQtY2VsbC1ob3Zlcik7fQouY2VsbC5jb3JyZWN0OmhvdmVye2JhY2tncm91bmQ6dmFyKC0tY29ycmVjdCk7fQpAa2V5ZnJhbWVzIHdyb25nU2hha2V7CiAgMCUsMTAwJXt0cmFuc2Zvcm06dHJhbnNsYXRlWCgwKTt9CiAgMjAle3RyYW5zZm9ybTp0cmFuc2xhdGVYKC00cHgpO30KICA0MCV7dHJhbnNmb3JtOnRyYW5zbGF0ZVgoNHB4KTt9CiAgNjAle3RyYW5zZm9ybTp0cmFuc2xhdGVYKC0zcHgpO30KICA4MCV7dHJhbnNmb3JtOnRyYW5zbGF0ZVgoM3B4KTt9Cn0KLmNlbGwtbnVtewogIHBvc2l0aW9uOmFic29sdXRlO3RvcDoxcHg7bGVmdDozcHg7CiAgZm9udC1mYW1pbHk6J051bml0bycsc2Fucy1zZXJpZjtmb250LXdlaWdodDo3MDA7CiAgZm9udC1zaXplOmNsYW1wKDAuNHJlbSwgMS4ydncsIDAuNnJlbSk7CiAgY29sb3I6dmFyKC0tdGV4dC1tdXRlZCk7CiAgbGluZS1oZWlnaHQ6MTsKfQouY2VsbC5jb3JyZWN0IC5jZWxsLW51bXtjb2xvcjp2YXIoLS1jb3JyZWN0LWRlZXApO30KLmNlbGwuYWN0aXZlIC5jZWxsLW51bXtjb2xvcjp2YXIoLS1vcmFuZ2UtZCk7fQoKLyogSGlkZGVuIG1vYmlsZSBpbnB1dCAqLwouaGlkZGVuLWlucHV0ewogIHBvc2l0aW9uOmFic29sdXRlO2xlZnQ6LTk5OTlweDt0b3A6LTk5OTlweDsKICBvcGFjaXR5OjA7cG9pbnRlci1ldmVudHM6bm9uZTsKfQoKLyogQ2x1ZXMgcGFuZWwgKi8KLmNsdWVzLXBhbmVsewogIGJhY2tncm91bmQ6dmFyKC0td2hpdGUpO2JvcmRlci1yYWRpdXM6dmFyKC0tcmFkaXVzKTsKICBwYWRkaW5nOjE4cHg7Ym94LXNoYWRvdzp2YXIoLS1zaGFkb3cpOwogIG1heC1oZWlnaHQ6Y2FsYygxMDB2aCAtIDE2MHB4KTsKICBvdmVyZmxvdy15OmF1dG87CiAgcG9zaXRpb246c3RpY2t5O3RvcDo4MHB4Owp9CkBtZWRpYShtYXgtd2lkdGg6OTgwcHgpewogIC5jbHVlcy1wYW5lbHtwb3NpdGlvbjpzdGF0aWM7bWF4LWhlaWdodDpub25lO30KfQouYWN0aXZlLWNsdWUtYm94ewogIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDEzNWRlZyx2YXIoLS1wcmltYXJ5KSx2YXIoLS1wcmltYXJ5LWwpKTsKICBjb2xvcjojZmZmO2JvcmRlci1yYWRpdXM6MTRweDtwYWRkaW5nOjE0cHggMTZweDsKICBtYXJnaW4tYm90dG9tOjE2cHg7Cn0KLmFjdGl2ZS1jbHVlLWxhYmVsewogIGZvbnQtc2l6ZTowLjcycmVtO2ZvbnQtd2VpZ2h0OjgwMDtsZXR0ZXItc3BhY2luZzoxLjVweDsKICBvcGFjaXR5OjAuOTttYXJnaW4tYm90dG9tOjRweDsKfQouYWN0aXZlLWNsdWUtdGV4dHtmb250LXNpemU6MC45MnJlbTtmb250LXdlaWdodDo3MDA7bGluZS1oZWlnaHQ6MS40NTt9Ci5hY3RpdmUtY2x1ZS1tZXRhewogIGRpc3BsYXk6ZmxleDtqdXN0aWZ5LWNvbnRlbnQ6c3BhY2UtYmV0d2VlbjthbGlnbi1pdGVtczpjZW50ZXI7CiAgZm9udC1zaXplOjAuNzRyZW07bWFyZ2luLXRvcDo4cHg7b3BhY2l0eTowLjkyO2ZvbnQtd2VpZ2h0OjcwMDsKfQouaGludC1zaG93bnsKICBtYXJnaW4tdG9wOjEwcHg7cGFkZGluZzoxMHB4IDEycHg7CiAgYmFja2dyb3VuZDpyZ2JhKDI1NSwyNTUsMjU1LDAuMTgpO2JvcmRlci1yYWRpdXM6MTBweDsKICBib3JkZXItbGVmdDozcHggc29saWQgI0ZGRUIzQjsKICBmb250LXNpemU6MC44MnJlbTtsaW5lLWhlaWdodDoxLjQ7CiAgZGlzcGxheTpub25lOwp9Ci5oaW50LXNob3duLnNob3d7ZGlzcGxheTpibG9jazthbmltYXRpb246c2xpZGVJbiAuM3M7fQouaGludC1zaG93bjo6YmVmb3Jle2NvbnRlbnQ6J/CfkqEgSGludDogJztmb250LXdlaWdodDo4MDA7Y29sb3I6I0ZGRUIzQjt9CkBrZXlmcmFtZXMgc2xpZGVJbntmcm9te29wYWNpdHk6MDt0cmFuc2Zvcm06dHJhbnNsYXRlWSgtNHB4KTt9dG97b3BhY2l0eToxO3RyYW5zZm9ybTp0cmFuc2xhdGVZKDApO319CgouYWN0aW9uLXJvd3sKICBkaXNwbGF5OmdyaWQ7Z3JpZC10ZW1wbGF0ZS1jb2x1bW5zOjFmciAxZnI7Z2FwOjhweDttYXJnaW4tYm90dG9tOjE4cHg7Cn0KLmFjdGlvbi1idG57CiAgcGFkZGluZzoxMXB4IDEycHg7Ym9yZGVyOm5vbmU7Ym9yZGVyLXJhZGl1czo1MHB4OwogIGZvbnQtZmFtaWx5OidOdW5pdG8nLHNhbnMtc2VyaWY7Zm9udC13ZWlnaHQ6ODAwO2ZvbnQtc2l6ZTowLjg1cmVtOwogIGN1cnNvcjpwb2ludGVyO3RyYW5zaXRpb246YWxsIC4yczsKICBtaW4taGVpZ2h0OjQ0cHg7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtqdXN0aWZ5LWNvbnRlbnQ6Y2VudGVyO2dhcDo1cHg7CiAgd2hpdGUtc3BhY2U6bm93cmFwOwp9Ci5hY3Rpb24tYnRuLnByaW1hcnl7YmFja2dyb3VuZDp2YXIoLS1wcmltYXJ5KTtjb2xvcjojZmZmO30KLmFjdGlvbi1idG4ucHJpbWFyeTpob3ZlcntiYWNrZ3JvdW5kOnZhcigtLXByaW1hcnktZCk7fQouYWN0aW9uLWJ0bi5zZWNvbmRhcnl7YmFja2dyb3VuZDp2YXIoLS1iZyk7Y29sb3I6dmFyKC0tcHJpbWFyeS1kKTtib3JkZXI6MS41cHggc29saWQgdmFyKC0tcHJpbWFyeS1sKTt9Ci5hY3Rpb24tYnRuLnNlY29uZGFyeTpob3ZlcntiYWNrZ3JvdW5kOnZhcigtLXByaW1hcnkpO2NvbG9yOiNmZmY7fQouYWN0aW9uLWJ0bi53YXJuaW5ne2JhY2tncm91bmQ6I0ZGRjNFMDtjb2xvcjp2YXIoLS1vcmFuZ2UtZCk7Ym9yZGVyOjEuNXB4IHNvbGlkIHZhcigtLW9yYW5nZSk7fQouYWN0aW9uLWJ0bi53YXJuaW5nOmhvdmVye2JhY2tncm91bmQ6dmFyKC0tb3JhbmdlKTtjb2xvcjojZmZmO30KLmFjdGlvbi1idG46ZGlzYWJsZWR7b3BhY2l0eTowLjQ1O2N1cnNvcjpub3QtYWxsb3dlZDt9CgouY2x1ZS1zZWN0aW9uLXRpdGxlewogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICBjb2xvcjp2YXIoLS1wcmltYXJ5LWQpO2ZvbnQtc2l6ZTowLjk1cmVtOwogIG1hcmdpbjoxNHB4IDAgOHB4O3BhZGRpbmctYm90dG9tOjZweDsKICBib3JkZXItYm90dG9tOjJweCBzb2xpZCB2YXIoLS1ib3JkZXIpOwogIGRpc3BsYXk6ZmxleDtqdXN0aWZ5LWNvbnRlbnQ6c3BhY2UtYmV0d2VlbjthbGlnbi1pdGVtczpjZW50ZXI7Cn0KLmNsdWUtc2VjdGlvbi10aXRsZSAuY291bnR7CiAgZm9udC1zaXplOjAuNzRyZW07Y29sb3I6dmFyKC0tdGV4dC1tdXRlZCk7Zm9udC13ZWlnaHQ6NzAwOwogIGJhY2tncm91bmQ6dmFyKC0tYmcpO3BhZGRpbmc6MnB4IDEwcHg7Ym9yZGVyLXJhZGl1czo1MHB4Owp9Ci5jbHVlLWxpc3R7bGlzdC1zdHlsZTpub25lO30KLmNsdWUtaXRlbXsKICBwYWRkaW5nOjlweCAxMnB4O2JvcmRlci1yYWRpdXM6MTBweDtjdXJzb3I6cG9pbnRlcjsKICBtYXJnaW4tYm90dG9tOjRweDt0cmFuc2l0aW9uOmJhY2tncm91bmQgLjE1czsKICBmb250LXNpemU6MC44NXJlbTtsaW5lLWhlaWdodDoxLjQ7CiAgZGlzcGxheTpmbGV4O2dhcDo4cHg7YWxpZ24taXRlbXM6ZmxleC1zdGFydDsKICBib3JkZXItbGVmdDozcHggc29saWQgdHJhbnNwYXJlbnQ7Cn0KLmNsdWUtaXRlbTpob3ZlcntiYWNrZ3JvdW5kOnZhcigtLWJnKTt9Ci5jbHVlLWl0ZW0uYWN0aXZle2JhY2tncm91bmQ6dmFyKC0tYWN0aXZlLXdvcmQpO2JvcmRlci1sZWZ0LWNvbG9yOnZhcigtLW9yYW5nZSk7Zm9udC13ZWlnaHQ6NzAwO30KLmNsdWUtaXRlbS5zb2x2ZWR7Y29sb3I6dmFyKC0tY29ycmVjdC1kZWVwKTt0ZXh0LWRlY29yYXRpb246bGluZS10aHJvdWdoO29wYWNpdHk6MC43O30KLmNsdWUtaXRlbS5zb2x2ZWQ6OmFmdGVye2NvbnRlbnQ6J+Kckyc7bWFyZ2luLWxlZnQ6YXV0bztjb2xvcjp2YXIoLS1jb3JyZWN0LWRlZXApO2ZvbnQtd2VpZ2h0OjgwMDt9Ci5jbHVlLW51bXsKICBmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7CiAgY29sb3I6dmFyKC0tcHJpbWFyeS1kKTttaW4td2lkdGg6MjJweDsKfQouY2x1ZS1pdGVtLnNvbHZlZCAuY2x1ZS1udW17Y29sb3I6dmFyKC0tY29ycmVjdC1kZWVwKTt9CgovKiBUb2FzdCBub3RpZmljYXRpb24gKi8KLnRvYXN0ewogIHBvc2l0aW9uOmZpeGVkO3RvcDo4MHB4O2xlZnQ6NTAlO3RyYW5zZm9ybTp0cmFuc2xhdGVYKC01MCUpIHRyYW5zbGF0ZVkoLTEwMHB4KTsKICBiYWNrZ3JvdW5kOnZhcigtLXdoaXRlKTtjb2xvcjp2YXIoLS10ZXh0KTsKICBwYWRkaW5nOjE0cHggMjJweDtib3JkZXItcmFkaXVzOjUwcHg7CiAgYm94LXNoYWRvdzp2YXIoLS1zaGFkb3ctbGcpOwogIHotaW5kZXg6MjAwOwogIGZvbnQtd2VpZ2h0OjcwMDtmb250LXNpemU6MC45MnJlbTsKICB0cmFuc2l0aW9uOnRyYW5zZm9ybSAuMzVzIGN1YmljLWJlemllciguMzQsMS40LC42NCwxKTsKICBkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2dhcDoxMHB4OwogIG1heC13aWR0aDo5MHZ3OwogIGJvcmRlci1sZWZ0OjVweCBzb2xpZCB2YXIoLS1wcmltYXJ5KTsKfQoudG9hc3Quc2hvd3t0cmFuc2Zvcm06dHJhbnNsYXRlWCgtNTAlKSB0cmFuc2xhdGVZKDApO30KLnRvYXN0LnN1Y2Nlc3N7Ym9yZGVyLWxlZnQtY29sb3I6dmFyKC0tY29ycmVjdC1kZWVwKTt9Ci50b2FzdC5lcnJvcntib3JkZXItbGVmdC1jb2xvcjp2YXIoLS13cm9uZy1kZWVwKTt9Ci50b2FzdC5pbmZve2JvcmRlci1sZWZ0LWNvbG9yOnZhcigtLW9yYW5nZSk7fQoudG9hc3QtaWNvbntmb250LXNpemU6MS40cmVtO30KCi8qIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAogICBMRVZFTCBDT01QTEVURSBNT0RBTAogICDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAgKi8KLm1vZGFsLW92ZXJsYXl7CiAgcG9zaXRpb246Zml4ZWQ7aW5zZXQ6MDsKICBiYWNrZ3JvdW5kOnJnYmEoMjcsNDIsMzEsMC43NSk7YmFja2Ryb3AtZmlsdGVyOmJsdXIoNnB4KTsKICB6LWluZGV4OjMwMDsKICBkaXNwbGF5Om5vbmU7YWxpZ24taXRlbXM6Y2VudGVyO2p1c3RpZnktY29udGVudDpjZW50ZXI7CiAgcGFkZGluZzoxOHB4Owp9Ci5tb2RhbC1vdmVybGF5LnNob3d7ZGlzcGxheTpmbGV4O2FuaW1hdGlvbjpmYWRlSW4gLjNzO30KLm1vZGFsewogIGJhY2tncm91bmQ6dmFyKC0td2hpdGUpO2JvcmRlci1yYWRpdXM6MjRweDsKICBtYXgtd2lkdGg6NDgwcHg7d2lkdGg6MTAwJTsKICBvdmVyZmxvdzpoaWRkZW47CiAgYW5pbWF0aW9uOnBvcEluIC40NXMgY3ViaWMtYmV6aWVyKC4zNCwxLjQsLjY0LDEpOwogIG1heC1oZWlnaHQ6OTB2aDtvdmVyZmxvdy15OmF1dG87Cn0KQGtleWZyYW1lcyBwb3BJbnsKICBmcm9te29wYWNpdHk6MDt0cmFuc2Zvcm06c2NhbGUoMC44NSk7fQogIHRve29wYWNpdHk6MTt0cmFuc2Zvcm06c2NhbGUoMSk7fQp9Ci5tb2RhbC1oZXJvewogIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDEzNWRlZyx2YXIoLS1wcmltYXJ5KSx2YXIoLS1wcmltYXJ5LWwpKTsKICBjb2xvcjojZmZmO3BhZGRpbmc6MzZweCAyMnB4IDI2cHg7dGV4dC1hbGlnbjpjZW50ZXI7cG9zaXRpb246cmVsYXRpdmU7CiAgb3ZlcmZsb3c6aGlkZGVuOwp9Ci5tb2RhbC1oZXJvOjpiZWZvcmV7CiAgY29udGVudDonJztwb3NpdGlvbjphYnNvbHV0ZTtpbnNldDowOwogIGJhY2tncm91bmQtaW1hZ2U6cmFkaWFsLWdyYWRpZW50KGNpcmNsZSxyZ2JhKDI1NSwyNTUsMjU1LDAuMSkgMXB4LHRyYW5zcGFyZW50IDFweCk7CiAgYmFja2dyb3VuZC1zaXplOjE4cHggMThweDsKfQoubW9kYWwtaGVybyBoMnsKICBmb250LWZhbWlseTonQmFsb28gMicsc2Fucy1zZXJpZjtmb250LXdlaWdodDo4MDA7CiAgZm9udC1zaXplOjEuN3JlbTttYXJnaW46NnB4IDA7cG9zaXRpb246cmVsYXRpdmU7ei1pbmRleDoxOwp9Ci5tb2RhbC1oZXJvIC50cm9waHl7Zm9udC1zaXplOjRyZW07ZGlzcGxheTpibG9jazttYXJnaW4tYm90dG9tOjZweDtwb3NpdGlvbjpyZWxhdGl2ZTt6LWluZGV4OjE7fQoubW9kYWwtaGVybyAuc3VidGl0bGV7Zm9udC1zaXplOjAuOTJyZW07b3BhY2l0eTowLjk1O3Bvc2l0aW9uOnJlbGF0aXZlO3otaW5kZXg6MTt9Ci5zdGFyc3sKICBkaXNwbGF5OmZsZXg7anVzdGlmeS1jb250ZW50OmNlbnRlcjtnYXA6OHB4OwogIG1hcmdpbi10b3A6MTRweDtwb3NpdGlvbjpyZWxhdGl2ZTt6LWluZGV4OjE7Cn0KLnN0YXJ7Zm9udC1zaXplOjJyZW07b3BhY2l0eTowLjM7dHJhbnNpdGlvbjphbGwgLjRzO2Rpc3BsYXk6aW5saW5lLWJsb2NrO30KLnN0YXIuYWN0aXZle29wYWNpdHk6MTthbmltYXRpb246c3RhclBvcCAuNXM7fQpAa2V5ZnJhbWVzIHN0YXJQb3B7CiAgMCV7dHJhbnNmb3JtOnNjYWxlKDApIHJvdGF0ZSgtMTgwZGVnKTt9CiAgNjAle3RyYW5zZm9ybTpzY2FsZSgxLjMpIHJvdGF0ZSgyMGRlZyk7fQogIDEwMCV7dHJhbnNmb3JtOnNjYWxlKDEpIHJvdGF0ZSgwZGVnKTt9Cn0KCi5tb2RhbC1ib2R5e3BhZGRpbmc6MjRweDt9Ci5zY29yZS1jYXJkewogIGJhY2tncm91bmQ6bGluZWFyLWdyYWRpZW50KDEzNWRlZywjRjFGOEU5LCNEQ0VEQzgpOwogIGJvcmRlci1yYWRpdXM6MTZweDtwYWRkaW5nOjE4cHg7dGV4dC1hbGlnbjpjZW50ZXI7bWFyZ2luLWJvdHRvbToxNnB4Owp9Ci5zY29yZS1jYXJkIC5iaWctbnVtewogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICBmb250LXNpemU6M3JlbTtjb2xvcjp2YXIoLS1wcmltYXJ5LWQpO2xpbmUtaGVpZ2h0OjE7Cn0KLnNjb3JlLWNhcmQgLmxibHtmb250LXNpemU6MC44NXJlbTtjb2xvcjp2YXIoLS10ZXh0LW11dGVkKTtmb250LXdlaWdodDo3MDA7bWFyZ2luLXRvcDo0cHg7fQouc2NvcmUtZ3JpZHsKICBkaXNwbGF5OmdyaWQ7Z3JpZC10ZW1wbGF0ZS1jb2x1bW5zOjFmciAxZnI7Z2FwOjEwcHg7bWFyZ2luLWJvdHRvbToxOHB4Owp9Ci5zY29yZS1pdGVtewogIGJhY2tncm91bmQ6dmFyKC0tY3JlYW0pO2JvcmRlci1yYWRpdXM6MTJweDtwYWRkaW5nOjEycHg7dGV4dC1hbGlnbjpjZW50ZXI7CiAgYm9yZGVyOjFweCBzb2xpZCB2YXIoLS1ib3JkZXIpOwp9Ci5zY29yZS1pdGVtIC52ewogIGZvbnQtZmFtaWx5OidCYWxvbyAyJyxzYW5zLXNlcmlmO2ZvbnQtd2VpZ2h0OjgwMDsKICBmb250LXNpemU6MS40cmVtO2NvbG9yOnZhcigtLXByaW1hcnktZCk7bGluZS1oZWlnaHQ6MTtkaXNwbGF5OmJsb2NrOwp9Ci5zY29yZS1pdGVtIC5se2ZvbnQtc2l6ZTowLjc0cmVtO2NvbG9yOnZhcigtLXRleHQtbXV0ZWQpO2ZvbnQtd2VpZ2h0OjcwMDttYXJnaW4tdG9wOjRweDt9Ci5ib251cy1yb3d7CiAgYmFja2dyb3VuZDojRkZGOEUxO2JvcmRlci1yYWRpdXM6MTJweDtwYWRkaW5nOjEwcHggMTRweDsKICBmb250LXNpemU6MC44NXJlbTtmb250LXdlaWdodDo3MDA7Y29sb3I6I0U2NTEwMDsKICBkaXNwbGF5OmZsZXg7YWxpZ24taXRlbXM6Y2VudGVyO2dhcDoxMHB4O21hcmdpbi1ib3R0b206OHB4Owp9Ci5tb2RhbC1hY3Rpb25ze2Rpc3BsYXk6ZmxleDtnYXA6MTBweDttYXJnaW4tdG9wOjE4cHg7fQoubW9kYWwtYnRuewogIGZsZXg6MTtwYWRkaW5nOjEzcHg7Ym9yZGVyOm5vbmU7Ym9yZGVyLXJhZGl1czo1MHB4OwogIGZvbnQtZmFtaWx5OidOdW5pdG8nLHNhbnMtc2VyaWY7Zm9udC13ZWlnaHQ6ODAwO2ZvbnQtc2l6ZTowLjkycmVtOwogIGN1cnNvcjpwb2ludGVyO3RyYW5zaXRpb246YWxsIC4yczttaW4taGVpZ2h0OjQ4cHg7CiAgZGlzcGxheTpmbGV4O2FsaWduLWl0ZW1zOmNlbnRlcjtqdXN0aWZ5LWNvbnRlbnQ6Y2VudGVyO2dhcDo2cHg7Cn0KLm1vZGFsLWJ0bi5wcmltYXJ5e2JhY2tncm91bmQ6dmFyKC0tcHJpbWFyeSk7Y29sb3I6I2ZmZjt9Ci5tb2RhbC1idG4ucHJpbWFyeTpob3ZlcntiYWNrZ3JvdW5kOnZhcigtLXByaW1hcnktZCk7dHJhbnNmb3JtOnRyYW5zbGF0ZVkoLTFweCk7fQoubW9kYWwtYnRuLnNlY29uZGFyeXtiYWNrZ3JvdW5kOnZhcigtLWJnKTtjb2xvcjp2YXIoLS1wcmltYXJ5LWQpO2JvcmRlcjoxLjVweCBzb2xpZCB2YXIoLS1wcmltYXJ5LWwpO30KLm1vZGFsLWJ0bi5zZWNvbmRhcnk6aG92ZXJ7YmFja2dyb3VuZDp2YXIoLS1wcmltYXJ5KTtjb2xvcjojZmZmO30KCi8qIEZsb2F0aW5nIGFjdGlvbiBidXR0b24gZm9yIG1vYmlsZSBrZXlib2FyZCBoZWxwICovCi5tb2JpbGUta2V5c3sKICBkaXNwbGF5Om5vbmU7CiAgcG9zaXRpb246Zml4ZWQ7Ym90dG9tOjE0cHg7bGVmdDoxNHB4O3JpZ2h0OjE0cHg7CiAgYmFja2dyb3VuZDp2YXIoLS13aGl0ZSk7Ym9yZGVyLXJhZGl1czoxNnB4OwogIGJveC1zaGFkb3c6dmFyKC0tc2hhZG93LWxnKTsKICBwYWRkaW5nOjhweDt6LWluZGV4OjQwOwogIGdyaWQtdGVtcGxhdGUtY29sdW1uczpyZXBlYXQoOSwxZnIpOwogIGdhcDo0cHg7Cn0KLm1vYmlsZS1rZXlzLnNob3d7ZGlzcGxheTpncmlkO30KLm1rZXl7CiAgYmFja2dyb3VuZDp2YXIoLS1iZyk7CiAgYm9yZGVyOm5vbmU7Ym9yZGVyLXJhZGl1czo4cHg7CiAgcGFkZGluZzoxMHB4IDA7CiAgZm9udC1mYW1pbHk6J0JhbG9vIDInLHNhbnMtc2VyaWY7Zm9udC13ZWlnaHQ6ODAwOwogIGZvbnQtc2l6ZTowLjk1cmVtO2NvbG9yOnZhcigtLXByaW1hcnktZCk7CiAgY3Vyc29yOnBvaW50ZXI7bWluLWhlaWdodDo0MnB4Owp9Ci5ta2V5OmFjdGl2ZXtiYWNrZ3JvdW5kOnZhcigtLXByaW1hcnkpO2NvbG9yOiNmZmY7fQoubWtleS53aWRle2dyaWQtY29sdW1uOnNwYW4gMjtiYWNrZ3JvdW5kOnZhcigtLXdyb25nKTtjb2xvcjp2YXIoLS13cm9uZy1kZWVwKTt9Ci5ta2V5LmFjdGlvbntiYWNrZ3JvdW5kOnZhcigtLXByaW1hcnkpO2NvbG9yOiNmZmY7fQoKQG1lZGlhKG1heC13aWR0aDo2MDBweCl7CiAgLmxldmVsLWNhcmRze2dyaWQtdGVtcGxhdGUtY29sdW1uczoxZnI7fQogIC5zdGF0cy1ncmlke2dyaWQtdGVtcGxhdGUtY29sdW1uczpyZXBlYXQoMiwxZnIpO30KICAuZ2FtZS10b29sYmFye3BhZGRpbmc6OHB4IDEwcHg7Z2FwOjZweDt9CiAgLnRiLWx2bHtmb250LXNpemU6MC45cmVtO30KICAuZ3JpZC1wYW5lbHtwYWRkaW5nOjEwcHg7fQogIC5jbHVlcy1wYW5lbHtwYWRkaW5nOjE0cHg7bWF4LWhlaWdodDpub25lO30KICAuZ2FtZS1sYXlvdXR7Z2FwOjEycHg7fQogIC5tb2RhbC1oZXJvIGgye2ZvbnQtc2l6ZToxLjRyZW07fQogIC5zY29yZS1jYXJkIC5iaWctbnVte2ZvbnQtc2l6ZToyLjRyZW07fQp9Cjwvc3R5bGU+CjwvaGVhZD4KPGJvZHk+Cgo8ZGl2IGNsYXNzPSJsZWF2ZXMiPjwvZGl2PgoKPCEtLSBIRUFERVIgLS0+CjxoZWFkZXIgY2xhc3M9ImFwcC1oZWFkZXIiPgogIDxkaXYgY2xhc3M9ImJyYW5kIj5PTU5JR1JJRDwvZGl2PgogIDxkaXYgY2xhc3M9ImJyYW5kLXRhZyI+Q2xhc3MgNyDCtyBCaW9sb2d5IMK3IE51dHJpdGlvbiAmYW1wOyBIeWdpZW5lPC9kaXY+CiAgPGRpdiBjbGFzcz0ieHAtZGlzcGxheSI+PHNwYW4gY2xhc3M9InhwLWljb24iPuKtkDwvc3Bhbj48c3BhbiBpZD0iaGRyWHAiPjA8L3NwYW4+IFhQPC9kaXY+CjwvaGVhZGVyPgoKPCEtLSDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgICBXRUxDT01FIFNDUkVFTgogICAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAtLT4KPHNlY3Rpb24gaWQ9IndlbGNvbWVTY3JlZW4iIGNsYXNzPSJzY3JlZW4gYWN0aXZlIj4KICA8ZGl2IGNsYXNzPSJ3ZWxjb21lIj4KICAgIDxkaXYgY2xhc3M9IndlbGNvbWUtaGVybyI+CiAgICAgIDxzcGFuIGNsYXNzPSJ3ZWxjb21lLWljb24iPvCfjLE8L3NwYW4+CiAgICAgIDxoMT5BZG9sZXNjZW50IE51dHJpdGlvbiAmYW1wOyBIeWdpZW5lPGJyPkNyb3Nzd29yZCBDaGFsbGVuZ2U8L2gxPgogICAgICA8ZGl2IGNsYXNzPSJ0YWdsaW5lIj5DbGFzcyA3IEJpb2xvZ3kgIOKAoiAgU2Vzc2lvbiAzLzMgIOKAoiAgQSBTdGFnZSBvZiBHcm93dGggYW5kIENoYW5nZTwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJ3ZWxjb21lLW1ldGEiPgogICAgICAgIDxzcGFuIGNsYXNzPSJtZXRhLXBpbGwiPvCfjq8gMjAgUXVlc3Rpb25zPC9zcGFuPgogICAgICAgIDxzcGFuIGNsYXNzPSJtZXRhLXBpbGwiPvCfk4ogMjAwIFhQIE1heDwvc3Bhbj4KICAgICAgICA8c3BhbiBjbGFzcz0ibWV0YS1waWxsIj7wn6epIDIgTGV2ZWxzPC9zcGFuPgogICAgICAgIDxzcGFuIGNsYXNzPSJtZXRhLXBpbGwiPuKPsSA44oCTMTUgbWluL2xldmVsPC9zcGFuPgogICAgICA8L2Rpdj4KICAgIDwvZGl2PgoKICAgIDxkaXYgY2xhc3M9InN0YXRzLWdyaWQiIGlkPSJzdGF0c0dyaWQiPgogICAgICA8ZGl2IGNsYXNzPSJzdGF0LWl0ZW0iPjxzcGFuIGNsYXNzPSJzdGF0LW51bSIgaWQ9InN0VG90YWxYcCI+MDwvc3Bhbj48c3BhbiBjbGFzcz0ic3RhdC1sYmwiPlRvdGFsIFhQPC9zcGFuPjwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJzdGF0LWl0ZW0iPjxzcGFuIGNsYXNzPSJzdGF0LW51bSIgaWQ9InN0U29sdmVkIj4wPC9zcGFuPjxzcGFuIGNsYXNzPSJzdGF0LWxibCI+U29sdmVkPC9zcGFuPjwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJzdGF0LWl0ZW0iPjxzcGFuIGNsYXNzPSJzdGF0LW51bSIgaWQ9InN0QWNjdXJhY3kiPuKAlDwvc3Bhbj48c3BhbiBjbGFzcz0ic3RhdC1sYmwiPkFjY3VyYWN5PC9zcGFuPjwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJzdGF0LWl0ZW0iPjxzcGFuIGNsYXNzPSJzdGF0LW51bSIgaWQ9InN0TGV2ZWxzIj4wLzI8L3NwYW4+PHNwYW4gY2xhc3M9InN0YXQtbGJsIj5MZXZlbHMgRG9uZTwvc3Bhbj48L2Rpdj4KICAgIDwvZGl2PgoKICAgIDxkaXYgY2xhc3M9ImxldmVsLWNhcmRzIj4KICAgICAgPGRpdiBjbGFzcz0ibGV2ZWwtY2FyZCIgaWQ9Imx2bDFDYXJkIiBvbmNsaWNrPSJzdGFydExldmVsKDEpIj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtYmFkZ2Ugc3RhcnRlciI+U1RBUlRFUjwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9Imx2bC1udW0iPkxFVkVMIDE8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtdGl0bGUiPvCfpZcgTnV0cmllbnRzICZhbXA7IEJhbGFuY2VkIERpZXQ8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtZGVzYyI+S2V5IG51dHJpZW50cywgZm9vZCBzb3VyY2VzLCBiYWxhbmNlZC1kaWV0IGNvbXBvbmVudHMgYW5kIG51dHJpdGlvbmFsIGRlZmljaWVuY2llcy48L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtc3RhdHMiPgogICAgICAgICAgPHNwYW4+MTAgY2x1ZXMgwrcgMTAwIFhQPC9zcGFuPgogICAgICAgICAgPHN0cm9uZyBpZD0ibHZsMUJlc3QiPuKAlDwvc3Ryb25nPgogICAgICAgIDwvZGl2PgogICAgICAgIDxidXR0b24gY2xhc3M9Imx2bC1hY3Rpb24iPuKWtiBQbGF5IExldmVsIDE8L2J1dHRvbj4KICAgICAgPC9kaXY+CgogICAgICA8ZGl2IGNsYXNzPSJsZXZlbC1jYXJkIGxvY2tlZCIgaWQ9Imx2bDJDYXJkIiBvbmNsaWNrPSJzdGFydExldmVsKDIpIj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtYmFkZ2UgbG9ja2VkIiBpZD0ibHZsMkJhZGdlIj7wn5SSIExPQ0tFRDwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9Imx2bC1udW0iPkxFVkVMIDI8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJsdmwtdGl0bGUiPvCfp7wgSHlnaWVuZSAmYW1wOyBIZWFsdGh5IEhhYml0czwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9Imx2bC1kZXNjIj5QZXJzb25hbCBoeWdpZW5lLCBtZW5zdHJ1YWwgaHlnaWVuZSwgcGh5c2ljYWwgYWN0aXZpdHksIGhhcm1mdWwgc3Vic3RhbmNlcyBhbmQgbXl0aC1idXN0aW5nLjwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9Imx2bC1zdGF0cyI+CiAgICAgICAgICA8c3Bhbj4xMCBjbHVlcyDCtyAxMDAgWFA8L3NwYW4+CiAgICAgICAgICA8c3Ryb25nIGlkPSJsdmwyQmVzdCI+4oCUPC9zdHJvbmc+CiAgICAgICAgPC9kaXY+CiAgICAgICAgPGJ1dHRvbiBjbGFzcz0ibHZsLWFjdGlvbiIgaWQ9Imx2bDJCdG4iPvCflJIgQ29tcGxldGUgTGV2ZWwgMSBGaXJzdDwvYnV0dG9uPgogICAgICA8L2Rpdj4KICAgIDwvZGl2PgoKICAgIDxkaXYgY2xhc3M9IndlbGNvbWUtaW5mbyI+CiAgICAgIDxzdHJvbmc+8J+TiyBIb3cgdG8gUGxheTwvc3Ryb25nPgogICAgICDigKIgQ2xpY2sgYSBjbHVlIG9yIGEgbnVtYmVyZWQgY2VsbCB0byBzZWxlY3QgYSB3b3JkLjxicj4KICAgICAg4oCiIFR5cGUgbGV0dGVycyB1c2luZyB5b3VyIGtleWJvYXJkIChvciB0YXAta2V5cyBvbiBtb2JpbGUpIHRvIGZpbGwgdGhlIGdyaWQuPGJyPgogICAgICDigKIgUHJlc3MgPHN0cm9uZz5DaGVjazwvc3Ryb25nPiB3aGVuIGEgd29yZCBpcyBmaWxsZWQg4oCUIGNvcnJlY3QgY2VsbHMgdHVybiBncmVlbiBhbmQgeW91IGVhcm4gPHN0cm9uZz4rMTAgWFA8L3N0cm9uZz4uPGJyPgogICAgICDigKIgQWZ0ZXIgMiB3cm9uZyBhdHRlbXB0cyB5b3UnbGwgZ2V0IGEgPHN0cm9uZz5oaW50PC9zdHJvbmc+LiBTb2x2aW5nIHdpdGggYSBoaW50IGdpdmVzIDxzdHJvbmc+KzUgWFA8L3N0cm9uZz4uPGJyPgogICAgICDigKIgU3R1Y2s/IFVzZSA8c3Ryb25nPlJldmVhbCBMZXR0ZXI8L3N0cm9uZz4gKC01IFhQKSBvciA8c3Ryb25nPlJldmVhbCBXb3JkPC9zdHJvbmc+ICgtMjAgWFApLjxicj4KICAgICAg4oCiIFNvbHZlIGEgbGV2ZWwgd2l0aG91dCBhbnkgaGludHMgZm9yIGEgPHN0cm9uZz4rMjAgWFAgQ2xlYW4gU3dlZXAgYm9udXMhPC9zdHJvbmc+CiAgICA8L2Rpdj4KICA8L2Rpdj4KPC9zZWN0aW9uPgoKPCEtLSDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKICAgICBHQU1FIFNDUkVFTgogICAgIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkCAtLT4KPHNlY3Rpb24gaWQ9ImdhbWVTY3JlZW4iIGNsYXNzPSJzY3JlZW4iPgogIDxkaXYgY2xhc3M9ImdhbWUiPgoKICAgIDxkaXYgY2xhc3M9ImdhbWUtdG9vbGJhciI+CiAgICAgIDxidXR0b24gY2xhc3M9InRiLWJhY2siIG9uY2xpY2s9ImJhY2tUb01lbnUoKSI+4oaQIE1lbnU8L2J1dHRvbj4KICAgICAgPGRpdiBjbGFzcz0idGItbHZsIiBpZD0idGJMdmxUaXRsZSI+TGV2ZWwgMTwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJ0Yi1wcm9ncmVzcyI+CiAgICAgICAgPHNwYW4gY2xhc3M9ImZpbGxlZCIgaWQ9InRiU29sdmVkIj4wPC9zcGFuPiAvIDxzcGFuIGlkPSJ0YlRvdGFsIj4xMDwvc3Bhbj4gc29sdmVkCiAgICAgIDwvZGl2PgogICAgPC9kaXY+CgogICAgPGRpdiBjbGFzcz0iZ2FtZS1sYXlvdXQiPgoKICAgICAgPCEtLSBHUklEIC0tPgogICAgICA8ZGl2IGNsYXNzPSJncmlkLXBhbmVsIj4KICAgICAgICA8ZGl2IGNsYXNzPSJncmlkLXdyYXAiIGlkPSJncmlkV3JhcCI+PC9kaXY+CiAgICAgICAgPGlucHV0IGNsYXNzPSJoaWRkZW4taW5wdXQiIGlkPSJoaWRkZW5JbnB1dCIgdHlwZT0idGV4dCIgYXV0b2NvbXBsZXRlPSJvZmYiIG1heGxlbmd0aD0iMSI+CiAgICAgIDwvZGl2PgoKICAgICAgPCEtLSBDTFVFUyAmIEFDVElPTlMgLS0+CiAgICAgIDxkaXYgY2xhc3M9ImNsdWVzLXBhbmVsIiBpZD0iY2x1ZXNQYW5lbCI+CgogICAgICAgIDxkaXYgY2xhc3M9ImFjdGl2ZS1jbHVlLWJveCI+CiAgICAgICAgICA8ZGl2IGNsYXNzPSJhY3RpdmUtY2x1ZS1sYWJlbCIgaWQ9ImFjTGFiZWwiPlNFTEVDVCBBIENMVUU8L2Rpdj4KICAgICAgICAgIDxkaXYgY2xhc3M9ImFjdGl2ZS1jbHVlLXRleHQiIGlkPSJhY1RleHQiPkNsaWNrIGFueSBudW1iZXJlZCBjZWxsIG9yIGFueSBjbHVlIGluIHRoZSBsaXN0IGJlbG93IHRvIGJlZ2luLjwvZGl2PgogICAgICAgICAgPGRpdiBjbGFzcz0iYWN0aXZlLWNsdWUtbWV0YSIgaWQ9ImFjTWV0YSI+PC9kaXY+CiAgICAgICAgICA8ZGl2IGNsYXNzPSJoaW50LXNob3duIiBpZD0iaGludFNob3duIj48L2Rpdj4KICAgICAgICA8L2Rpdj4KCiAgICAgICAgPGRpdiBjbGFzcz0iYWN0aW9uLXJvdyI+CiAgICAgICAgICA8YnV0dG9uIGNsYXNzPSJhY3Rpb24tYnRuIHByaW1hcnkiIGlkPSJidG5DaGVjayIgb25jbGljaz0iY2hlY2tBbnN3ZXIoKSI+4pyTIENoZWNrIFdvcmQ8L2J1dHRvbj4KICAgICAgICAgIDxidXR0b24gY2xhc3M9ImFjdGlvbi1idG4gc2Vjb25kYXJ5IiBpZD0iYnRuQ2xlYXIiIG9uY2xpY2s9ImNsZWFyV29yZCgpIj7ijKsgQ2xlYXI8L2J1dHRvbj4KICAgICAgICAgIDxidXR0b24gY2xhc3M9ImFjdGlvbi1idG4gd2FybmluZyIgaWQ9ImJ0blJldmVhbEwiIG9uY2xpY2s9InJldmVhbE9uZUxldHRlcigpIj7wn5SNIFJldmVhbCBMZXR0ZXIgKC01IFhQKTwvYnV0dG9uPgogICAgICAgICAgPGJ1dHRvbiBjbGFzcz0iYWN0aW9uLWJ0biB3YXJuaW5nIiBpZD0iYnRuUmV2ZWFsVyIgb25jbGljaz0icmV2ZWFsV2hvbGVXb3JkKCkiPvCfkqEgUmV2ZWFsIFdvcmQgKC0yMCBYUCk8L2J1dHRvbj4KICAgICAgICA8L2Rpdj4KCiAgICAgICAgPGRpdiBjbGFzcz0iY2x1ZS1zZWN0aW9uLXRpdGxlIj7wn5ONIEFjcm9zcyA8c3BhbiBjbGFzcz0iY291bnQiIGlkPSJhY3Jvc3NDb3VudCI+MDwvc3Bhbj48L2Rpdj4KICAgICAgICA8dWwgY2xhc3M9ImNsdWUtbGlzdCIgaWQ9ImFjcm9zc0xpc3QiPjwvdWw+CgogICAgICAgIDxkaXYgY2xhc3M9ImNsdWUtc2VjdGlvbi10aXRsZSI+4qyHIERvd24gPHNwYW4gY2xhc3M9ImNvdW50IiBpZD0iZG93bkNvdW50Ij4wPC9zcGFuPjwvZGl2PgogICAgICAgIDx1bCBjbGFzcz0iY2x1ZS1saXN0IiBpZD0iZG93bkxpc3QiPjwvdWw+CiAgICAgIDwvZGl2PgoKICAgIDwvZGl2PgogIDwvZGl2Pgo8L3NlY3Rpb24+Cgo8IS0tIExFVkVMIENPTVBMRVRFIE1PREFMIC0tPgo8ZGl2IGNsYXNzPSJtb2RhbC1vdmVybGF5IiBpZD0ibW9kYWwiPgogIDxkaXYgY2xhc3M9Im1vZGFsIj4KICAgIDxkaXYgY2xhc3M9Im1vZGFsLWhlcm8iPgogICAgICA8c3BhbiBjbGFzcz0idHJvcGh5IiBpZD0ibW9kYWxUcm9waHkiPvCfj4Y8L3NwYW4+CiAgICAgIDxkaXYgY2xhc3M9InN1YnRpdGxlIiBpZD0ibW9kYWxTdWJ0aXRsZSI+TGV2ZWwgQ29tcGxldGUhPC9kaXY+CiAgICAgIDxoMiBpZD0ibW9kYWxUaXRsZSI+T3V0c3RhbmRpbmchPC9oMj4KICAgICAgPGRpdiBjbGFzcz0ic3RhcnMiIGlkPSJtb2RhbFN0YXJzIj4KICAgICAgICA8c3BhbiBjbGFzcz0ic3RhciI+4q2QPC9zcGFuPjxzcGFuIGNsYXNzPSJzdGFyIj7irZA8L3NwYW4+PHNwYW4gY2xhc3M9InN0YXIiPuKtkDwvc3Bhbj4KICAgICAgPC9kaXY+CiAgICA8L2Rpdj4KICAgIDxkaXYgY2xhc3M9Im1vZGFsLWJvZHkiPgogICAgICA8ZGl2IGNsYXNzPSJzY29yZS1jYXJkIj4KICAgICAgICA8ZGl2IGNsYXNzPSJiaWctbnVtIiBpZD0ibW9kYWxYcCI+KzAgWFA8L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJsYmwiPlhQIGVhcm5lZCB0aGlzIGxldmVsPC9kaXY+CiAgICAgIDwvZGl2PgogICAgICA8ZGl2IGNsYXNzPSJzY29yZS1ncmlkIj4KICAgICAgICA8ZGl2IGNsYXNzPSJzY29yZS1pdGVtIj48c3BhbiBjbGFzcz0idiIgaWQ9Im1vZGFsU29sdmVkIj4wLzEwPC9zcGFuPjxzcGFuIGNsYXNzPSJsIj5Xb3JkcyBTb2x2ZWQ8L3NwYW4+PC9kaXY+CiAgICAgICAgPGRpdiBjbGFzcz0ic2NvcmUtaXRlbSI+PHNwYW4gY2xhc3M9InYiIGlkPSJtb2RhbEFjY3VyYWN5Ij4wJTwvc3Bhbj48c3BhbiBjbGFzcz0ibCI+Rmlyc3QtVHJ5IEFjY3VyYWN5PC9zcGFuPjwvZGl2PgogICAgICAgIDxkaXYgY2xhc3M9InNjb3JlLWl0ZW0iPjxzcGFuIGNsYXNzPSJ2IiBpZD0ibW9kYWxIaW50cyI+MDwvc3Bhbj48c3BhbiBjbGFzcz0ibCI+SGludHMgVXNlZDwvc3Bhbj48L2Rpdj4KICAgICAgICA8ZGl2IGNsYXNzPSJzY29yZS1pdGVtIj48c3BhbiBjbGFzcz0idiIgaWQ9Im1vZGFsVGltZSI+MDowMDwvc3Bhbj48c3BhbiBjbGFzcz0ibCI+VGltZTwvc3Bhbj48L2Rpdj4KICAgICAgPC9kaXY+CiAgICAgIDxkaXYgaWQ9Im1vZGFsQm9udXNlcyI+PC9kaXY+CiAgICAgIDxkaXYgY2xhc3M9Im1vZGFsLWFjdGlvbnMiIGlkPSJtb2RhbEFjdGlvbnMiPjwvZGl2PgogICAgPC9kaXY+CiAgPC9kaXY+CjwvZGl2PgoKPCEtLSBUT0FTVCAtLT4KPGRpdiBjbGFzcz0idG9hc3QiIGlkPSJ0b2FzdCI+CiAgPHNwYW4gY2xhc3M9InRvYXN0LWljb24iIGlkPSJ0b2FzdEljb24iPuKckzwvc3Bhbj4KICA8c3BhbiBpZD0idG9hc3RUZXh0Ij5Db3JyZWN0ITwvc3Bhbj4KPC9kaXY+Cgo8IS0tIE1vYmlsZSBvbi1zY3JlZW4ga2V5Ym9hcmQgLS0+CjxkaXYgY2xhc3M9Im1vYmlsZS1rZXlzIiBpZD0ibW9iaWxlS2V5cyI+PC9kaXY+Cgo8c2NyaXB0PgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIENST1NTV09SRCBEQVRBIChnZW5lcmF0ZWQgZnJvbSBHREQpCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApjb25zdCBDUk9TU1dPUkRfREFUQSA9IHsibGV2ZWwxIjpbeyJ3b3JkIjoiQURPTEVTQ0VOQ0UiLCJkaXNwbGF5IjoiQURPTEVTQ0VOQ0UiLCJyb3ciOjUsImNvbCI6MiwiZGlyIjoiQUNST1NTIiwiY2x1ZSI6IlRoZSByYXBpZCBncm93dGggcGhhc2UgZnJvbSBjaGlsZGhvb2QgdG8gYWR1bHRob29kLCByb3VnaGx5IGJldHdlZW4gYWdlcyAxMCB0byAxOSwgZHVyaW5nIHdoaWNoIG51dHJpdGlvbmFsIG5lZWRzIGluY3JlYXNlIHNpZ25pZmljYW50bHkiLCJ0b3BpYyI6Ik92ZXJ2aWV3IiwiaGludCI6IlRoaW5rIGFib3V0IHRoZSBzdGFnZSB5b3UgYXJlIGluIHJpZ2h0IG5vdyDigJQgaXQgc3RhcnRzIGFyb3VuZCBhZ2UgMTAgYW5kIGVuZHMgYXJvdW5kIDE5LCBhbmQgeW91ciBib2R5IGdyb3dzIHRoZSBmYXN0ZXN0LiJ9LHsid29yZCI6IlBST1RFSU5TIiwiZGlzcGxheSI6IlBST1RFSU5TIiwicm93Ijo5LCJjb2wiOjMsImRpciI6IkFDUk9TUyIsImNsdWUiOiJOdXRyaWVudHMgdGhhdCBidWlsZCBtdXNjbGVzLCByZXBhaXIgYm9keSB0aXNzdWVzLCBhbmQgYXJlIGZvdW5kIGluIG1pbGssIGRhbCwgZWdncywgYW5kIHBhbmVlciIsInRvcGljIjoiS2V5IE51dHJpZW50cyIsImhpbnQiOiJEYWwsIGVnZ3MsIG1pbGssIGFuZCBwYW5lZXIgYWxsIHN1cHBseSB0aGlzIGJvZHktYnVpbGRpbmcgbnV0cmllbnQuIn0seyJ3b3JkIjoiQ0FMQ0lVTSIsImRpc3BsYXkiOiJDQUxDSVVNIiwicm93IjoxLCJjb2wiOjcsImRpciI6IkFDUk9TUyIsImNsdWUiOiJUaGUgbWluZXJhbCB0aGF0IHN0cmVuZ3RoZW5zIGJvbmVzIGFuZCB0ZWV0aCBhbmQgaXMgZm91bmQgaW4gbWlsaywgY3VyZCwgYW5kIHJhZ2kiLCJ0b3BpYyI6IktleSBOdXRyaWVudHMiLCJoaW50IjoiVGhpbmsgb2YgYSBnbGFzcyBvZiBtaWxrIG9yIGEgYm93bCBvZiBjdXJkLiBUaGlzIG1pbmVyYWwgbWFrZXMgeW91ciBib25lcyBzdHJvbmcgYW5kIHRlZXRoIGhlYWx0aHkuIn0seyJ3b3JkIjoiSVJPTiIsImRpc3BsYXkiOiJJUk9OIiwicm93IjoxMSwiY29sIjo3LCJkaXIiOiJET1dOIiwiY2x1ZSI6IlRoZSBtaW5lcmFsIGVzcGVjaWFsbHkgaW1wb3J0YW50IGZvciBhZG9sZXNjZW50IGdpcmxzIHRvIGNvbXBlbnNhdGUgZm9yIGJsb29kIGxvc3MgYW5kIHByZXZlbnQgYW5hZW1pYTsgZm91bmQgaW4gc3BpbmFjaCwgamFnZ2VyeSwgYW5kIGRhdGVzIiwidG9waWMiOiJLZXkgTnV0cmllbnRzIiwiaGludCI6IlJhdmkgZmVsdCBwYWxlIGFuZCB0aXJlZCDigJQgaGlzIGRvY3RvciBzYWlkIGhlIHdhcyBtaXNzaW5nIHRoaXMgbWluZXJhbCBmb3VuZCBpbiBzcGluYWNoIGFuZCBqYWdnZXJ5LiJ9LHsid29yZCI6IkJBTEFOQ0VERElFVCIsImRpc3BsYXkiOiJCQUxBTkNFRCBESUVUIiwicm93IjowLCJjb2wiOjgsImRpciI6IkRPV04iLCJjbHVlIjoiQSBkaWV0IHRoYXQgaW5jbHVkZXMgY2FyYm9oeWRyYXRlcywgcHJvdGVpbnMsIGZhdHMsIHZpdGFtaW5zLCBtaW5lcmFscywgYW5kIHdhdGVyIGluIHRoZSByaWdodCBhbW91bnRzICh0d28gd29yZHMsIG5vIHNwYWNlKSIsInRvcGljIjoiTnV0cml0aW9uIiwiaGludCI6IkEgdGhhbGkgd2l0aCByaWNlLCBkYWwsIHNhYnppLCBjdXJkLCBhbmQgZnJ1aXQg4oCUIHRoaXMgaXMgdGhlIGJlc3QgZXhhbXBsZSBvZiBhIF9fXyBfX18gKHR3byB3b3Jkcywgbm8gc3BhY2UpLiJ9LHsid29yZCI6IkNBUkJPSFlEUkFURVMiLCJkaXNwbGF5IjoiQ0FSQk9IWURSQVRFUyIsInJvdyI6NywiY29sIjoxLCJkaXIiOiJBQ1JPU1MiLCJjbHVlIjoiVGhlIG51dHJpZW50IGdyb3VwIHRoYXQgcHJvdmlkZXMgdGhlIGJvZHkncyBwcmltYXJ5IGVuZXJneSBhbmQgaW5jbHVkZXMgcmljZSwgcm90aSwgYW5kIGJyZWFkIiwidG9waWMiOiJLZXkgTnV0cmllbnRzIiwiaGludCI6IlJpY2UsIHJvdGksIGJyZWFkIOKAlCB0aGVzZSBwcm92aWRlIHlvdXIgYm9keSdzIG1haW4gZW5lcmd5LiJ9LHsid29yZCI6IlZJVEFNSU5BIiwiZGlzcGxheSI6IlZJVEFNSU4gQSIsInJvdyI6MTEsImNvbCI6NiwiZGlyIjoiQUNST1NTIiwiY2x1ZSI6IlZpdGFtaW4gZm91bmQgaW4gY2Fycm90cyBhbmQgcGFwYXlhIHRoYXQgc3VwcG9ydHMgaGVhbHRoeSBleWVzIGFuZCBza2luIChubyBzcGFjZSkiLCJ0b3BpYyI6IktleSBOdXRyaWVudHMiLCJoaW50IjoiQ2Fycm90cyBhcmUgb3JhbmdlIGJlY2F1c2Ugb2YgdGhpcyB2aXRhbWluIOKAlCBpdCBhbHNvIHByb3RlY3RzIHlvdXIgZXllcyBhbmQgc2tpbi4ifSx7IndvcmQiOiJBTkFFTUlBIiwiZGlzcGxheSI6IkFOQUVNSUEiLCJyb3ciOjAsImNvbCI6MCwiZGlyIjoiQUNST1NTIiwiY2x1ZSI6IkEgY29uZGl0aW9uIGNhdXNlZCBieSBpcm9uIGRlZmljaWVuY3kgaW4gYWRvbGVzY2VudHMsIG1ha2luZyB0aGVtIGxvb2sgcGFsZSBhbmQgZmVlbCB0aXJlZCIsInRvcGljIjoiRGVmaWNpZW5jeSIsImhpbnQiOiJXaGVuIHRoZXJlIGlzIG5vdCBlbm91Z2ggaXJvbiwgdGhlIGJsb29kIGxhY2tzIGhhZW1vZ2xvYmluIGFuZCB0aGlzIGNvbmRpdGlvbiByZXN1bHRzLiJ9LHsid29yZCI6IkdST1dUSFBIQVNFIiwiZGlzcGxheSI6IkdST1dUSCBQSEFTRSIsInJvdyI6MywiY29sIjowLCJkaXIiOiJBQ1JPU1MiLCJjbHVlIjoiQWRvbGVzY2VudHMgZXhwZXJpZW5jZSB0aGlzIHNlY29uZC1mYXN0ZXN0IHBlcmlvZCBvZiBncm93dGgg4oCUIGZhc3RlciB0aGFuIGFueSBvdGhlciBzdGFnZSBleGNlcHQgaW5mYW5jeSAodHdvIHdvcmRzLCBubyBzcGFjZSkiLCJ0b3BpYyI6Ik92ZXJ2aWV3IiwiaGludCI6IkR1cmluZyBhZG9sZXNjZW5jZSwgeW91ciBib25lcywgbXVzY2xlcywgYW5kIGJyYWluIGFsbCBkZXZlbG9wIHJhcGlkbHkg4oCUIHRoaXMgaXMgY2FsbGVkIGEgX19fIF9fXy4ifSx7IndvcmQiOiJKQUdHRVJZIiwiZGlzcGxheSI6IkpBR0dFUlkiLCJyb3ciOjgsImNvbCI6MCwiZGlyIjoiRE9XTiIsImNsdWUiOiJUaGUgbmF0dXJhbCBzd2VldCBzdWJzdGFuY2UgbWFkZSBmcm9tIHN1Z2FyY2FuZSB0aGF0IGlzIHJpY2ggaW4gaXJvbiBhbmQgY29tbW9ubHkgcmVjb21tZW5kZWQgZm9yIGFkb2xlc2NlbnQgZ2lybHMiLCJ0b3BpYyI6IkZvb2QgU291cmNlcyIsImhpbnQiOiJUaGlzIGRhcmstYnJvd24gbmF0dXJhbCBzd2VldGVuZXIgZnJvbSBzdWdhcmNhbmUgaXMgcmVjb21tZW5kZWQgZm9yIGFkb2xlc2NlbnQgZ2lybHMg4oCUIGl0IGlzIHJpY2ggaW4gaXJvbi4ifV0sImxldmVsMiI6W3sid29yZCI6IlNFQkFDRU9VUyIsImRpc3BsYXkiOiJTRUJBQ0VPVVMiLCJyb3ciOjEwLCJjb2wiOjAsImRpciI6IkFDUk9TUyIsImNsdWUiOiJUaGUgc2tpbiBnbGFuZHMgdGhhdCBiZWNvbWUgdmVyeSBhY3RpdmUgZHVyaW5nIGFkb2xlc2NlbmNlLCBwcm9kdWNpbmcgZXhjZXNzIG9pbCB0aGF0IGNhbiBibG9jayBwb3JlcyBhbmQgY2F1c2UgcGltcGxlcyIsInRvcGljIjoiUGVyc29uYWwgSHlnaWVuZSIsImhpbnQiOiJUaGVzZSBhcmUgdGhlIHNraW4ncyBvaWwtcHJvZHVjaW5nIGdsYW5kcy4gVGhleSBiZWNvbWUgb3ZlcmFjdGl2ZSBkdXJpbmcgcHViZXJ0eSwgbWFraW5nIHNraW4gb2lseS4ifSx7IndvcmQiOiJIWUdJRU5FIiwiZGlzcGxheSI6IkhZR0lFTkUiLCJyb3ciOjEsImNvbCI6MiwiZGlyIjoiQUNST1NTIiwiY2x1ZSI6IlNhbml0YXJ5IHByb2R1Y3RzIG11c3QgYmUgY2hhbmdlZCBldmVyeSA0IHRvIDYgaG91cnMgdG8gbWFpbnRhaW4gdGhpcyBkdXJpbmcgbWVuc3RydWF0aW9uIiwidG9waWMiOiJNZW5zdHJ1YWwgSHlnaWVuZSIsImhpbnQiOiJUaGluayBhYm91dCB3aHkgeW91IHdhc2ggeW91ciBoYW5kcyBiZWZvcmUgbWVhbHMg4oCUIGtlZXBpbmcgeW91ciBib2R5IGNsZWFuIHRvIHByZXZlbnQgZGlzZWFzZSBpcyBjYWxsZWQgX19fLiJ9LHsid29yZCI6Ik1FTlNUUlVBVElPTiIsImRpc3BsYXkiOiJNRU5TVFJVQVRJT04iLCJyb3ciOjAsImNvbCI6NiwiZGlyIjoiRE9XTiIsImNsdWUiOiJUaGUgbmF0dXJhbCBwcm9jZXNzIGluIGdpcmxzIGR1cmluZyB3aGljaCB0aGUgaW5uZXIgbGluaW5nIG9mIHRoZSB1dGVydXMgaXMgc2hlZCBtb250aGx5IGFzIGJsb29kIGZsb3dzIG91dCB0aHJvdWdoIHRoZSB2YWdpbmEiLCJ0b3BpYyI6Ik1lbnN0cnVhbCBIeWdpZW5lIiwiaGludCI6IlRoaXMgbW9udGhseSBwcm9jZXNzIGJlZ2lucyBpbiBnaXJscyBkdXJpbmcgYWRvbGVzY2VuY2UuIEJsb29kIGZsb3dzIGZvciAz4oCTNyBkYXlzIGFzIHRoZSB1dGVydXMgbGluaW5nIGlzIHNoZWQuIn0seyJ3b3JkIjoiRU5ET1JQSElOUyIsImRpc3BsYXkiOiJFTkRPUlBISU5TIiwicm93IjoxLCJjb2wiOjgsImRpciI6IkRPV04iLCJjbHVlIjoiSGFwcHkgaG9ybW9uZXMgcmVsZWFzZWQgZHVyaW5nIHBoeXNpY2FsIGV4ZXJjaXNlIHRoYXQgcmVkdWNlIHN0cmVzcyBhbmQgYm9vc3QgbW9vZCBpbiBhZG9sZXNjZW50cyIsInRvcGljIjoiUGh5c2ljYWwgQWN0aXZpdHkiLCJoaW50IjoiV2hlbiB5b3UgZXhlcmNpc2UsIHlvdXIgYnJhaW4gcmVsZWFzZXMgdGhlc2UgY2hlbWljYWxzIOKAlCB0aGV5IGFyZSBvZnRlbiBjYWxsZWQgJ2hhcHB5IGhvcm1vbmVzLicifSx7IndvcmQiOiJHVVRLQSIsImRpc3BsYXkiOiJHVVRLQSIsInJvdyI6OSwiY29sIjoxMywiZGlyIjoiRE9XTiIsImNsdWUiOiJIYXJtZnVsIHN1YnN0YW5jZSBtYWRlIGZyb20gdG9iYWNjbyBhbmQgYXJlY2EgbnV0IHRoYXQgY2F1c2VzIG1vdXRoIGNhbmNlciwgdG9vdGggbG9zcywgYW5kIGJsZWVkaW5nIGd1bXMgaW4gYWRvbGVzY2VudHMiLCJ0b3BpYyI6Ikhhcm1mdWwgU3Vic3RhbmNlcyIsImhpbnQiOiJBIHBvdWNoLXNoYXBlZCB0b2JhY2NvIHByb2R1Y3Qgc29sZCBuZWFyIHNjaG9vbHMg4oCUIGl0IGlzIGhpZ2hseSBhZGRpY3RpdmUgYW5kIGNhdXNlcyBtb3V0aCBjYW5jZXIuIn0seyJ3b3JkIjoiUEVSU09OQUxIWUdJRU5FIiwiZGlzcGxheSI6IlBFUlNPTkFMIEhZR0lFTkUiLCJyb3ciOjcsImNvbCI6MCwiZGlyIjoiQUNST1NTIiwiY2x1ZSI6IlRoZSBwcmFjdGljZSBvZiBrZWVwaW5nIHlvdXIgYm9keSBjbGVhbiB0aHJvdWdoIHJlZ3VsYXIgYmF0aGluZywgYnJ1c2hpbmcsIGNsZWFuIGNsb3RoZXMsIGFuZCBuYWlsIHRyaW1taW5nIHRvIHByZXZlbnQgaW5mZWN0aW9uICh0d28gd29yZHMsIG5vIHNwYWNlKSIsInRvcGljIjoiUGVyc29uYWwgSHlnaWVuZSIsImhpbnQiOiJCYXRoaW5nIGRhaWx5LCBicnVzaGluZyB0d2ljZSwgdHJpbW1pbmcgbmFpbHMg4oCUIGFsbCB0aGVzZSBoYWJpdHMgdG9nZXRoZXIgYXJlIGNhbGxlZCBfX18gX19fLiJ9LHsid29yZCI6IkZBTFNFIiwiZGlzcGxheSI6IkZBTFNFIiwicm93Ijo5LCJjb2wiOjMsImRpciI6IkRPV04iLCJjbHVlIjoiVHJ1ZSBvciBGYWxzZTogT25seSBib3lzIG5lZWQgZXh0cmEgbnV0cml0aW9uIGR1cmluZyBhZG9sZXNjZW5jZSDigJQgdGhlIGFuc3dlciB0byB0aGlzIG15dGgiLCJ0b3BpYyI6Ik15dGhzICYgRmFjdHMiLCJoaW50IjoiQm90aCBib3lzIEFORCBnaXJscyBuZWVkIGV4dHJhIG51dHJpdGlvbi4gSXMgdGhlIHN0YXRlbWVudCAnT25seSBib3lzIG5lZWQgbW9yZSBmb29kJyB0cnVlIG9yIGZhbHNlPyJ9LHsid29yZCI6IldBTEtJTkciLCJkaXNwbGF5IjoiV0FMS0lORyIsInJvdyI6MywiY29sIjoxMSwiZGlyIjoiRE9XTiIsImNsdWUiOiJTaW1wbGUgcGh5c2ljYWwgYWN0aXZpdHkgb2YganVzdCAzMCBtaW51dGVzIGRhaWx5IHRoYXQgaW1wcm92ZXMgYnJhaW4gZnVuY3Rpb24gYW5kIGVtb3Rpb25hbCBoZWFsdGgiLCJ0b3BpYyI6IlBoeXNpY2FsIEFjdGl2aXR5IiwiaGludCI6IlRoaXMgc2ltcGxlIDMwLW1pbnV0ZSBkYWlseSBhY3Rpdml0eSBpbXByb3ZlcyBicmFpbiBmdW5jdGlvbiwgbW9vZCwgYW5kIGJvbmUgc3RyZW5ndGgg4oCUIG5vIGVxdWlwbWVudCBuZWVkZWQhIn0seyJ3b3JkIjoiQkhBUkFUIiwiZGlzcGxheSI6IkJIQVJBVCIsInJvdyI6MCwiY29sIjo5LCJkaXIiOiJBQ1JPU1MiLCJjbHVlIjoiVGhlIGdvdmVybm1lbnQgY2FtcGFpZ24gbGF1bmNoZWQgaW4gSW5kaWEgdG8gcHJldmVudCBzdWJzdGFuY2UgYWJ1c2UgYW1vbmcgYWRvbGVzY2VudHM6IE5hc2hhIE11a3QgX19fIiwidG9waWMiOiJTb2NpYWwgQXdhcmVuZXNzIiwiaGludCI6IkNvbXBsZXRlIHRoZSBjYW1wYWlnbiBuYW1lOiAnTmFzaGEgTXVrdCBfX18nIOKAlCBhIGdvdmVybm1lbnQgaW5pdGlhdGl2ZSBhZ2FpbnN0IGRydWcgYWJ1c2UgaW4gSW5kaWEuIn0seyJ3b3JkIjoiTlVUUklUSU9OIiwiZGlzcGxheSI6Ik5VVFJJVElPTiIsInJvdyI6NCwiY29sIjoxLCJkaXIiOiJBQ1JPU1MiLCJjbHVlIjoiVGhlIHNjaWVudGlmaWMgd29yZCBmb3IgdGhlIHN0dWR5IG9mIG51dHJpZW50cywgdGhlaXIgZnVuY3Rpb25zLCBhbmQgdGhlaXIgcm9sZSBpbiBtYWludGFpbmluZyBoZWFsdGggYW5kIGdyb3d0aCIsInRvcGljIjoiT3ZlcnZpZXciLCJoaW50IjoiVGhlIHNjaWVuY2Ugb2YgZm9vZCwgbnV0cmllbnRzLCBhbmQgaG93IHRoZXkgYWZmZWN0IHRoZSBib2R5IGlzIGNhbGxlZCBfX18uIn1dfTsKCmNvbnN0IEdSSURfU0laRSA9IDE1Owpjb25zdCBTVE9SQUdFX0tFWSA9ICdvbW5pZ3JpZF9udXRyaXRpb25fY3Jvc3N3b3JkX3YxJzsKCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgUEVSU0lTVEVOVCBTVEFURQovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKbGV0IHNhdmVkID0ge307CnRyeSB7IHNhdmVkID0gSlNPTi5wYXJzZShsb2NhbFN0b3JhZ2UuZ2V0SXRlbShTVE9SQUdFX0tFWSkgfHwgJ3t9Jyk7IH0gY2F0Y2goZSkgeyBzYXZlZCA9IHt9OyB9Cgpjb25zdCBwbGF5ZXJTdGF0ZSA9IHsKICB0b3RhbFhwOiBzYXZlZC50b3RhbFhwIHx8IDAsCiAgbGV2ZWxzQ29tcGxldGVkOiBzYXZlZC5sZXZlbHNDb21wbGV0ZWQgfHwgW10sCiAgbGV2ZWwxQmVzdDogc2F2ZWQubGV2ZWwxQmVzdCB8fCBudWxsLAogIGxldmVsMkJlc3Q6IHNhdmVkLmxldmVsMkJlc3QgfHwgbnVsbCwKICB0b3RhbFNvbHZlZDogc2F2ZWQudG90YWxTb2x2ZWQgfHwgMCwKICB0b3RhbEF0dGVtcHRzOiBzYXZlZC50b3RhbEF0dGVtcHRzIHx8IDAsCiAgdG90YWxDb3JyZWN0Rmlyc3RUcnk6IHNhdmVkLnRvdGFsQ29ycmVjdEZpcnN0VHJ5IHx8IDAsCn07CmZ1bmN0aW9uIHNhdmVQbGF5ZXIoKXsKICB0cnl7IGxvY2FsU3RvcmFnZS5zZXRJdGVtKFNUT1JBR0VfS0VZLCBKU09OLnN0cmluZ2lmeShwbGF5ZXJTdGF0ZSkpOyB9Y2F0Y2goZSl7fQp9CgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIEdBTUUgU1RBVEUgKHBlci1sZXZlbCwgdHJhbnNpZW50KQovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKbGV0IGdhbWUgPSBudWxsOwpmdW5jdGlvbiBuZXdHYW1lKGxldmVsTnVtKXsKICBjb25zdCB3b3JkcyA9IENST1NTV09SRF9EQVRBWydsZXZlbCcrbGV2ZWxOdW1dOwogIC8vIEJ1aWxkIGdyaWQ6IGVhY2ggY2VsbCBlaXRoZXIgbnVsbCAoYmxvY2tlZCkgb3Ige2xldHRlciwgdXNlckxldHRlciwgY2x1ZU51bT8sIHdvcmRzOiBbe3dvcmRJZHgsIGRpciwgcG9zfV19CiAgY29uc3QgZ3JpZCA9IEFycmF5LmZyb20oe2xlbmd0aDpHUklEX1NJWkV9LCAoKSA9PiBBcnJheS5mcm9tKHtsZW5ndGg6R1JJRF9TSVpFfSwgKCkgPT4gbnVsbCkpOwogIC8vIEZpcnN0IHBhc3M6IHBsYWNlIGxldHRlcnMKICB3b3Jkcy5mb3JFYWNoKCh3LCBpZHgpID0+IHsKICAgIGZvcihsZXQgaT0wO2k8dy53b3JkLmxlbmd0aDtpKyspewogICAgICBjb25zdCByID0gdy5kaXI9PT0nQUNST1NTJyA/IHcucm93IDogdy5yb3craTsKICAgICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICAgIGlmKCFncmlkW3JdW2NdKSBncmlkW3JdW2NdID0ge2xldHRlcjp3LndvcmRbaV0sIHVzZXJMZXR0ZXI6JycsIHdvcmRzOltdLCBjb3JyZWN0OmZhbHNlLCByZXZlYWxlZDpmYWxzZX07CiAgICAgIGdyaWRbcl1bY10ud29yZHMucHVzaCh7d29yZElkeDppZHgsIGRpcjp3LmRpciwgcG9zOml9KTsKICAgIH0KICB9KTsKICAvLyBTZWNvbmQgcGFzczogYXNzaWduIGNsdWUgbnVtYmVycyAocmVhZGluZyBvcmRlcikKICBsZXQgbiA9IDE7CiAgY29uc3Qgd29yZENsdWVNYXAgPSB7fTsgLy8gd29yZElkeCAtPiBjbHVlIG51bWJlcgogIGZvcihsZXQgcj0wO3I8R1JJRF9TSVpFO3IrKyl7CiAgICBmb3IobGV0IGM9MDtjPEdSSURfU0laRTtjKyspewogICAgICBpZighZ3JpZFtyXVtjXSkgY29udGludWU7CiAgICAgIGxldCBzdGFydHMgPSBmYWxzZTsKICAgICAgZ3JpZFtyXVtjXS53b3Jkcy5mb3JFYWNoKHdmID0+IHsKICAgICAgICBpZih3Zi5wb3MgPT09IDApewogICAgICAgICAgaWYoISh3Zi53b3JkSWR4IGluIHdvcmRDbHVlTWFwKSl7CiAgICAgICAgICAgIHdvcmRDbHVlTWFwW3dmLndvcmRJZHhdID0gbjsKICAgICAgICAgIH0KICAgICAgICAgIHN0YXJ0cyA9IHRydWU7CiAgICAgICAgfQogICAgICB9KTsKICAgICAgaWYoc3RhcnRzKXsKICAgICAgICBncmlkW3JdW2NdLmNsdWVOdW0gPSBuOwogICAgICAgIG4rKzsKICAgICAgfQogICAgfQogIH0KCiAgcmV0dXJuIHsKICAgIGxldmVsTnVtLAogICAgd29yZHMsCiAgICBncmlkLAogICAgd29yZENsdWVNYXAsCiAgICBhY3RpdmVXb3JkSWR4OiBudWxsLAogICAgYWN0aXZlQ2VsbElkeDogMCwgLy8gcG9zaXRpb24gd2l0aGluIGFjdGl2ZSB3b3JkCiAgICBhdHRlbXB0czogd29yZHMubWFwKCgpPT4wKSwKICAgIGhpbnRzVXNlZEZvcjogbmV3IFNldCgpLAogICAgcmV2ZWFsc1VzZWRGb3I6IG5ldyBTZXQoKSwKICAgIHJldmVhbExldHRlcnNVc2VkOiAwLAogICAgcmV2ZWFsV29yZHNVc2VkOiAwLAogICAgc29sdmVkV29yZHM6IG5ldyBTZXQoKSwKICAgIGNvcnJlY3RGaXJzdFRyeTogMCwKICAgIHN0YXJ0VGltZTogRGF0ZS5ub3coKSwKICAgIGxldmVsWHA6IDAsCiAgICBsZXZlbENvbXBsZXRlOiBmYWxzZSwKICB9Owp9CgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIFNPVU5EIChXZWIgQXVkaW8gQVBJKQovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKbGV0IGF1ZGlvQ3R4ID0gbnVsbDsKZnVuY3Rpb24gYWMoKXsgaWYoIWF1ZGlvQ3R4KSBhdWRpb0N0eCA9IG5ldyAod2luZG93LkF1ZGlvQ29udGV4dHx8d2luZG93LndlYmtpdEF1ZGlvQ29udGV4dCkoKTsgcmV0dXJuIGF1ZGlvQ3R4OyB9CmZ1bmN0aW9uIHRvbmUoZnJlcSwgZHVyLCB0eXBlPSdzaW5lJywgdm9sPTAuMTgpewogIHRyeXsKICAgIGNvbnN0IGN0eCA9IGFjKCk7CiAgICBjb25zdCBvID0gY3R4LmNyZWF0ZU9zY2lsbGF0b3IoKSwgZyA9IGN0eC5jcmVhdGVHYWluKCk7CiAgICBvLnR5cGUgPSB0eXBlOyBvLmZyZXF1ZW5jeS52YWx1ZSA9IGZyZXE7CiAgICBnLmdhaW4uc2V0VmFsdWVBdFRpbWUoMCwgY3R4LmN1cnJlbnRUaW1lKTsKICAgIGcuZ2Fpbi5saW5lYXJSYW1wVG9WYWx1ZUF0VGltZSh2b2wsIGN0eC5jdXJyZW50VGltZSswLjAxMik7CiAgICBnLmdhaW4uZXhwb25lbnRpYWxSYW1wVG9WYWx1ZUF0VGltZSgwLjAwMSwgY3R4LmN1cnJlbnRUaW1lK2R1cik7CiAgICBvLmNvbm5lY3QoZyk7IGcuY29ubmVjdChjdHguZGVzdGluYXRpb24pOwogICAgby5zdGFydCgpOyBvLnN0b3AoY3R4LmN1cnJlbnRUaW1lK2R1ciswLjAyKTsKICB9Y2F0Y2goZSl7fQp9CmZ1bmN0aW9uIHNuZENvcnJlY3QoKXsgdG9uZSg2NjAsMC4xMCwnc2luZScsMC4xOCk7IHNldFRpbWVvdXQoKCk9PnRvbmUoODgwLDAuMTgsJ3NpbmUnLDAuMTgpLDkwKTsgfQpmdW5jdGlvbiBzbmRXcm9uZygpeyB0b25lKDE4MCwwLjE2LCdzYXd0b290aCcsMC4xMCk7IH0KZnVuY3Rpb24gc25kSGludCgpeyB0b25lKDQyMCwwLjA2LCd0cmlhbmdsZScsMC4xMik7IHNldFRpbWVvdXQoKCk9PnRvbmUoNTYwLDAuMTAsJ3RyaWFuZ2xlJywwLjEyKSw2MCk7IH0KZnVuY3Rpb24gc25kQ29tcGxldGUoKXsKICBbNTIzLDY1OSw3ODQsMTA0Nl0uZm9yRWFjaCgoZixpKT0+c2V0VGltZW91dCgoKT0+dG9uZShmLDAuMTgsJ3NpbmUnLDAuMTgpLCBpKjE0MCkpOwp9CmZ1bmN0aW9uIHNuZFR5cGUoKXsgdG9uZSg5MDAsMC4wMjUsJ3NxdWFyZScsMC4wNSk7IH0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgU0NSRUVOIE1BTkFHRU1FTlQKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIHNob3dTY3JlZW4oaWQpewogIGRvY3VtZW50LnF1ZXJ5U2VsZWN0b3JBbGwoJy5zY3JlZW4nKS5mb3JFYWNoKHMgPT4gcy5jbGFzc0xpc3QucmVtb3ZlKCdhY3RpdmUnKSk7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoaWQpLmNsYXNzTGlzdC5hZGQoJ2FjdGl2ZScpOwogIHdpbmRvdy5zY3JvbGxUbygwLDApOwp9CgpmdW5jdGlvbiB1cGRhdGVXZWxjb21lKCl7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2hkclhwJykudGV4dENvbnRlbnQgPSBwbGF5ZXJTdGF0ZS50b3RhbFhwOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdzdFRvdGFsWHAnKS50ZXh0Q29udGVudCA9IHBsYXllclN0YXRlLnRvdGFsWHA7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3N0U29sdmVkJykudGV4dENvbnRlbnQgPSBwbGF5ZXJTdGF0ZS50b3RhbFNvbHZlZDsKICBjb25zdCBhY2MgPSBwbGF5ZXJTdGF0ZS50b3RhbEF0dGVtcHRzID4gMAogICAgPyBNYXRoLnJvdW5kKChwbGF5ZXJTdGF0ZS50b3RhbENvcnJlY3RGaXJzdFRyeS9wbGF5ZXJTdGF0ZS50b3RhbEF0dGVtcHRzKSoxMDApKyclJwogICAgOiAn4oCUJzsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnc3RBY2N1cmFjeScpLnRleHRDb250ZW50ID0gYWNjOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdzdExldmVscycpLnRleHRDb250ZW50ID0gcGxheWVyU3RhdGUubGV2ZWxzQ29tcGxldGVkLmxlbmd0aCsnLzInOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsdmwxQmVzdCcpLnRleHRDb250ZW50ID0gcGxheWVyU3RhdGUubGV2ZWwxQmVzdCA/IHBsYXllclN0YXRlLmxldmVsMUJlc3QrJyBYUCcgOiAn4oCUJzsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbHZsMkJlc3QnKS50ZXh0Q29udGVudCA9IHBsYXllclN0YXRlLmxldmVsMkJlc3QgPyBwbGF5ZXJTdGF0ZS5sZXZlbDJCZXN0KycgWFAnIDogJ+KAlCc7CgogIC8vIExvY2sgc3RhdGUKICBjb25zdCBsMSA9IHBsYXllclN0YXRlLmxldmVsc0NvbXBsZXRlZC5pbmNsdWRlcygxKTsKICBjb25zdCBsMiA9IHBsYXllclN0YXRlLmxldmVsc0NvbXBsZXRlZC5pbmNsdWRlcygyKTsKICBjb25zdCBsdmwxQ2FyZCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsdmwxQ2FyZCcpOwogIGNvbnN0IGx2bDJDYXJkID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2x2bDJDYXJkJyk7CiAgY29uc3QgbHZsMkJ0biAgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbHZsMkJ0bicpOwogIGNvbnN0IGx2bDJCYWRnZSA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdsdmwyQmFkZ2UnKTsKICBpZihsMSl7CiAgICBsdmwyQ2FyZC5jbGFzc0xpc3QucmVtb3ZlKCdsb2NrZWQnKTsKICAgIGx2bDJCdG4udGV4dENvbnRlbnQgPSAn4pa2IFBsYXkgTGV2ZWwgMic7CiAgICBsdmwyQmFkZ2UuY2xhc3NOYW1lID0gJ2x2bC1iYWRnZSBhZHZhbmNlZCc7CiAgICBsdmwyQmFkZ2UudGV4dENvbnRlbnQgPSAnQURWQU5DRUQnOwogIH0KICBpZihsMSkgbHZsMUNhcmQuY2xhc3NMaXN0LmFkZCgnY29tcGxldGVkJyk7CiAgaWYobDIpIGx2bDJDYXJkLmNsYXNzTGlzdC5hZGQoJ2NvbXBsZXRlZCcpOwogIGlmKGwxICYmIGx2bDFDYXJkLnF1ZXJ5U2VsZWN0b3IoJy5sdmwtYmFkZ2UnKSl7CiAgICBjb25zdCBiID0gbHZsMUNhcmQucXVlcnlTZWxlY3RvcignLmx2bC1iYWRnZScpOwogICAgaWYobDEgJiYgIWwyKSB7IGIuY2xhc3NOYW1lPSdsdmwtYmFkZ2UgZG9uZSc7IGIudGV4dENvbnRlbnQ9J+KckyBET05FJzsgfQogIH0KICBpZihsMiAmJiBsdmwyQ2FyZC5xdWVyeVNlbGVjdG9yKCcubHZsLWJhZGdlJykpewogICAgY29uc3QgYiA9IGx2bDJDYXJkLnF1ZXJ5U2VsZWN0b3IoJy5sdmwtYmFkZ2UnKTsKICAgIGIuY2xhc3NOYW1lPSdsdmwtYmFkZ2UgZG9uZSc7IGIudGV4dENvbnRlbnQ9J+KckyBET05FJzsKICB9Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgU1RBUlQgLyBFTkQgTEVWRUwKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIHN0YXJ0TGV2ZWwobil7CiAgaWYobiA9PT0gMiAmJiAhcGxheWVyU3RhdGUubGV2ZWxzQ29tcGxldGVkLmluY2x1ZGVzKDEpKXsKICAgIHNob3dUb2FzdCgn8J+UkiBDb21wbGV0ZSBMZXZlbCAxIGZpcnN0IHRvIHVubG9jayBMZXZlbCAyJywgJ2luZm8nKTsKICAgIHJldHVybjsKICB9CiAgZ2FtZSA9IG5ld0dhbWUobik7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3RiTHZsVGl0bGUnKS50ZXh0Q29udGVudCA9CiAgICBuPT09MSA/ICfwn6WXIExldmVsIDEg4oCUIE51dHJpZW50cyAmIEJhbGFuY2VkIERpZXQnCiAgICAgICAgICA6ICfwn6e8IExldmVsIDIg4oCUIEh5Z2llbmUgJiBIZWFsdGh5IEhhYml0cyc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3RiVG90YWwnKS50ZXh0Q29udGVudCA9IGdhbWUud29yZHMubGVuZ3RoOwogIHJlbmRlckdyaWQoKTsKICByZW5kZXJDbHVlcygpOwogIC8vIEF1dG8tc2VsZWN0IGZpcnN0IGNsdWUKICBjb25zdCBmaXJzdEFjcm9zcyA9IGdhbWUud29yZHMuZmluZEluZGV4KHcgPT4gdy5kaXI9PT0nQUNST1NTJyk7CiAgc2VsZWN0V29yZChmaXJzdEFjcm9zcyAhPT0gLTEgPyBmaXJzdEFjcm9zcyA6IDApOwogIHNob3dTY3JlZW4oJ2dhbWVTY3JlZW4nKTsKICBidWlsZE1vYmlsZUtleXMoKTsKICAvLyBlbnN1cmUgbW9iaWxlIGtleXMgdmlzaWJsZSBvbiBzbWFsbCBzY3JlZW5zCiAgaWYod2luZG93LmlubmVyV2lkdGggPCA2MDApIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2JpbGVLZXlzJykuY2xhc3NMaXN0LmFkZCgnc2hvdycpOwp9CgpmdW5jdGlvbiBiYWNrVG9NZW51KCl7CiAgaWYoZ2FtZSAmJiAhZ2FtZS5sZXZlbENvbXBsZXRlKXsKICAgIGlmKCFjb25maXJtKCdFeGl0IHRoaXMgbGV2ZWw/IFlvdXIgcHJvZ3Jlc3Mgd2lsbCBiZSBsb3N0LicpKSByZXR1cm47CiAgfQogIGdhbWUgPSBudWxsOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2JpbGVLZXlzJykuY2xhc3NMaXN0LnJlbW92ZSgnc2hvdycpOwogIHVwZGF0ZVdlbGNvbWUoKTsKICBzaG93U2NyZWVuKCd3ZWxjb21lU2NyZWVuJyk7Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgUkVOREVSIEdSSUQKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIHJlbmRlckdyaWQoKXsKICBjb25zdCB3cmFwID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2dyaWRXcmFwJyk7CiAgd3JhcC5zdHlsZS5ncmlkVGVtcGxhdGVDb2x1bW5zID0gYHJlcGVhdCgke0dSSURfU0laRX0sMWZyKWA7CiAgd3JhcC5zdHlsZS5ncmlkVGVtcGxhdGVSb3dzID0gYHJlcGVhdCgke0dSSURfU0laRX0sMWZyKWA7CiAgd3JhcC5pbm5lckhUTUwgPSAnJzsKICBmb3IobGV0IHI9MDtyPEdSSURfU0laRTtyKyspewogICAgZm9yKGxldCBjPTA7YzxHUklEX1NJWkU7YysrKXsKICAgICAgY29uc3QgY2VsbCA9IGdhbWUuZ3JpZFtyXVtjXTsKICAgICAgY29uc3QgZGl2ID0gZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgnZGl2Jyk7CiAgICAgIGRpdi5jbGFzc05hbWUgPSAnY2VsbCc7CiAgICAgIGRpdi5kYXRhc2V0LnIgPSByOyBkaXYuZGF0YXNldC5jID0gYzsKICAgICAgaWYoIWNlbGwpewogICAgICAgIGRpdi5jbGFzc0xpc3QuYWRkKCdibG9ja2VkJyk7CiAgICAgIH0gZWxzZSB7CiAgICAgICAgaWYoY2VsbC5jbHVlTnVtKXsKICAgICAgICAgIGNvbnN0IG51bSA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ3NwYW4nKTsKICAgICAgICAgIG51bS5jbGFzc05hbWUgPSAnY2VsbC1udW0nOwogICAgICAgICAgbnVtLnRleHRDb250ZW50ID0gY2VsbC5jbHVlTnVtOwogICAgICAgICAgZGl2LmFwcGVuZENoaWxkKG51bSk7CiAgICAgICAgfQogICAgICAgIGNvbnN0IHR4dCA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ3NwYW4nKTsKICAgICAgICB0eHQuY2xhc3NOYW1lID0gJ2NlbGwtbGV0dGVyJzsKICAgICAgICB0eHQudGV4dENvbnRlbnQgPSBjZWxsLnVzZXJMZXR0ZXIgfHwgJyc7CiAgICAgICAgZGl2LmFwcGVuZENoaWxkKHR4dCk7CiAgICAgICAgZGl2LmFkZEV2ZW50TGlzdGVuZXIoJ2NsaWNrJywgKCkgPT4gb25DZWxsQ2xpY2socixjKSk7CiAgICAgIH0KICAgICAgd3JhcC5hcHBlbmRDaGlsZChkaXYpOwogICAgfQogIH0KICByZWZyZXNoR3JpZFN0eWxlcygpOwp9CgpmdW5jdGlvbiByZWZyZXNoR3JpZFN0eWxlcygpewogIGNvbnN0IHcgPSBnYW1lLmFjdGl2ZVdvcmRJZHggIT0gbnVsbCA/IGdhbWUud29yZHNbZ2FtZS5hY3RpdmVXb3JkSWR4XSA6IG51bGw7CiAgY29uc3QgY2VsbHMgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnZ3JpZFdyYXAnKS5jaGlsZHJlbjsKICBmb3IobGV0IHI9MDtyPEdSSURfU0laRTtyKyspewogICAgZm9yKGxldCBjPTA7YzxHUklEX1NJWkU7YysrKXsKICAgICAgY29uc3QgY2VsbCA9IGdhbWUuZ3JpZFtyXVtjXTsKICAgICAgY29uc3QgZGl2ID0gY2VsbHNbcipHUklEX1NJWkUrY107CiAgICAgIGlmKCFjZWxsKSBjb250aW51ZTsKICAgICAgZGl2LmNsYXNzTGlzdC5yZW1vdmUoJ2luLXdvcmQnLCdhY3RpdmUnLCdjb3JyZWN0JywnaGludCcsJ3JldmVhbGVkJyk7CiAgICAgIGlmKGNlbGwucmV2ZWFsZWQpIGRpdi5jbGFzc0xpc3QuYWRkKCdyZXZlYWxlZCcpOwogICAgICBpZihjZWxsLmNvcnJlY3QpIGRpdi5jbGFzc0xpc3QuYWRkKCdjb3JyZWN0Jyk7CiAgICAgIC8vIFVwZGF0ZSBsZXR0ZXIgdGV4dAogICAgICBjb25zdCBsZXR0ZXJFbCA9IGRpdi5xdWVyeVNlbGVjdG9yKCcuY2VsbC1sZXR0ZXInKTsKICAgICAgaWYobGV0dGVyRWwpIGxldHRlckVsLnRleHRDb250ZW50ID0gY2VsbC51c2VyTGV0dGVyIHx8ICcnOwogICAgICAvLyBJbiBhY3RpdmUgd29yZAogICAgICBpZih3KXsKICAgICAgICBjb25zdCBpbldvcmQgPSBpc0NlbGxJbldvcmQocixjLHcpOwogICAgICAgIGlmKGluV29yZCkgZGl2LmNsYXNzTGlzdC5hZGQoJ2luLXdvcmQnKTsKICAgICAgfQogICAgfQogIH0KICBpZih3KXsKICAgIGNvbnN0IFthciwgYWNfXSA9IGdldEFjdGl2ZUNlbGxDb29yZHMoKTsKICAgIGlmKGFyICE9PSBudWxsKXsKICAgICAgY29uc3QgaWR4ID0gYXIqR1JJRF9TSVpFK2FjXzsKICAgICAgY2VsbHNbaWR4XS5jbGFzc0xpc3QuYWRkKCdhY3RpdmUnKTsKICAgIH0KICB9Cn0KCmZ1bmN0aW9uIGlzQ2VsbEluV29yZChyLGMsdyl7CiAgaWYody5kaXIgPT09ICdBQ1JPU1MnKSByZXR1cm4gciA9PT0gdy5yb3cgJiYgYyA+PSB3LmNvbCAmJiBjIDwgdy5jb2wrdy53b3JkLmxlbmd0aDsKICByZXR1cm4gYyA9PT0gdy5jb2wgJiYgciA+PSB3LnJvdyAmJiByIDwgdy5yb3crdy53b3JkLmxlbmd0aDsKfQpmdW5jdGlvbiBnZXRBY3RpdmVDZWxsQ29vcmRzKCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybiBbbnVsbCxudWxsXTsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tnYW1lLmFjdGl2ZVdvcmRJZHhdOwogIGNvbnN0IGkgPSBnYW1lLmFjdGl2ZUNlbGxJZHg7CiAgaWYody5kaXI9PT0nQUNST1NTJykgcmV0dXJuIFt3LnJvdywgdy5jb2wraV07CiAgcmV0dXJuIFt3LnJvdytpLCB3LmNvbF07Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgUkVOREVSIENMVUVTCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApmdW5jdGlvbiByZW5kZXJDbHVlcygpewogIGNvbnN0IGFjcm9zc0xpc3QgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYWNyb3NzTGlzdCcpOwogIGNvbnN0IGRvd25MaXN0ID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2Rvd25MaXN0Jyk7CiAgYWNyb3NzTGlzdC5pbm5lckhUTUwgPSAnJzsgZG93bkxpc3QuaW5uZXJIVE1MID0gJyc7CiAgbGV0IGFjQ291bnQgPSAwLCBkbkNvdW50ID0gMDsKICBnYW1lLndvcmRzLmZvckVhY2goKHcsIGlkeCkgPT4gewogICAgY29uc3QgbGkgPSBkb2N1bWVudC5jcmVhdGVFbGVtZW50KCdsaScpOwogICAgbGkuY2xhc3NOYW1lID0gJ2NsdWUtaXRlbSc7CiAgICBpZihnYW1lLnNvbHZlZFdvcmRzLmhhcyhpZHgpKSBsaS5jbGFzc0xpc3QuYWRkKCdzb2x2ZWQnKTsKICAgIGlmKGlkeCA9PT0gZ2FtZS5hY3RpdmVXb3JkSWR4KSBsaS5jbGFzc0xpc3QuYWRkKCdhY3RpdmUnKTsKICAgIGxpLmRhdGFzZXQuaWR4ID0gaWR4OwogICAgbGkuaW5uZXJIVE1MID0gYDxzcGFuIGNsYXNzPSJjbHVlLW51bSI+JHtnYW1lLndvcmRDbHVlTWFwW2lkeF19Ljwvc3Bhbj48c3Bhbj4ke3cuY2x1ZX08L3NwYW4+YDsKICAgIGxpLmFkZEV2ZW50TGlzdGVuZXIoJ2NsaWNrJywgKCkgPT4gc2VsZWN0V29yZChpZHgpKTsKICAgIGlmKHcuZGlyPT09J0FDUk9TUycpeyBhY3Jvc3NMaXN0LmFwcGVuZENoaWxkKGxpKTsgYWNDb3VudCsrOyB9CiAgICBlbHNlIHsgZG93bkxpc3QuYXBwZW5kQ2hpbGQobGkpOyBkbkNvdW50Kys7IH0KICB9KTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYWNyb3NzQ291bnQnKS50ZXh0Q29udGVudCA9IGFjQ291bnQ7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2Rvd25Db3VudCcpLnRleHRDb250ZW50ID0gZG5Db3VudDsKICB1cGRhdGVQcm9ncmVzcygpOwp9CgpmdW5jdGlvbiByZWZyZXNoQ2x1ZXNTdHlsZXMoKXsKICBkb2N1bWVudC5xdWVyeVNlbGVjdG9yQWxsKCcuY2x1ZS1pdGVtJykuZm9yRWFjaChsaSA9PiB7CiAgICBjb25zdCBpZHggPSBwYXJzZUludChsaS5kYXRhc2V0LmlkeCk7CiAgICBsaS5jbGFzc0xpc3QudG9nZ2xlKCdhY3RpdmUnLCBpZHggPT09IGdhbWUuYWN0aXZlV29yZElkeCk7CiAgICBsaS5jbGFzc0xpc3QudG9nZ2xlKCdzb2x2ZWQnLCBnYW1lLnNvbHZlZFdvcmRzLmhhcyhpZHgpKTsKICB9KTsKfQoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBTRUxFQ1RJT04gLyBJTlBVVAovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKZnVuY3Rpb24gc2VsZWN0V29yZChpZHgsIHBvc2l0aW9uPTApewogIGdhbWUuYWN0aXZlV29yZElkeCA9IGlkeDsKICBnYW1lLmFjdGl2ZUNlbGxJZHggPSBwb3NpdGlvbjsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tpZHhdOwogIGNvbnN0IG51bSA9IGdhbWUud29yZENsdWVNYXBbaWR4XTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYWNMYWJlbCcpLnRleHRDb250ZW50ID0gYENMVUUgIyR7bnVtfSDCtyAke3cuZGlyfSDCtyAke3cud29yZC5sZW5ndGh9IExFVFRFUlNgOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdhY1RleHQnKS50ZXh0Q29udGVudCA9IHcuY2x1ZTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYWNNZXRhJykuaW5uZXJIVE1MID0gYDxzcGFuPvCfk5ogJHt3LnRvcGljfTwvc3Bhbj48c3Bhbj5BdHRlbXB0czogJHtnYW1lLmF0dGVtcHRzW2lkeF19PC9zcGFuPmA7CiAgLy8gU2hvdyBoaW50IGlmIDIrIGF0dGVtcHRzIGFuZCBub3QgeWV0IHNvbHZlZAogIGNvbnN0IGhpbnREaXYgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnaGludFNob3duJyk7CiAgaWYoZ2FtZS5hdHRlbXB0c1tpZHhdID49IDIgJiYgIWdhbWUuc29sdmVkV29yZHMuaGFzKGlkeCkpewogICAgaGludERpdi50ZXh0Q29udGVudCA9IHcuaGludDsKICAgIGhpbnREaXYuY2xhc3NMaXN0LmFkZCgnc2hvdycpOwogIH0gZWxzZSB7CiAgICBoaW50RGl2LmNsYXNzTGlzdC5yZW1vdmUoJ3Nob3cnKTsKICAgIGhpbnREaXYudGV4dENvbnRlbnQgPSAnJzsKICB9CiAgLy8gRGlzYWJsZSBidXR0b25zIGlmIHNvbHZlZAogIGNvbnN0IHNvbHZlZCA9IGdhbWUuc29sdmVkV29yZHMuaGFzKGlkeCk7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2J0bkNoZWNrJykuZGlzYWJsZWQgPSBzb2x2ZWQ7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2J0bkNsZWFyJykuZGlzYWJsZWQgPSBzb2x2ZWQ7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2J0blJldmVhbEwnKS5kaXNhYmxlZCA9IHNvbHZlZDsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnYnRuUmV2ZWFsVycpLmRpc2FibGVkID0gc29sdmVkOwogIHJlZnJlc2hHcmlkU3R5bGVzKCk7CiAgcmVmcmVzaENsdWVzU3R5bGVzKCk7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2hpZGRlbklucHV0JykuZm9jdXMoe3ByZXZlbnRTY3JvbGw6dHJ1ZX0pOwp9CgpmdW5jdGlvbiBvbkNlbGxDbGljayhyLGMpewogIGNvbnN0IGNlbGwgPSBnYW1lLmdyaWRbcl1bY107CiAgaWYoIWNlbGwpIHJldHVybjsKICAvLyBJZiBjZWxsIGhhcyBtdWx0aXBsZSB3b3JkcywgcHJlZmVyIG9uZSBkaWZmZXJlbnQgZnJvbSBjdXJyZW50IGFjdGl2ZQogIGxldCBjaG9zZW4gPSBudWxsOwogIGNvbnN0IGluV29yZHMgPSBjZWxsLndvcmRzOwogIGlmKGdhbWUuYWN0aXZlV29yZElkeCAhPSBudWxsKXsKICAgIGNvbnN0IGN1cnJlbnQgPSBnYW1lLndvcmRzW2dhbWUuYWN0aXZlV29yZElkeF07CiAgICAvLyBJZiBjbGlja2luZyBhIGNlbGwgaW4gY3VycmVudCB3b3JkLCBqdXN0IG1vdmUgY3Vyc29yCiAgICBjb25zdCBpbkN1cnJlbnQgPSBpc0NlbGxJbldvcmQocixjLGN1cnJlbnQpOwogICAgaWYoaW5DdXJyZW50KXsKICAgICAgaWYoY3VycmVudC5kaXI9PT0nQUNST1NTJykgZ2FtZS5hY3RpdmVDZWxsSWR4ID0gYyAtIGN1cnJlbnQuY29sOwogICAgICBlbHNlIGdhbWUuYWN0aXZlQ2VsbElkeCA9IHIgLSBjdXJyZW50LnJvdzsKICAgICAgcmVmcmVzaEdyaWRTdHlsZXMoKTsKICAgICAgcmV0dXJuOwogICAgfQogICAgLy8gT3RoZXJ3aXNlIHBpY2sgYSBkaWZmZXJlbnQgd29yZCDigJQgcHJlZmVyIG9uZSB0aGF0J3Mgbm90IHNvbHZlZAogICAgY2hvc2VuID0gaW5Xb3Jkcy5maW5kKHdmID0+IHdmLndvcmRJZHggIT09IGdhbWUuYWN0aXZlV29yZElkeCAmJiAhZ2FtZS5zb2x2ZWRXb3Jkcy5oYXMod2Yud29yZElkeCkpOwogICAgaWYoIWNob3NlbikgY2hvc2VuID0gaW5Xb3Jkc1swXTsKICB9IGVsc2UgewogICAgY2hvc2VuID0gaW5Xb3Jkcy5maW5kKHdmID0+ICFnYW1lLnNvbHZlZFdvcmRzLmhhcyh3Zi53b3JkSWR4KSkgfHwgaW5Xb3Jkc1swXTsKICB9CiAgc2VsZWN0V29yZChjaG9zZW4ud29yZElkeCwgY2hvc2VuLnBvcyk7Cn0KCmZ1bmN0aW9uIG1vdmVDdXJzb3IoZGVsdGEpewogIGlmKGdhbWUuYWN0aXZlV29yZElkeCA9PSBudWxsKSByZXR1cm47CiAgY29uc3QgdyA9IGdhbWUud29yZHNbZ2FtZS5hY3RpdmVXb3JkSWR4XTsKICBsZXQgbmV4dCA9IGdhbWUuYWN0aXZlQ2VsbElkeCArIGRlbHRhOwogIGlmKG5leHQgPCAwKSBuZXh0ID0gMDsKICBpZihuZXh0ID49IHcud29yZC5sZW5ndGgpIG5leHQgPSB3LndvcmQubGVuZ3RoLTE7CiAgZ2FtZS5hY3RpdmVDZWxsSWR4ID0gbmV4dDsKICByZWZyZXNoR3JpZFN0eWxlcygpOwp9CgpmdW5jdGlvbiBpbnB1dExldHRlcihjaCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybjsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tnYW1lLmFjdGl2ZVdvcmRJZHhdOwogIGlmKGdhbWUuc29sdmVkV29yZHMuaGFzKGdhbWUuYWN0aXZlV29yZElkeCkpIHJldHVybjsKICBjb25zdCBbcixjXSA9IGdldEFjdGl2ZUNlbGxDb29yZHMoKTsKICBpZihyID09IG51bGwpIHJldHVybjsKICBjb25zdCBjZWxsID0gZ2FtZS5ncmlkW3JdW2NdOwogIGlmKGNlbGwuY29ycmVjdCkgewogICAgLy8gQWxyZWFkeSBjb3JyZWN0IHZpYSBpbnRlcnNlY3Rpb24g4oCUIHNraXAgcGFzdCBpdAogICAgaWYoZ2FtZS5hY3RpdmVDZWxsSWR4IDwgdy53b3JkLmxlbmd0aC0xKXsKICAgICAgZ2FtZS5hY3RpdmVDZWxsSWR4Kys7CiAgICAgIGlucHV0TGV0dGVyKGNoKTsKICAgICAgcmV0dXJuOwogICAgfQogICAgcmV0dXJuOwogIH0KICBjZWxsLnVzZXJMZXR0ZXIgPSBjaC50b1VwcGVyQ2FzZSgpOwogIHNuZFR5cGUoKTsKICAvLyBhZHZhbmNlCiAgaWYoZ2FtZS5hY3RpdmVDZWxsSWR4IDwgdy53b3JkLmxlbmd0aC0xKXsKICAgIGdhbWUuYWN0aXZlQ2VsbElkeCsrOwogICAgLy8gU2tpcCBhbHJlYWR5LWNvcnJlY3QgY2VsbHMKICAgIGxldCBbbnIsbmNdID0gZ2V0QWN0aXZlQ2VsbENvb3JkcygpOwogICAgd2hpbGUobnIgIT0gbnVsbCAmJiBnYW1lLmdyaWRbbnJdW25jXS5jb3JyZWN0ICYmIGdhbWUuYWN0aXZlQ2VsbElkeCA8IHcud29yZC5sZW5ndGgtMSl7CiAgICAgIGdhbWUuYWN0aXZlQ2VsbElkeCsrOwogICAgICBbbnIsbmNdID0gZ2V0QWN0aXZlQ2VsbENvb3JkcygpOwogICAgfQogIH0KICByZWZyZXNoR3JpZFN0eWxlcygpOwogIC8vIEF1dG8tY2hlY2sgd2hlbiBmdWxsCiAgaWYoaXNXb3JkRmlsbGVkKGdhbWUuYWN0aXZlV29yZElkeCkpewogICAgLy8gc21hbGwgZGVsYXkgZm9yIFVYCiAgICBzZXRUaW1lb3V0KCgpPT5jaGVja0Fuc3dlcigpLCAxODApOwogIH0KfQoKZnVuY3Rpb24gZGVsZXRlTGV0dGVyKCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybjsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tnYW1lLmFjdGl2ZVdvcmRJZHhdOwogIGlmKGdhbWUuc29sdmVkV29yZHMuaGFzKGdhbWUuYWN0aXZlV29yZElkeCkpIHJldHVybjsKICBsZXQgW3IsY10gPSBnZXRBY3RpdmVDZWxsQ29vcmRzKCk7CiAgaWYociA9PSBudWxsKSByZXR1cm47CiAgbGV0IGNlbGwgPSBnYW1lLmdyaWRbcl1bY107CiAgaWYoY2VsbC51c2VyTGV0dGVyICYmICFjZWxsLmNvcnJlY3QpewogICAgY2VsbC51c2VyTGV0dGVyID0gJyc7CiAgfSBlbHNlIGlmKGdhbWUuYWN0aXZlQ2VsbElkeCA+IDApewogICAgZ2FtZS5hY3RpdmVDZWxsSWR4LS07CiAgICBbcixjXSA9IGdldEFjdGl2ZUNlbGxDb29yZHMoKTsKICAgIGNlbGwgPSBnYW1lLmdyaWRbcl1bY107CiAgICBpZighY2VsbC5jb3JyZWN0KSBjZWxsLnVzZXJMZXR0ZXIgPSAnJzsKICB9CiAgcmVmcmVzaEdyaWRTdHlsZXMoKTsKfQoKZnVuY3Rpb24gaXNXb3JkRmlsbGVkKGlkeCl7CiAgY29uc3QgdyA9IGdhbWUud29yZHNbaWR4XTsKICBmb3IobGV0IGk9MDtpPHcud29yZC5sZW5ndGg7aSsrKXsKICAgIGNvbnN0IHIgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5yb3cgOiB3LnJvdytpOwogICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICBpZighZ2FtZS5ncmlkW3JdW2NdLnVzZXJMZXR0ZXIpIHJldHVybiBmYWxzZTsKICB9CiAgcmV0dXJuIHRydWU7Cn0KCmZ1bmN0aW9uIGdldFVzZXJXb3JkKGlkeCl7CiAgY29uc3QgdyA9IGdhbWUud29yZHNbaWR4XTsKICBsZXQgcyA9ICcnOwogIGZvcihsZXQgaT0wO2k8dy53b3JkLmxlbmd0aDtpKyspewogICAgY29uc3QgciA9IHcuZGlyPT09J0FDUk9TUycgPyB3LnJvdyA6IHcucm93K2k7CiAgICBjb25zdCBjID0gdy5kaXI9PT0nQUNST1NTJyA/IHcuY29sK2kgOiB3LmNvbDsKICAgIHMgKz0gZ2FtZS5ncmlkW3JdW2NdLnVzZXJMZXR0ZXIgfHwgJ18nOwogIH0KICByZXR1cm4gczsKfQoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBDSEVDSyAvIEhJTlQgLyBSRVZFQUwKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIGNoZWNrQW5zd2VyKCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybjsKICBjb25zdCBpZHggPSBnYW1lLmFjdGl2ZVdvcmRJZHg7CiAgaWYoZ2FtZS5zb2x2ZWRXb3Jkcy5oYXMoaWR4KSkgcmV0dXJuOwogIGNvbnN0IHcgPSBnYW1lLndvcmRzW2lkeF07CiAgY29uc3QgdXNlciA9IGdldFVzZXJXb3JkKGlkeCk7CiAgaWYodXNlci5pbmNsdWRlcygnXycpKXsKICAgIHNob3dUb2FzdCgn8J+TnSBGaWxsIGFsbCBsZXR0ZXJzIGJlZm9yZSBjaGVja2luZycsICdpbmZvJyk7CiAgICByZXR1cm47CiAgfQogIGlmKHVzZXIgPT09IHcud29yZCl7CiAgICAvLyBDb3JyZWN0CiAgICBvbldvcmRTb2x2ZWQoaWR4KTsKICB9IGVsc2UgewogICAgLy8gV3JvbmcKICAgIGdhbWUuYXR0ZW1wdHNbaWR4XSsrOwogICAgcGxheWVyU3RhdGUudG90YWxBdHRlbXB0cysrOwogICAgc2F2ZVBsYXllcigpOwogICAgc25kV3JvbmcoKTsKICAgIGZsYXNoV29yZFJlZChpZHgpOwogICAgc2hvd1RvYXN0KCfinYwgTm90IHF1aXRlIOKAlCB0cnkgYWdhaW4hJywgJ2Vycm9yJyk7CiAgICAvLyBBZnRlciAyIGF0dGVtcHRzLCBzaG93IGhpbnQKICAgIGlmKGdhbWUuYXR0ZW1wdHNbaWR4XSA+PSAyICYmICFnYW1lLmhpbnRzVXNlZEZvci5oYXMoaWR4KSl7CiAgICAgIGdhbWUuaGludHNVc2VkRm9yLmFkZChpZHgpOwogICAgICBzZXRUaW1lb3V0KCgpPT57CiAgICAgICAgY29uc3QgaGludERpdiA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdoaW50U2hvd24nKTsKICAgICAgICBoaW50RGl2LnRleHRDb250ZW50ID0gdy5oaW50OwogICAgICAgIGhpbnREaXYuY2xhc3NMaXN0LmFkZCgnc2hvdycpOwogICAgICAgIHNuZEhpbnQoKTsKICAgICAgICBzaG93VG9hc3QoJ/CfkqEgSGludCByZXZlYWxlZCEnLCAnaW5mbycpOwogICAgICB9LCA1MDApOwogICAgfQogICAgLy8gQ2xlYXIgd3JvbmcgbGV0dGVycyBidXQga2VlcCBpbnRlcnNlY3RlZCBjb3JyZWN0IG9uZXMKICAgIHNldFRpbWVvdXQoKCk9PnsKICAgICAgZm9yKGxldCBpPTA7aTx3LndvcmQubGVuZ3RoO2krKyl7CiAgICAgICAgY29uc3QgciA9IHcuZGlyPT09J0FDUk9TUycgPyB3LnJvdyA6IHcucm93K2k7CiAgICAgICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICAgICAgY29uc3QgY2VsbCA9IGdhbWUuZ3JpZFtyXVtjXTsKICAgICAgICBpZighY2VsbC5jb3JyZWN0ICYmICFjZWxsLnJldmVhbGVkKSBjZWxsLnVzZXJMZXR0ZXIgPSAnJzsKICAgICAgfQogICAgICAvLyBSZXNldCBjdXJzb3IgdG8gZmlyc3Qgbm9uLWZpbGxlZCBwb3NpdGlvbgogICAgICBmb3IobGV0IGk9MDtpPHcud29yZC5sZW5ndGg7aSsrKXsKICAgICAgICBjb25zdCByID0gdy5kaXI9PT0nQUNST1NTJyA/IHcucm93IDogdy5yb3craTsKICAgICAgICBjb25zdCBjID0gdy5kaXI9PT0nQUNST1NTJyA/IHcuY29sK2kgOiB3LmNvbDsKICAgICAgICBpZighZ2FtZS5ncmlkW3JdW2NdLnVzZXJMZXR0ZXIpewogICAgICAgICAgZ2FtZS5hY3RpdmVDZWxsSWR4ID0gaTsKICAgICAgICAgIGJyZWFrOwogICAgICAgIH0KICAgICAgfQogICAgICByZWZyZXNoR3JpZFN0eWxlcygpOwogICAgICBzZWxlY3RXb3JkKGlkeCwgZ2FtZS5hY3RpdmVDZWxsSWR4KTsgLy8gcmVmcmVzaCBhY3RpdmUgcGFuZWwKICAgIH0sIDYwMCk7CiAgfQp9CgpmdW5jdGlvbiBmbGFzaFdvcmRSZWQoaWR4KXsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tpZHhdOwogIGNvbnN0IGNlbGxzID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2dyaWRXcmFwJykuY2hpbGRyZW47CiAgZm9yKGxldCBpPTA7aTx3LndvcmQubGVuZ3RoO2krKyl7CiAgICBjb25zdCByID0gdy5kaXI9PT0nQUNST1NTJyA/IHcucm93IDogdy5yb3craTsKICAgIGNvbnN0IGMgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5jb2wraSA6IHcuY29sOwogICAgY29uc3QgY2VsbCA9IGdhbWUuZ3JpZFtyXVtjXTsKICAgIGlmKGNlbGwuY29ycmVjdCkgY29udGludWU7CiAgICBjb25zdCBkaXYgPSBjZWxsc1tyKkdSSURfU0laRStjXTsKICAgIGRpdi5jbGFzc0xpc3QuYWRkKCd3cm9uZycpOwogICAgc2V0VGltZW91dCgoKT0+ZGl2LmNsYXNzTGlzdC5yZW1vdmUoJ3dyb25nJyksIDUwMCk7CiAgfQp9CgpmdW5jdGlvbiBvbldvcmRTb2x2ZWQoaWR4KXsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tpZHhdOwogIGdhbWUuc29sdmVkV29yZHMuYWRkKGlkeCk7CiAgLy8gQ29tcHV0ZSBYUAogIGxldCB4cEdhaW4gPSAwOwogIGxldCBpc0ZpcnN0VHJ5ID0gZmFsc2U7CiAgaWYoZ2FtZS5yZXZlYWxzVXNlZEZvci5oYXMoaWR4KSl7CiAgICAvLyBSZXZlYWxzIGFscmVhZHkgZGVkdWN0ZWQgWFAg4oCUIG5vIGZ1cnRoZXIgZ2FpbgogICAgeHBHYWluID0gMDsKICB9IGVsc2UgaWYoZ2FtZS5oaW50c1VzZWRGb3IuaGFzKGlkeCkpewogICAgeHBHYWluID0gNTsKICB9IGVsc2UgewogICAgeHBHYWluID0gMTA7CiAgICBpc0ZpcnN0VHJ5ID0gdHJ1ZTsKICAgIGdhbWUuY29ycmVjdEZpcnN0VHJ5Kys7CiAgICBwbGF5ZXJTdGF0ZS50b3RhbENvcnJlY3RGaXJzdFRyeSsrOwogIH0KICBwbGF5ZXJTdGF0ZS50b3RhbEF0dGVtcHRzKys7CiAgcGxheWVyU3RhdGUudG90YWxTb2x2ZWQrKzsKICBnYW1lLmxldmVsWHAgKz0geHBHYWluOwogIHBsYXllclN0YXRlLnRvdGFsWHAgKz0geHBHYWluOwoKICAvLyBNYXJrIGFsbCBsZXR0ZXJzIGFzIGNvcnJlY3QKICBmb3IobGV0IGk9MDtpPHcud29yZC5sZW5ndGg7aSsrKXsKICAgIGNvbnN0IHIgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5yb3cgOiB3LnJvdytpOwogICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICBjb25zdCBjZWxsID0gZ2FtZS5ncmlkW3JdW2NdOwogICAgY2VsbC51c2VyTGV0dGVyID0gdy53b3JkW2ldOwogICAgY2VsbC5jb3JyZWN0ID0gdHJ1ZTsKICB9CiAgc25kQ29ycmVjdCgpOwogIHNhdmVQbGF5ZXIoKTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnaGRyWHAnKS50ZXh0Q29udGVudCA9IHBsYXllclN0YXRlLnRvdGFsWHA7CiAgaWYoeHBHYWluID4gMCkgc2hvd1RvYXN0KGDinJMgQ29ycmVjdCEgKyR7eHBHYWlufSBYUGAsICdzdWNjZXNzJyk7CiAgZWxzZSBzaG93VG9hc3QoYOKckyBDb3JyZWN0IWAsICdzdWNjZXNzJyk7CiAgcmVmcmVzaEdyaWRTdHlsZXMoKTsKICByZWZyZXNoQ2x1ZXNTdHlsZXMoKTsKICB1cGRhdGVQcm9ncmVzcygpOwoKICAvLyBBdXRvLWFkdmFuY2UgdG8gbmV4dCB1bnNvbHZlZCBjbHVlCiAgaWYoZ2FtZS5zb2x2ZWRXb3Jkcy5zaXplID09PSBnYW1lLndvcmRzLmxlbmd0aCl7CiAgICBzZXRUaW1lb3V0KCgpPT5maW5pc2hMZXZlbCgpLCA4MDApOwogIH0gZWxzZSB7CiAgICBjb25zdCBuZXh0SWR4ID0gZmluZE5leHRVbnNvbHZlZChpZHgpOwogICAgaWYobmV4dElkeCAhPSBudWxsKSBzZXRUaW1lb3V0KCgpPT5zZWxlY3RXb3JkKG5leHRJZHgpLCA3MDApOwogIH0KfQoKZnVuY3Rpb24gZmluZE5leHRVbnNvbHZlZChjdXJyZW50SWR4KXsKICBmb3IobGV0IG9mZj0xOyBvZmY8PWdhbWUud29yZHMubGVuZ3RoOyBvZmYrKyl7CiAgICBjb25zdCBpID0gKGN1cnJlbnRJZHggKyBvZmYpICUgZ2FtZS53b3Jkcy5sZW5ndGg7CiAgICBpZighZ2FtZS5zb2x2ZWRXb3Jkcy5oYXMoaSkpIHJldHVybiBpOwogIH0KICByZXR1cm4gbnVsbDsKfQoKZnVuY3Rpb24gY2xlYXJXb3JkKCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybjsKICBjb25zdCBpZHggPSBnYW1lLmFjdGl2ZVdvcmRJZHg7CiAgaWYoZ2FtZS5zb2x2ZWRXb3Jkcy5oYXMoaWR4KSkgcmV0dXJuOwogIGNvbnN0IHcgPSBnYW1lLndvcmRzW2lkeF07CiAgZm9yKGxldCBpPTA7aTx3LndvcmQubGVuZ3RoO2krKyl7CiAgICBjb25zdCByID0gdy5kaXI9PT0nQUNST1NTJyA/IHcucm93IDogdy5yb3craTsKICAgIGNvbnN0IGMgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5jb2wraSA6IHcuY29sOwogICAgY29uc3QgY2VsbCA9IGdhbWUuZ3JpZFtyXVtjXTsKICAgIGlmKCFjZWxsLmNvcnJlY3QgJiYgIWNlbGwucmV2ZWFsZWQpIGNlbGwudXNlckxldHRlciA9ICcnOwogIH0KICBnYW1lLmFjdGl2ZUNlbGxJZHggPSAwOwogIHJlZnJlc2hHcmlkU3R5bGVzKCk7Cn0KCmZ1bmN0aW9uIHJldmVhbE9uZUxldHRlcigpewogIGlmKGdhbWUuYWN0aXZlV29yZElkeCA9PSBudWxsKSByZXR1cm47CiAgY29uc3QgaWR4ID0gZ2FtZS5hY3RpdmVXb3JkSWR4OwogIGlmKGdhbWUuc29sdmVkV29yZHMuaGFzKGlkeCkpIHJldHVybjsKICBjb25zdCB3ID0gZ2FtZS53b3Jkc1tpZHhdOwogIGlmKHBsYXllclN0YXRlLnRvdGFsWHAgPCA1KXsgc2hvd1RvYXN0KCdOb3QgZW5vdWdoIFhQIChuZWVkIDUpJywgJ2Vycm9yJyk7IHJldHVybjsgfQogIC8vIEZpbmQgYW4gdW5maWxsZWQgb3Igd3JvbmcgY2VsbAogIGNvbnN0IGNhbmRpZGF0ZXMgPSBbXTsKICBmb3IobGV0IGk9MDtpPHcud29yZC5sZW5ndGg7aSsrKXsKICAgIGNvbnN0IHIgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5yb3cgOiB3LnJvdytpOwogICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICBjb25zdCBjZWxsID0gZ2FtZS5ncmlkW3JdW2NdOwogICAgaWYoIWNlbGwuY29ycmVjdCAmJiBjZWxsLnVzZXJMZXR0ZXIgIT09IHcud29yZFtpXSkgY2FuZGlkYXRlcy5wdXNoKHtyLGMsaX0pOwogIH0KICBpZihjYW5kaWRhdGVzLmxlbmd0aCA9PT0gMCl7IHNob3dUb2FzdCgnTm90aGluZyB0byByZXZlYWwgaGVyZScsICdpbmZvJyk7IHJldHVybjsgfQogIGNvbnN0IHBpY2sgPSBjYW5kaWRhdGVzW01hdGguZmxvb3IoTWF0aC5yYW5kb20oKSpjYW5kaWRhdGVzLmxlbmd0aCldOwogIGdhbWUuZ3JpZFtwaWNrLnJdW3BpY2suY10udXNlckxldHRlciA9IHcud29yZFtwaWNrLmldOwogIGdhbWUuZ3JpZFtwaWNrLnJdW3BpY2suY10ucmV2ZWFsZWQgPSB0cnVlOwogIHBsYXllclN0YXRlLnRvdGFsWHAgLT0gNTsKICBnYW1lLmxldmVsWHAgPSBNYXRoLm1heCgwLCBnYW1lLmxldmVsWHAgLSA1KTsKICBnYW1lLnJldmVhbExldHRlcnNVc2VkKys7CiAgZ2FtZS5oaW50c1VzZWRGb3IuYWRkKGlkeCk7IC8vIGNvdW50cyBhcyBoaW50LWVxdWl2YWxlbnQgKG5vIGZpcnN0LXRyeSBib251cykKICBnYW1lLnJldmVhbHNVc2VkRm9yLmFkZChpZHgpOwogIHNhdmVQbGF5ZXIoKTsKICBzbmRIaW50KCk7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ2hkclhwJykudGV4dENvbnRlbnQgPSBwbGF5ZXJTdGF0ZS50b3RhbFhwOwogIHNob3dUb2FzdChg8J+UjSBMZXR0ZXIgcmV2ZWFsZWQgKC01IFhQKWAsICdpbmZvJyk7CiAgcmVmcmVzaEdyaWRTdHlsZXMoKTsKfQoKZnVuY3Rpb24gcmV2ZWFsV2hvbGVXb3JkKCl7CiAgaWYoZ2FtZS5hY3RpdmVXb3JkSWR4ID09IG51bGwpIHJldHVybjsKICBjb25zdCBpZHggPSBnYW1lLmFjdGl2ZVdvcmRJZHg7CiAgaWYoZ2FtZS5zb2x2ZWRXb3Jkcy5oYXMoaWR4KSkgcmV0dXJuOwogIGlmKHBsYXllclN0YXRlLnRvdGFsWHAgPCAyMCl7IHNob3dUb2FzdCgnTm90IGVub3VnaCBYUCAobmVlZCAyMCknLCAnZXJyb3InKTsgcmV0dXJuOyB9CiAgaWYoIWNvbmZpcm0oJ1JldmVhbCB0aGUgd2hvbGUgd29yZCBmb3IgLTIwIFhQPycpKSByZXR1cm47CiAgY29uc3QgdyA9IGdhbWUud29yZHNbaWR4XTsKICBmb3IobGV0IGk9MDtpPHcud29yZC5sZW5ndGg7aSsrKXsKICAgIGNvbnN0IHIgPSB3LmRpcj09PSdBQ1JPU1MnID8gdy5yb3cgOiB3LnJvdytpOwogICAgY29uc3QgYyA9IHcuZGlyPT09J0FDUk9TUycgPyB3LmNvbCtpIDogdy5jb2w7CiAgICBnYW1lLmdyaWRbcl1bY10udXNlckxldHRlciA9IHcud29yZFtpXTsKICAgIGdhbWUuZ3JpZFtyXVtjXS5yZXZlYWxlZCA9IHRydWU7CiAgfQogIHBsYXllclN0YXRlLnRvdGFsWHAgLT0gMjA7CiAgZ2FtZS5sZXZlbFhwID0gTWF0aC5tYXgoMCwgZ2FtZS5sZXZlbFhwIC0gMjApOwogIGdhbWUucmV2ZWFsV29yZHNVc2VkKys7CiAgZ2FtZS5yZXZlYWxzVXNlZEZvci5hZGQoaWR4KTsKICBnYW1lLmhpbnRzVXNlZEZvci5hZGQoaWR4KTsKICBzYXZlUGxheWVyKCk7CiAgc25kSGludCgpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdoZHJYcCcpLnRleHRDb250ZW50ID0gcGxheWVyU3RhdGUudG90YWxYcDsKICBzaG93VG9hc3QoYPCfkqEgV29yZCByZXZlYWxlZCAoLTIwIFhQKWAsICdpbmZvJyk7CiAgc2V0VGltZW91dCgoKT0+b25Xb3JkU29sdmVkKGlkeCksIDI1MCk7Cn0KCmZ1bmN0aW9uIHVwZGF0ZVByb2dyZXNzKCl7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3RiU29sdmVkJykudGV4dENvbnRlbnQgPSBnYW1lLnNvbHZlZFdvcmRzLnNpemU7Cn0KCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgTEVWRUwgQ09NUExFVEUKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCmZ1bmN0aW9uIGZpbmlzaExldmVsKCl7CiAgZ2FtZS5sZXZlbENvbXBsZXRlID0gdHJ1ZTsKICBzbmRDb21wbGV0ZSgpOwogIGNvbnN0IGVsYXBzZWRTZWMgPSBNYXRoLmZsb29yKChEYXRlLm5vdygpIC0gZ2FtZS5zdGFydFRpbWUpIC8gMTAwMCk7CiAgY29uc3QgbWluID0gTWF0aC5mbG9vcihlbGFwc2VkU2VjIC8gNjApLCBzZWMgPSBlbGFwc2VkU2VjICUgNjA7CiAgY29uc3QgdGltZVN0ciA9IGAke21pbn06JHtTdHJpbmcoc2VjKS5wYWRTdGFydCgyLCcwJyl9YDsKCiAgLy8gQm9udXNlcwogIGxldCBib251c2VzID0gW107CiAgbGV0IGJvbnVzWHAgPSAwOwogIGlmKGdhbWUuaGludHNVc2VkRm9yLnNpemUgPT09IDAgJiYgZ2FtZS5yZXZlYWxzVXNlZEZvci5zaXplID09PSAwKXsKICAgIGJvbnVzZXMucHVzaCh7bGFiZWw6J+KcqCBDbGVhbiBTd2VlcCDigJQgbm8gaGludHMgdXNlZCcsIHhwOjIwfSk7CiAgICBib251c1hwICs9IDIwOwogIH0KICBjb25zdCB0aW1lTGltaXQgPSBnYW1lLmxldmVsTnVtID09PSAxID8gMzAwIDogNDgwOyAvLyA1IC8gOCBtaW4KICBpZihlbGFwc2VkU2VjIDwgdGltZUxpbWl0KXsKICAgIGJvbnVzZXMucHVzaCh7bGFiZWw6YOKaoSBTcGVlZCBCb251cyDigJQgdW5kZXIgJHtNYXRoLmZsb29yKHRpbWVMaW1pdC82MCl9IG1pbmAsIHhwOjMwfSk7CiAgICBib251c1hwICs9IDMwOwogIH0KICBnYW1lLmxldmVsWHAgKz0gYm9udXNYcDsKICBwbGF5ZXJTdGF0ZS50b3RhbFhwICs9IGJvbnVzWHA7CiAgc2F2ZVBsYXllcigpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdoZHJYcCcpLnRleHRDb250ZW50ID0gcGxheWVyU3RhdGUudG90YWxYcDsKCiAgLy8gVHJhY2sgYmVzdAogIGNvbnN0IGJlc3RLZXkgPSAnbGV2ZWwnK2dhbWUubGV2ZWxOdW0rJ0Jlc3QnOwogIGlmKCFwbGF5ZXJTdGF0ZVtiZXN0S2V5XSB8fCBnYW1lLmxldmVsWHAgPiBwbGF5ZXJTdGF0ZVtiZXN0S2V5XSkgcGxheWVyU3RhdGVbYmVzdEtleV0gPSBnYW1lLmxldmVsWHA7CiAgaWYoIXBsYXllclN0YXRlLmxldmVsc0NvbXBsZXRlZC5pbmNsdWRlcyhnYW1lLmxldmVsTnVtKSkgcGxheWVyU3RhdGUubGV2ZWxzQ29tcGxldGVkLnB1c2goZ2FtZS5sZXZlbE51bSk7CiAgc2F2ZVBsYXllcigpOwoKICAvLyBNb2RhbAogIGNvbnN0IGFjY3VyYWN5ID0gTWF0aC5yb3VuZCgoZ2FtZS5jb3JyZWN0Rmlyc3RUcnkgLyBnYW1lLndvcmRzLmxlbmd0aCkgKiAxMDApOwogIGNvbnN0IHN0YXJzID0gYWNjdXJhY3kgPj0gOTAgPyAzIDogYWNjdXJhY3kgPj0gNjAgPyAyIDogMTsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbW9kYWxUcm9waHknKS50ZXh0Q29udGVudCA9IHN0YXJzID09PSAzID8gJ/Cfj4YnIDogc3RhcnMgPT09IDIgPyAn8J+liCcgOiAn8J+liSc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsVGl0bGUnKS50ZXh0Q29udGVudCA9CiAgICBzdGFycyA9PT0gMyA/ICdPdXRzdGFuZGluZyEnIDogc3RhcnMgPT09IDIgPyAnR3JlYXQgam9iIScgOiAnV2VsbCBkb25lISc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsU3VidGl0bGUnKS50ZXh0Q29udGVudCA9CiAgICBgTGV2ZWwgJHtnYW1lLmxldmVsTnVtfSBDb21wbGV0ZSFgOwogIGNvbnN0IHN0YXJFbHMgPSBkb2N1bWVudC5xdWVyeVNlbGVjdG9yQWxsKCcjbW9kYWxTdGFycyAuc3RhcicpOwogIHN0YXJFbHMuZm9yRWFjaCgocyxpKT0+ewogICAgcy5jbGFzc0xpc3QucmVtb3ZlKCdhY3RpdmUnKTsKICAgIGlmKGkgPCBzdGFycykgc2V0VGltZW91dCgoKT0+cy5jbGFzc0xpc3QuYWRkKCdhY3RpdmUnKSwgaSoyMDApOwogIH0pOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2RhbFhwJykudGV4dENvbnRlbnQgPSBgKyR7Z2FtZS5sZXZlbFhwfSBYUGA7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsU29sdmVkJykudGV4dENvbnRlbnQgPSBgJHtnYW1lLnNvbHZlZFdvcmRzLnNpemV9LyR7Z2FtZS53b3Jkcy5sZW5ndGh9YDsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbW9kYWxBY2N1cmFjeScpLnRleHRDb250ZW50ID0gYWNjdXJhY3krJyUnOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2RhbEhpbnRzJykudGV4dENvbnRlbnQgPQogICAgZ2FtZS5oaW50c1VzZWRGb3Iuc2l6ZSArIChnYW1lLnJldmVhbExldHRlcnNVc2VkID4gMCA/IGAgKyAke2dhbWUucmV2ZWFsTGV0dGVyc1VzZWR9IHJldmVhbHNgIDogJycpOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2RhbFRpbWUnKS50ZXh0Q29udGVudCA9IHRpbWVTdHI7CiAgY29uc3QgYm9udXNCb3ggPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbW9kYWxCb251c2VzJyk7CiAgYm9udXNCb3guaW5uZXJIVE1MID0gYm9udXNlcy5sZW5ndGgKICAgID8gYm9udXNlcy5tYXAoYiA9PiBgPGRpdiBjbGFzcz0iYm9udXMtcm93Ij7wn46BIDxzcGFuPiR7Yi5sYWJlbH08L3NwYW4+PHN0cm9uZyBzdHlsZT0ibWFyZ2luLWxlZnQ6YXV0bztjb2xvcjp2YXIoLS1wcmltYXJ5LWQpOyI+KyR7Yi54cH0gWFA8L3N0cm9uZz48L2Rpdj5gKS5qb2luKCcnKQogICAgOiAnJzsKICBjb25zdCBhY3Rpb25zID0gZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsQWN0aW9ucycpOwogIGlmKGdhbWUubGV2ZWxOdW0gPT09IDEpewogICAgYWN0aW9ucy5pbm5lckhUTUwgPSBgCiAgICAgIDxidXR0b24gY2xhc3M9Im1vZGFsLWJ0biBzZWNvbmRhcnkiIG9uY2xpY2s9ImNsb3NlTW9kYWxBbmRNZW51KCkiPvCfj6AgTWVudTwvYnV0dG9uPgogICAgICA8YnV0dG9uIGNsYXNzPSJtb2RhbC1idG4gcHJpbWFyeSIgb25jbGljaz0iY2xvc2VNb2RhbEFuZE5leHQoKSI+4pa2IFBsYXkgTGV2ZWwgMjwvYnV0dG9uPmA7CiAgfSBlbHNlIHsKICAgIGFjdGlvbnMuaW5uZXJIVE1MID0gYAogICAgICA8YnV0dG9uIGNsYXNzPSJtb2RhbC1idG4gc2Vjb25kYXJ5IiBvbmNsaWNrPSJjbG9zZU1vZGFsQW5kTWVudSgpIj7wn4+gIE1lbnU8L2J1dHRvbj4KICAgICAgPGJ1dHRvbiBjbGFzcz0ibW9kYWwtYnRuIHByaW1hcnkiIG9uY2xpY2s9ImNsb3NlTW9kYWxBbmRSZXBsYXkoKSI+8J+UgSBSZXBsYXk8L2J1dHRvbj5gOwogIH0KICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbW9kYWwnKS5jbGFzc0xpc3QuYWRkKCdzaG93Jyk7Cn0KCmZ1bmN0aW9uIGNsb3NlTW9kYWxBbmRNZW51KCl7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsJykuY2xhc3NMaXN0LnJlbW92ZSgnc2hvdycpOwogIGdhbWUgPSBudWxsOwogIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2JpbGVLZXlzJykuY2xhc3NMaXN0LnJlbW92ZSgnc2hvdycpOwogIHVwZGF0ZVdlbGNvbWUoKTsKICBzaG93U2NyZWVuKCd3ZWxjb21lU2NyZWVuJyk7Cn0KZnVuY3Rpb24gY2xvc2VNb2RhbEFuZE5leHQoKXsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnbW9kYWwnKS5jbGFzc0xpc3QucmVtb3ZlKCdzaG93Jyk7CiAgc3RhcnRMZXZlbCgyKTsKfQpmdW5jdGlvbiBjbG9zZU1vZGFsQW5kUmVwbGF5KCl7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsJykuY2xhc3NMaXN0LnJlbW92ZSgnc2hvdycpOwogIHN0YXJ0TGV2ZWwoZ2FtZSA/IGdhbWUubGV2ZWxOdW0gOiAxKTsKfQoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBUT0FTVAovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKbGV0IHRvYXN0VGltZXIgPSBudWxsOwpmdW5jdGlvbiBzaG93VG9hc3QodGV4dCwga2luZD0nc3VjY2VzcycpewogIGNvbnN0IHQgPSBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgndG9hc3QnKTsKICBjb25zdCBpY29uID0ge3N1Y2Nlc3M6J+KckycsZXJyb3I6J+KclycsaW5mbzon4oS5J31ba2luZF0gfHwgJ+Kckyc7CiAgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ3RvYXN0SWNvbicpLnRleHRDb250ZW50ID0gaWNvbjsKICBkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgndG9hc3RUZXh0JykudGV4dENvbnRlbnQgPSB0ZXh0OwogIHQuY2xhc3NOYW1lID0gJ3RvYXN0ICcra2luZCsnIHNob3cnOwogIGlmKHRvYXN0VGltZXIpIGNsZWFyVGltZW91dCh0b2FzdFRpbWVyKTsKICB0b2FzdFRpbWVyID0gc2V0VGltZW91dCgoKT0+dC5jbGFzc0xpc3QucmVtb3ZlKCdzaG93JyksIDIyMDApOwp9CgovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKLy8gIEtFWUJPQVJEIEhBTkRMSU5HCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkApkb2N1bWVudC5hZGRFdmVudExpc3RlbmVyKCdrZXlkb3duJywgZSA9PiB7CiAgaWYoIWdhbWUgfHwgZ2FtZS5sZXZlbENvbXBsZXRlKSByZXR1cm47CiAgaWYoZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vZGFsJykuY2xhc3NMaXN0LmNvbnRhaW5zKCdzaG93JykpIHJldHVybjsKICBpZihlLmtleSA9PT0gJ0JhY2tzcGFjZScpeyBlLnByZXZlbnREZWZhdWx0KCk7IGRlbGV0ZUxldHRlcigpOyByZXR1cm47IH0KICBpZihlLmtleSA9PT0gJ0VudGVyJyl7IGUucHJldmVudERlZmF1bHQoKTsgY2hlY2tBbnN3ZXIoKTsgcmV0dXJuOyB9CiAgaWYoZS5rZXkgPT09ICdBcnJvd0xlZnQnIHx8IGUua2V5ID09PSAnQXJyb3dVcCcpeyBlLnByZXZlbnREZWZhdWx0KCk7IG1vdmVDdXJzb3IoLTEpOyByZXR1cm47IH0KICBpZihlLmtleSA9PT0gJ0Fycm93UmlnaHQnIHx8IGUua2V5ID09PSAnQXJyb3dEb3duJyl7IGUucHJldmVudERlZmF1bHQoKTsgbW92ZUN1cnNvcigxKTsgcmV0dXJuOyB9CiAgaWYoZS5rZXkgPT09ICdUYWInKXsKICAgIGUucHJldmVudERlZmF1bHQoKTsKICAgIGNvbnN0IG5leHQgPSBmaW5kTmV4dFVuc29sdmVkKGdhbWUuYWN0aXZlV29yZElkeCk7CiAgICBpZihuZXh0ICE9IG51bGwpIHNlbGVjdFdvcmQobmV4dCk7CiAgICByZXR1cm47CiAgfQogIGlmKC9eW2EtekEtWl0kLy50ZXN0KGUua2V5KSl7IGUucHJldmVudERlZmF1bHQoKTsgaW5wdXRMZXR0ZXIoZS5rZXkpOyB9Cn0pOwovLyBoaWRkZW4gaW5wdXQgYXMgZmFsbGJhY2sgZm9yIG1vYmlsZQpkb2N1bWVudC5nZXRFbGVtZW50QnlJZCgnaGlkZGVuSW5wdXQnKS5hZGRFdmVudExpc3RlbmVyKCdpbnB1dCcsIGUgPT4gewogIGNvbnN0IHYgPSBlLnRhcmdldC52YWx1ZTsKICBpZih2ICYmIC9eW2EtekEtWl0kLy50ZXN0KHYpKSBpbnB1dExldHRlcih2KTsKICBlLnRhcmdldC52YWx1ZSA9ICcnOwp9KTsKCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAovLyAgTU9CSUxFIE9OLVNDUkVFTiBLRVlCT0FSRAovLyDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZDilZAKZnVuY3Rpb24gYnVpbGRNb2JpbGVLZXlzKCl7CiAgY29uc3Qgd3JhcCA9IGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2JpbGVLZXlzJyk7CiAgaWYod3JhcC5jaGlsZHJlbi5sZW5ndGggPiAwKSByZXR1cm47CiAgY29uc3QgbGF5b3V0ID0gWydRJywnVycsJ0UnLCdSJywnVCcsJ1knLCdVJywnSScsJ08nLCdQJywnQScsJ1MnLCdEJywnRicsJ0cnLCdIJywnSicsJ0snLCdMJywnWicsJ1gnLCdDJywnVicsJ0InLCdOJywnTSddOwogIGxheW91dC5mb3JFYWNoKGs9PnsKICAgIGNvbnN0IGIgPSBkb2N1bWVudC5jcmVhdGVFbGVtZW50KCdidXR0b24nKTsKICAgIGIuY2xhc3NOYW1lPSdta2V5JzsgYi50ZXh0Q29udGVudD1rOwogICAgYi5hZGRFdmVudExpc3RlbmVyKCdjbGljaycsIGU9PntlLnByZXZlbnREZWZhdWx0KCk7IGlucHV0TGV0dGVyKGspO30pOwogICAgd3JhcC5hcHBlbmRDaGlsZChiKTsKICB9KTsKICAvLyBCYWNrc3BhY2UgYW5kIGNoZWNrCiAgY29uc3QgYmFjayA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2J1dHRvbicpOwogIGJhY2suY2xhc3NOYW1lPSdta2V5IHdpZGUnOyBiYWNrLnRleHRDb250ZW50PSfijKsnOwogIGJhY2suYWRkRXZlbnRMaXN0ZW5lcignY2xpY2snLCBlPT57ZS5wcmV2ZW50RGVmYXVsdCgpOyBkZWxldGVMZXR0ZXIoKTt9KTsKICB3cmFwLmFwcGVuZENoaWxkKGJhY2spOwogIGNvbnN0IGNoayA9IGRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoJ2J1dHRvbicpOwogIGNoay5jbGFzc05hbWU9J21rZXkgd2lkZSBhY3Rpb24nOyBjaGsudGV4dENvbnRlbnQ9J+KckyBDaGVjayc7CiAgY2hrLmFkZEV2ZW50TGlzdGVuZXIoJ2NsaWNrJywgZT0+e2UucHJldmVudERlZmF1bHQoKTsgY2hlY2tBbnN3ZXIoKTt9KTsKICB3cmFwLmFwcGVuZENoaWxkKGNoayk7Cn0KCndpbmRvdy5hZGRFdmVudExpc3RlbmVyKCdyZXNpemUnLCAoKT0+ewogIGlmKGdhbWUgJiYgd2luZG93LmlubmVyV2lkdGggPCA2MDApIGRvY3VtZW50LmdldEVsZW1lbnRCeUlkKCdtb2JpbGVLZXlzJykuY2xhc3NMaXN0LmFkZCgnc2hvdycpOwogIGVsc2UgZG9jdW1lbnQuZ2V0RWxlbWVudEJ5SWQoJ21vYmlsZUtleXMnKS5jbGFzc0xpc3QucmVtb3ZlKCdzaG93Jyk7Cn0pOwoKLy8g4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQ4pWQCi8vICBJTklUCi8vIOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkOKVkAp1cGRhdGVXZWxjb21lKCk7Cjwvc2NyaXB0PgoKPC9ib2R5Pgo8L2h0bWw+Cg==" 
        style="width:100%;height:780px;border:none;display:block;" 
        title="Nutrition Hygiene Crossword" 
        sandbox="allow-scripts allow-same-origin allow-forms">
      </iframe>
    </div>
  </div>
</div>

<!-- ===================== P6: LEARN & FUN ACTIVITIES ===================== -->
<div id="p6" class="panel">
  <h2 class="panel-title">
    <span class="g-en">🎮 Learn &amp; Fun Activities</span>
    <span class="g-hi">🎮 सीखें और मज़े करें</span>
  </h2>
  <div class="activity-grid" id="activities-grid"></div>
</div>

<!-- ===================== P7: REPORT CARD ===================== -->
<div id="p7" class="panel">
  <h2 class="panel-title">
    <span class="g-en">📊 My Report Card</span>
    <span class="g-hi">📊 मेरा रिपोर्ट कार्ड</span>
  </h2>
  <div class="report-hero">
    <div style="font-size:2.5rem">🧑‍🎓</div>
    <h3 style="font-family:'Baloo 2',sans-serif;font-size:1.3rem;margin:8px 0 4px">
      <span class="g-en">My Learning Report Card</span>
      <span class="g-hi">मेरा अध्ययन रिपोर्ट कार्ड</span>
    </h3>
    <p style="font-size:0.85rem;opacity:0.9">
      <span class="g-en">Adolescence: A Stage of Growth and Change</span>
      <span class="g-hi">किशोरावस्था: विकास और परिवर्तन का एक चरण</span>
    </p>
    <div id="grade-badge" class="grade-badge" style="background:rgba(255,255,255,0.2)">A+</div>
  </div>
  <div class="stats-grid">
    <div class="stat-card"><div class="stat-val" id="stat-total">0</div><div class="stat-label"><span class="g-en">Total Questions</span><span class="g-hi">कुल प्रश्न</span></div></div>
    <div class="stat-card"><div class="stat-val" id="stat-correct" style="color:var(--green)">0</div><div class="stat-label"><span class="g-en">Correct ✅</span><span class="g-hi">सही ✅</span></div></div>
    <div class="stat-card"><div class="stat-val" id="stat-wrong" style="color:#EF4444">0</div><div class="stat-label"><span class="g-en">Wrong ❌</span><span class="g-hi">गलत ❌</span></div></div>
    <div class="stat-card"><div class="stat-val" id="stat-pct" style="color:var(--accent)">0%</div><div class="stat-label"><span class="g-en">Score %</span><span class="g-hi">स्कोर %</span></div></div>
    <div class="stat-card"><div class="stat-val" id="stat-sec" style="color:var(--blue)">0</div><div class="stat-label"><span class="g-en">Sections Visited</span><span class="g-hi">अनुभाग देखे</span></div></div>
    <div class="stat-card"><div class="stat-val" id="stat-act" style="color:var(--pink)">0</div><div class="stat-label"><span class="g-en">Activities Done</span><span class="g-hi">गतिविधियाँ कीं</span></div></div>
  </div>
  <h4 style="font-family:'Baloo 2',sans-serif;margin-bottom:12px">
    <span class="g-en">Topic-wise Performance</span>
    <span class="g-hi">विषयवार प्रदर्शन</span>
  </h4>
  <div id="topic-bars"></div>
  <h4 style="font-family:'Baloo 2',sans-serif;margin:16px 0 8px">
    <span class="g-en">Strong Topics 💪</span>
    <span class="g-hi">मजबूत विषय 💪</span>
  </h4>
  <div class="topic-tags" id="strong-tags"></div>
  <h4 style="font-family:'Baloo 2',sans-serif;margin-bottom:8px">
    <span class="g-en">Needs More Practice 📚</span>
    <span class="g-hi">अधिक अभ्यास चाहिए 📚</span>
  </h4>
  <div class="topic-tags" id="weak-tags"></div>
  <div class="callout" id="teacher-recommendation" style="margin-top:16px">
    <strong>👨‍🏫 <span class="g-en">Teacher says:</span><span class="g-hi">शिक्षक कहते हैं:</span></strong>
    <span class="g-en">Keep exploring and learning! You're doing great!</span>
    <span class="g-hi">खोजते और सीखते रहें! आप बहुत अच्छा कर रहे हैं!</span>
  </div>
  <div style="display:flex;gap:10px;margin-top:16px">
    <button onclick="updateReport()" class="act-btn">
      <span class="g-en">🔄 Refresh</span><span class="g-hi">🔄 ताज़ा करें</span>
    </button>
    <button onclick="resetProgress()" class="act-btn" style="background:linear-gradient(135deg,#EF4444,#F87171)">
      <span class="g-en">🗑️ Reset</span><span class="g-hi">🗑️ रीसेट</span>
    </button>
  </div>
</div>

<!-- ===================== P8: ASK YOUR DOUBT ===================== -->
<div id="p8" class="panel">
  <h2 class="panel-title">
    <span class="g-en">👨‍🏫 Ask Your Doubt</span>
    <span class="g-hi">👨‍🏫 अपना संदेह पूछें</span>
  </h2>
  <div class="chat-box">
    <div class="chat-header">
      <h3 style="font-family:'Baloo 2',sans-serif;font-size:1.05rem">
        <span class="g-en">💬 Biology AI Tutor — Adolescence Specialist</span>
        <span class="g-hi">💬 जीव विज्ञान AI शिक्षक — किशोरावस्था विशेषज्ञ</span>
      </h3>
      <p style="font-size:0.78rem;opacity:0.85">
        <span class="g-en">Ask anything about Adolescence — powered by Claude AI</span>
        <span class="g-hi">किशोरावस्था के बारे में कुछ भी पूछें — Claude AI द्वारा संचालित</span>
      </p>
    </div>
    <div class="chat-msgs" id="ch-msgs">
      <div class="msg bot g-en">👋 Namaste! I'm your Biology AI Tutor. Ask me <strong>anything about Adolescence</strong> — from hormones to menstrual hygiene to healthy habits! I'll explain it clearly. 😊</div>
      <div class="msg bot g-hi">👋 नमस्ते! मैं आपका जीव विज्ञान AI शिक्षक हूँ। मुझसे <strong>किशोरावस्था के बारे में कुछ भी पूछें</strong> — हार्मोन से लेकर मासिक धर्म स्वच्छता और स्वस्थ आदतों तक! मैं स्पष्ट रूप से समझाऊँगा। 😊</div>
    </div>
    <div class="chat-typing" id="ch-typing">
      <span class="g-en">Tutor is thinking...</span>
      <span class="g-hi">शिक्षक सोच रहे हैं...</span>
    </div>
    <div class="chat-suggestions">
      <button class="sug-btn g-en" onclick="sendMsg('What is adolescence and when does it occur?')">What is adolescence?</button>
      <button class="sug-btn g-en" onclick="sendMsg('What are secondary sexual characteristics?')">Secondary sexual characteristics?</button>
      <button class="sug-btn g-en" onclick="sendMsg('Explain the 4 phases of the menstrual cycle')">Menstrual cycle phases</button>
      <button class="sug-btn g-en" onclick="sendMsg('Why do pimples appear during adolescence?')">Why do pimples appear?</button>
      <button class="sug-btn g-en" onclick="sendMsg('What is the difference between menarche and menopause?')">Menarche vs Menopause</button>
      <button class="sug-btn g-hi" onclick="sendMsg('किशोरावस्था क्या है और यह कब होती है?')">किशोरावस्था क्या है?</button>
      <button class="sug-btn g-hi" onclick="sendMsg('द्वितीयक यौन विशेषताएँ क्या होती हैं?')">द्वितीयक यौन विशेषताएँ?</button>
      <button class="sug-btn g-hi" onclick="sendMsg('मासिक धर्म चक्र के 4 चरण समझाएँ')">मासिक धर्म चक्र</button>
      <button class="sug-btn g-hi" onclick="sendMsg('किशोरावस्था में मुहाँसे क्यों होते हैं?')">मुहाँसे क्यों होते हैं?</button>
      <button class="sug-btn g-hi" onclick="sendMsg('हार्मोन क्या होते हैं? टेस्टोस्टेरोन और एस्ट्रोजन में अंतर?')">हार्मोन और उनके कार्य?</button>
    </div>
    <div class="chat-input-row">
      <input class="chat-input" id="ch-input" placeholder="" onkeydown="if(event.key==='Enter')sendMsg()">
      <button class="mic-btn" onclick="startMic('ch-input')" title="Voice input">🎤</button>
      <button class="send-btn" onclick="sendMsg()">➤</button>
    </div>
  </div>
</div>

</div><!-- end panel-container -->

<!-- FAB -->
<button class="fab" onclick="toggleFab()" title="Quick Ask">🤖</button>
<div class="fab-panel" id="fab-panel">
  <div class="chat-header" style="background:linear-gradient(135deg,var(--primary),var(--pink))">
    <h3 style="font-family:'Baloo 2',sans-serif;font-size:0.95rem">🤖 Quick Ask — Biology Tutor</h3>
    <p style="font-size:0.72rem;opacity:0.85">Ask anything from Class 7 Biology</p>
  </div>
  <div class="chat-msgs" id="fab-msgs" style="height:250px">
    <div class="msg bot">Hi! I'm your Biology AI Tutor. Ask me any question! 😊</div>
  </div>
  <div class="chat-typing" id="fab-typing">Thinking...</div>
  <div class="chat-input-row">
    <input class="chat-input" id="fab-input" placeholder="Ask a quick question..." onkeydown="if(event.key==='Enter')sendFabMsg()">
    <button class="mic-btn" onclick="startMic('fab-input')">🎤</button>
    <button class="send-btn" onclick="sendFabMsg()">➤</button>
  </div>
</div>

<!-- KW POPUP -->
<div class="kw-popup" id="kw-popup">
  <div class="kw-title" id="kw-title"></div>
  <div class="kw-def" id="kw-def"></div>
  <div class="kw-ex" id="kw-ex"></div>
</div>

<!-- TTS POPUP -->
<div class="tts-popup" id="tts-popup">
  <span>🔊</span>
  <button class="tts-btn" onclick="speakSelection('en')">🇬🇧 EN</button>
  <button class="tts-btn" onclick="speakSelection('hi')">🇮🇳 HI</button>
  <select class="tts-speed" id="tts-speed">
    <option value="0.75">0.75×</option>
    <option value="1" selected>1×</option>
    <option value="1.25">1.25×</option>
  </select>
  <button class="tts-btn" onclick="document.getElementById('tts-popup').classList.remove('show')">✕</button>
</div>

<div class="toast" id="toast"></div>

<script>
// ======================== PROGRESS ========================
const progress={questions:{total:0,correct:0,byTopic:{}},sectionsVisited:new Set(),activitiesDone:0};
function trackQ(topic,correct){
  progress.questions.total++;
  if(correct)progress.questions.correct++;
  if(!progress.questions.byTopic[topic])progress.questions.byTopic[topic]={total:0,correct:0};
  progress.questions.byTopic[topic].total++;
  if(correct)progress.questions.byTopic[topic].correct++;
}
function trackSection(id){progress.sectionsVisited.add(id)}
function trackActivity(){progress.activitiesDone++}


// ======================== AUDIO / SOUND EFFECTS ========================
const audioCtx=(function(){try{return new(window.AudioContext||window.webkitAudioContext)();}catch(e){return null;}})();

// ===== SOUND EFFECTS =====
function playSoundClick(){
  if(!audioCtx)return;
  try{
    const o=audioCtx.createOscillator();
    const g=audioCtx.createGain();
    o.connect(g);g.connect(audioCtx.destination);
    o.frequency.setValueAtTime(520,audioCtx.currentTime);
    o.frequency.exponentialRampToValueAtTime(680,audioCtx.currentTime+0.08);
    g.gain.setValueAtTime(0.12,audioCtx.currentTime);
    g.gain.exponentialRampToValueAtTime(0.001,audioCtx.currentTime+0.15);
    o.start();o.stop(audioCtx.currentTime+0.15);
  }catch(e){}
}

function playSoundFlip(){
  if(!audioCtx)return;
  try{
    const o=audioCtx.createOscillator();
    const g=audioCtx.createGain();
    o.type='sine';
    o.connect(g);g.connect(audioCtx.destination);
    o.frequency.setValueAtTime(380,audioCtx.currentTime);
    o.frequency.exponentialRampToValueAtTime(520,audioCtx.currentTime+0.12);
    g.gain.setValueAtTime(0.10,audioCtx.currentTime);
    g.gain.exponentialRampToValueAtTime(0.001,audioCtx.currentTime+0.18);
    o.start();o.stop(audioCtx.currentTime+0.18);
  }catch(e){}
}

function playSoundCorrect(){
  if(!audioCtx)return;
  try{
    [0,0.1,0.22].forEach((t,i)=>{
      const o=audioCtx.createOscillator();
      const g=audioCtx.createGain();
      o.connect(g);g.connect(audioCtx.destination);
      o.frequency.value=[440,554,659][i];
      g.gain.setValueAtTime(0.09,audioCtx.currentTime+t);
      g.gain.exponentialRampToValueAtTime(0.001,audioCtx.currentTime+t+0.15);
      o.start(audioCtx.currentTime+t);
      o.stop(audioCtx.currentTime+t+0.15);
    });
  }catch(e){}
}

function playSoundWrong(){
  if(!audioCtx)return;
  try{
    const o=audioCtx.createOscillator();
    const g=audioCtx.createGain();
    o.type='sawtooth';
    o.connect(g);g.connect(audioCtx.destination);
    o.frequency.setValueAtTime(260,audioCtx.currentTime);
    o.frequency.exponentialRampToValueAtTime(180,audioCtx.currentTime+0.2);
    g.gain.setValueAtTime(0.08,audioCtx.currentTime);
    g.gain.exponentialRampToValueAtTime(0.001,audioCtx.currentTime+0.22);
    o.start();o.stop(audioCtx.currentTime+0.22);
  }catch(e){}
}
// ======================== PANELS ========================
let activePanel=null,activeCard=null;
function openPanel(id,card){
  // ripple
  const r=document.createElement('span');r.className='ripple';
  const sz=Math.max(card.offsetWidth,card.offsetHeight);
  r.style.cssText=`width:${sz}px;height:${sz}px;left:${(card.offsetWidth-sz)/2}px;top:${(card.offsetHeight-sz)/2}px;`;
  card.appendChild(r);setTimeout(()=>r.remove(),600);
  playSoundClick();
  if(activePanel){document.getElementById(activePanel).classList.remove('active')}
  if(activeCard){activeCard.classList.remove('active')}
  if(activePanel===id){activePanel=null;activeCard=null;return}
  activePanel=id;activeCard=card;
  document.getElementById(id).classList.add('active');
  card.classList.add('active');
  document.getElementById(id).scrollIntoView({behavior:'smooth',block:'start'});
  if(id==='p2')renderFlashcards();
  if(id==='p3')buildMasterclassQuiz();
  if(id==='p4')buildOlympiadQuiz();
  if(id==='p5')mmSetH(200); // digital mind map is self-initialising
  if(id==='p6')buildActivities();
  if(id==='p7')updateReport();
  ['s1','s2','s3','s4','s5'].forEach(s=>{renderSectionMCQs('mcq-'+s,s)});
}

// ======================== GLOBAL LANGUAGE SWITCH ========================
let currentLang = 'en';

function setGlobalLang(lang) {
  currentLang = lang;
  const isHindi = lang === 'hi';

  // Toggle body class — drives all g-en / g-hi via CSS
  document.body.classList.toggle('lang-hindi', isHindi);

  // Update header badge
  const hBadge = document.getElementById('header-lang-badge');
  if (hBadge) hBadge.textContent = isHindi ? '🇮🇳 HI' : '🇬🇧 EN';

  // Update chat input placeholder
  const chInput = document.getElementById('ch-input');
  if (chInput) chInput.placeholder = isHindi ? 'यहाँ अपना प्रश्न टाइप करें...' : 'Type your question here...';

  // Update mind map root sub-text based on state
  const rootSub = document.getElementById('mm-rootSub');
  if (rootSub && !mmTopicsOpen) rootSub.textContent = isHindi
    ? 'कक्षा 7 · जीव विज्ञान — माइंड मैप खोलने के लिए क्लिक करें ▾'
    : 'CLASS 7 · BIOLOGY — Click to open mind map ▾';

  // Re-apply visible state to P1 lang divs (belt-and-suspenders)
  const enDiv = document.getElementById('chapter-lang-en');
  const hiDiv = document.getElementById('chapter-lang-hi');
  if (enDiv) enDiv.style.display = isHindi ? 'none' : '';
  if (hiDiv) hiDiv.style.display = isHindi ? 'block' : 'none';

  showToast(isHindi ? '🇮🇳 हिन्दी मोड सक्रिय' : '🇬🇧 English mode active');
}

function toggleGlobalLang() {
  setGlobalLang(currentLang === 'en' ? 'hi' : 'en');
}

// Legacy alias (in case called from old code)
function setLang(lang) { setGlobalLang(lang); }

// Hindi section nav
const hiSecColors = ['var(--t1)','var(--t2)','var(--t3)','var(--t4)','var(--t5)'];
function showSecHi(id, btn, idx) {
  document.querySelectorAll('#chapter-lang-hi .section-content-enhanced').forEach(s => s.classList.remove('active'));
  document.querySelectorAll('#ch-sec-nav-hi .sec-btn-enhanced').forEach(b => b.classList.remove('active'));
  const el = document.getElementById(id);
  if(el) el.classList.add('active');
  if(btn) btn.classList.add('active');
  const spot = document.getElementById('sec-spotlight-hi');
  if(spot) spot.style.background = hiSecColors[idx];
  document.querySelectorAll('#ch-progress-dots-hi .ch-dot').forEach((d, i) => {
    d.style.transform = i === idx ? 'scale(1.6)' : 'scale(1)';
  });
  playSoundClick();
}
function showSecHiByIdx(idx) {
  const btn = document.querySelectorAll('#ch-sec-nav-hi .sec-btn-enhanced')[idx];
  if(btn) btn.click();
}
function eqToggleAns(btn){
  const ans=btn.nextElementSibling;
  const isOpen=ans.classList.contains('eq-show');
  if(isOpen){
    ans.classList.remove('eq-show');
    btn.innerHTML='<span class="g-en">💡 Show Model Answer</span><span class="g-hi" style="display:none;">💡 आदर्श उत्तर दिखाएँ</span>';
    if(document.body.classList.contains('lang-hindi')){btn.querySelector('.g-en').style.display='none';btn.querySelector('.g-hi').style.display='inline';}
    btn.classList.remove('eq-revealed');
  }else{
    ans.classList.add('eq-show');
    btn.innerHTML='<span class="g-en">🙈 Hide Model Answer</span><span class="g-hi" style="display:none;">🙈 उत्तर छुपाएँ</span>';
    if(document.body.classList.contains('lang-hindi')){btn.querySelector('.g-en').style.display='none';btn.querySelector('.g-hi').style.display='inline';}
    btn.classList.add('eq-revealed');
  }
}
function eqToggleAll(show){
  const isHindi=document.body.classList.contains('lang-hindi');
  document.querySelectorAll('.eq-show-ans-btn').forEach(btn=>{
    const ans=btn.nextElementSibling;
    if(show){
      ans.classList.add('eq-show');
      btn.innerHTML=isHindi?'🙈 उत्तर छुपाएँ':'🙈 Hide Model Answer';
      btn.classList.add('eq-revealed');
    }else{
      ans.classList.remove('eq-show');
      btn.innerHTML=isHindi?'💡 आदर्श उत्तर दिखाएँ':'💡 Show Model Answer';
      btn.classList.remove('eq-revealed');
    }
  });
}
function showSec(id,btn){
  document.querySelectorAll('.section-content').forEach(s=>s.classList.remove('active'));
  document.querySelectorAll('.sec-btn').forEach(b=>b.classList.remove('active'));
  document.getElementById(id).classList.add('active');
  btn.classList.add('active');
  trackSection(id);
}

// ===== ENHANCED SECTION NAVIGATION (P1) =====
const secColors=['var(--t1)','var(--t2)','var(--t3)','var(--t4)','var(--t5)'];
const secIds=['s1','s2','s3','s4','s5'];
let curSecIdx=0;

function showSecEnhanced(id,btn,idx){
  document.querySelectorAll('.section-content-enhanced').forEach(s=>s.classList.remove('active'));
  document.querySelectorAll('.sec-btn-enhanced').forEach(b=>b.classList.remove('active'));
  document.getElementById(id).classList.add('active');
  btn.classList.add('active');
  // Update spotlight bar
  const spot=document.getElementById('sec-spotlight');
  if(spot)spot.style.background=secColors[idx];
  // Update progress dots
  document.querySelectorAll('.ch-dot').forEach((d,i)=>{
    d.style.transform=i===idx?'scale(1.6)':'scale(1)';
  });
  curSecIdx=idx;
  trackSection(id);
  playSoundClick();
}

function showSecByIdx(idx){
  const btn=document.querySelectorAll('.sec-btn-enhanced')[idx];
  if(btn)btn.click();
}

// Sound integrated - see top of script


// Sound integrated into openPanel directly
// TOAST
function showToast(msg){const t=document.getElementById('toast');t.textContent=msg;t.classList.add('show');setTimeout(()=>t.classList.remove('show'),2500)}

// ======================== KEYWORD POPUP ========================
document.addEventListener('click',function(e){
  const kw=e.target.closest('.kw');
  const popup=document.getElementById('kw-popup');
  if(kw){
    document.getElementById('kw-title').textContent=kw.dataset.word;
    document.getElementById('kw-def').textContent=kw.dataset.def;
    document.getElementById('kw-ex').textContent='Example: '+kw.dataset.ex;
    const rect=kw.getBoundingClientRect();
    let left=rect.left,top=rect.bottom+8;
    if(left+280>window.innerWidth)left=window.innerWidth-290;
    if(top+160>window.innerHeight)top=rect.top-170;
    popup.style.left=left+'px';popup.style.top=top+'px';popup.style.display='block';
  }else{popup.style.display='none'}
});

// ======================== TTS ========================
let selectedText='';
document.addEventListener('mouseup',function(){
  const sel=window.getSelection().toString().trim();
  if(sel.length>5){
    selectedText=sel;
    const range=window.getSelection().getRangeAt(0).getBoundingClientRect();
    const tts=document.getElementById('tts-popup');
    tts.style.left=Math.min(range.left,window.innerWidth-220)+'px';
    tts.style.top=(range.top-50+window.scrollY)+'px';
    tts.classList.add('show');
  }
});
function speakSelection(lang){
  window.speechSynthesis.cancel();
  const speed=parseFloat(document.getElementById('tts-speed').value);
  const chunks=selectedText.match(/[^.!?]+[.!?]*/g)||[selectedText];
  chunks.forEach(chunk=>{const u=new SpeechSynthesisUtterance(chunk);u.lang=lang==='hi'?'hi-IN':'en-IN';u.rate=speed;window.speechSynthesis.speak(u)});
}

// ======================== HERO CANVAS — Bio Glassmorphism Backdrop ========================
(function(){
  const canvas = document.getElementById('heroCanvas');
  if(!canvas) return;
  const ctx = canvas.getContext('2d');

  let W, H, mouseX = -999, mouseY = -999;

  function resize(){
    W = canvas.width  = canvas.offsetWidth  || window.innerWidth;
    H = canvas.height = canvas.offsetHeight || window.innerHeight * 0.96;
  }
  resize();
  window.addEventListener('resize', resize);

  canvas.parentElement.addEventListener('mousemove', e=>{
    const r = canvas.getBoundingClientRect();
    mouseX = e.clientX - r.left;
    mouseY = e.clientY - r.top;
  });
  canvas.parentElement.addEventListener('mouseleave', ()=>{ mouseX=-999; mouseY=-999; });

  // ── Grid config ──────────────────────────────────────────────────────
  const GRID = 52;  // px between lines

  // ── Floating cells ───────────────────────────────────────────────────
  const CELL_COUNT = 13;
  const cells = Array.from({length: CELL_COUNT}, (_, i) => ({
    x:  Math.random() * 1400,
    y:  Math.random() * 900,
    r:  28 + Math.random() * 54,          // radius
    vx: (Math.random() - 0.5) * 0.35,
    vy: (Math.random() - 0.5) * 0.28,
    phase:  Math.random() * Math.PI * 2,
    pulseSpeed: 0.008 + Math.random() * 0.012,
    // Teal ↔ lavender ↔ rose palette
    hue:  [172, 185, 195, 210, 255, 270, 285, 300][Math.floor(Math.random()*8)],
    sat:  55  + Math.random() * 30,
    lit:  60  + Math.random() * 20,
    alpha: 0.13 + Math.random() * 0.14,
    innerR: 0, // for nucleus detail
  }));

  // ── Bokeh blobs (large background glow) ──────────────────────────────
  const bokeh = [
    { xf:0.15, yf:0.20, r:320, h:168, a:0.07, sp:0.0006, ph:0.0 },
    { xf:0.82, yf:0.15, r:260, h:210, a:0.06, sp:0.0008, ph:1.6 },
    { xf:0.55, yf:0.75, r:300, h:280, a:0.07, sp:0.0005, ph:3.1 },
    { xf:0.10, yf:0.80, r:200, h:195, a:0.05, sp:0.0009, ph:2.0 },
    { xf:0.90, yf:0.60, r:240, h:255, a:0.06, sp:0.0007, ph:0.8 },
  ];

  let t = 0;

  function drawBackground(){
    // Crisp white-to-mint-to-lavender gradient
    const bg = ctx.createLinearGradient(0, 0, W, H);
    bg.addColorStop(0.00, '#f0faf7');
    bg.addColorStop(0.35, '#e8f4fb');
    bg.addColorStop(0.65, '#f2eefa');
    bg.addColorStop(1.00, '#fdf0f5');
    ctx.fillStyle = bg;
    ctx.fillRect(0, 0, W, H);
  }

  function drawBokeh(){
    bokeh.forEach(b => {
      const bx = b.xf * W + Math.sin(t * b.sp + b.ph) * 70;
      const by = b.yf * H + Math.cos(t * b.sp * 0.7 + b.ph) * 50;
      const g = ctx.createRadialGradient(bx, by, 0, bx, by, b.r);
      g.addColorStop(0, `hsla(${b.h},65%,72%,${b.a})`);
      g.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.beginPath();
      ctx.arc(bx, by, b.r, 0, Math.PI*2);
      ctx.fillStyle = g; ctx.fill();
    });
  }

  function drawGrid(){
    const GLOW_DIST = 90; // px from cursor to start glow

    // Vertical lines
    for(let x = GRID; x < W; x += GRID){
      const dCursor = Math.abs(x - mouseX);
      const glow = dCursor < GLOW_DIST ? (1 - dCursor / GLOW_DIST) : 0;
      const alpha = 0.055 + glow * 0.28;
      const width  = 0.6  + glow * 1.2;
      const hue    = 175  + glow * 50; // shift from teal toward purple when glowing

      ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, H);
      ctx.strokeStyle = `hsla(${hue},60%,52%,${alpha})`;
      ctx.lineWidth = width; ctx.stroke();

      if(glow > 0.3){
        // soft luminous line
        ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, H);
        ctx.strokeStyle = `hsla(${hue},80%,72%,${glow * 0.18})`;
        ctx.lineWidth = 4; ctx.stroke();
      }
    }
    // Horizontal lines
    for(let y = GRID; y < H; y += GRID){
      const dCursor = Math.abs(y - mouseY);
      const glow = dCursor < GLOW_DIST ? (1 - dCursor / GLOW_DIST) : 0;
      const alpha = 0.055 + glow * 0.28;
      const width  = 0.6  + glow * 1.2;
      const hue    = 175  + glow * 50;

      ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(W, y);
      ctx.strokeStyle = `hsla(${hue},60%,52%,${alpha})`;
      ctx.lineWidth = width; ctx.stroke();

      if(glow > 0.3){
        ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(W, y);
        ctx.strokeStyle = `hsla(${hue},80%,72%,${glow * 0.18})`;
        ctx.lineWidth = 4; ctx.stroke();
      }
    }
    // Intersection dot glow at mouse-nearest grid node
    if(mouseX > 0){
      const nx = Math.round(mouseX / GRID) * GRID;
      const ny = Math.round(mouseY / GRID) * GRID;
      const dist = Math.hypot(nx - mouseX, ny - mouseY);
      if(dist < GRID * 0.8){
        const intensity = 1 - dist / (GRID * 0.8);
        const grd = ctx.createRadialGradient(nx, ny, 0, nx, ny, 14 * intensity);
        grd.addColorStop(0, `rgba(100,210,190,${intensity * 0.55})`);
        grd.addColorStop(1, 'rgba(0,0,0,0)');
        ctx.beginPath(); ctx.arc(nx, ny, 14, 0, Math.PI*2);
        ctx.fillStyle = grd; ctx.fill();
      }
    }
  }

  function drawCells(){
    const REPEL_DIST = 130;

    cells.forEach(c => {
      // cursor repulsion
      const dx = c.x - mouseX, dy = c.y - mouseY;
      const dist = Math.hypot(dx, dy);
      if(dist < REPEL_DIST && dist > 0){
        const force = (REPEL_DIST - dist) / REPEL_DIST;
        c.vx += (dx / dist) * force * 0.55;
        c.vy += (dy / dist) * force * 0.55;
      }
      // gentle friction
      c.vx *= 0.978; c.vy *= 0.978;
      // drift
      c.x += c.vx; c.y += c.vy;
      c.phase += c.pulseSpeed;

      // wrap around
      if(c.x < -c.r*2) c.x = W + c.r;
      if(c.x > W+c.r*2) c.x = -c.r;
      if(c.y < -c.r*2) c.y = H + c.r;
      if(c.y > H+c.r*2) c.y = -c.r;

      const pr = c.r * (1 + Math.sin(c.phase) * 0.06); // pulse radius
      const isNear = dist < REPEL_DIST + 60;

      // outer glow
      const glow = ctx.createRadialGradient(c.x, c.y, pr*0.3, c.x, c.y, pr*1.6);
      glow.addColorStop(0, `hsla(${c.hue},${c.sat}%,${c.lit}%,${c.alpha * 0.5})`);
      glow.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.beginPath(); ctx.arc(c.x, c.y, pr*1.6, 0, Math.PI*2);
      ctx.fillStyle = glow; ctx.fill();

      // glass disc fill
      const fill = ctx.createRadialGradient(c.x - pr*0.3, c.y - pr*0.3, pr*0.05, c.x, c.y, pr);
      fill.addColorStop(0, `hsla(${c.hue},${c.sat+10}%,${c.lit+12}%,${c.alpha + 0.04})`);
      fill.addColorStop(0.6, `hsla(${c.hue},${c.sat}%,${c.lit}%,${c.alpha})`);
      fill.addColorStop(1,   `hsla(${c.hue},${c.sat-10}%,${c.lit-8}%,${c.alpha * 0.6})`);
      ctx.beginPath(); ctx.arc(c.x, c.y, pr, 0, Math.PI*2);
      ctx.fillStyle = fill; ctx.fill();

      // glass border stroke
      ctx.beginPath(); ctx.arc(c.x, c.y, pr, 0, Math.PI*2);
      ctx.strokeStyle = `hsla(${c.hue},60%,80%,${0.35 + (isNear ? 0.25 : 0)})`;
      ctx.lineWidth = 1.2; ctx.stroke();

      // inner nucleus dot
      const nR = pr * 0.22;
      const nG = ctx.createRadialGradient(c.x, c.y, 0, c.x, c.y, nR);
      nG.addColorStop(0, `hsla(${c.hue},70%,45%,0.45)`);
      nG.addColorStop(1, 'rgba(0,0,0,0)');
      ctx.beginPath(); ctx.arc(c.x, c.y, nR, 0, Math.PI*2);
      ctx.fillStyle = nG; ctx.fill();

      // specular highlight (top-left rim)
      const hl = ctx.createRadialGradient(c.x - pr*0.38, c.y - pr*0.38, 0, c.x - pr*0.38, c.y - pr*0.38, pr*0.45);
      hl.addColorStop(0, `rgba(255,255,255,0.42)`);
      hl.addColorStop(1, 'rgba(255,255,255,0)');
      ctx.beginPath(); ctx.arc(c.x, c.y, pr, 0, Math.PI*2);
      ctx.fillStyle = hl; ctx.fill();
    });
  }

  function drawCentreVignette(){
    // Bright high-contrast centre "reading zone" — soft radial spotlight
    const cx = W/2, cy = H * 0.44;
    const r = Math.min(W, H) * 0.38;
    const spot = ctx.createRadialGradient(cx, cy, r*0.05, cx, cy, r);
    spot.addColorStop(0, 'rgba(255,255,255,0.30)');
    spot.addColorStop(0.5, 'rgba(255,255,255,0.10)');
    spot.addColorStop(1, 'rgba(255,255,255,0)');
    ctx.beginPath(); ctx.arc(cx, cy, r, 0, Math.PI*2);
    ctx.fillStyle = spot; ctx.fill();
  }

  function draw(){
    ctx.clearRect(0, 0, W, H);
    drawBackground();
    drawBokeh();
    drawGrid();
    drawCells();
    drawCentreVignette();
    t++;
    requestAnimationFrame(draw);
  }
  draw();
})();

// ======================== SHOWCASE CANVAS ========================
(function(){
  const canvas=document.getElementById('showcaseCanvas');
  const ctx=canvas.getContext('2d');
  const W=canvas.width,H=canvas.height;
  const labels=['Introduction','Physical Changes','Emotional Health','Female Repro. Health','Healthy Adolescence'];
  let idx=0,t=0;
  function draw(){
    ctx.clearRect(0,0,W,H);
    const label=labels[idx%labels.length];
    const icons=[['👶','🧒','🧑‍🦱','🧑','👨'],['📏','🗣️','🧴','💇','💪'],['😊','😢','😤','🥲','🤔'],['🩸','🥚','🏠','🔗','💊'],['🥛','🥬','🥚','🏃','🚿']];
    const cur=icons[idx%icons.length];
    ctx.fillStyle='rgba(74,155,140,0.05)';ctx.fillRect(0,0,W,H);
    cur.forEach((ic,i)=>{
      const x=20+i*(W-40)/5+(W-40)/10;
      ctx.font='28px serif';ctx.textAlign='center';ctx.fillText(ic,x,50);
    });
    ctx.fillStyle='rgba(26,80,80,0.85)';ctx.font='bold 13px Baloo 2,sans-serif';ctx.textAlign='center';
    ctx.fillText(label,W/2,90);
    t++;if(t>120){t=0;idx++}
    requestAnimationFrame(draw);
  }
  draw();
})();

// ======================== SECTION MCQs (5 per topic, from PDF) ========================
const sectionMCQs={
  s1:[
    {q:"Which of the following best describes 'adolescence'?",opts:['A) The stage of life from birth to age 5','B) The transition stage from childhood to adulthood, roughly ages 10–19','C) A disease affecting teenagers','D) Only the physical changes that happen in boys'],ans:1,exp:"Adolescence is the developmental stage spanning 10–19 years involving physical, emotional, and behavioural changes in both boys and girls."},
    {q:"Which of the following changes is COMMON to BOTH boys and girls during puberty?",opts:['A) Breast development','B) Deepening of voice (marked)','C) Body hair in underarms and pubic region','D) Widening of hips'],ans:2,exp:"Body hair growth in the underarms and pubic region occurs in both boys and girls as a secondary sexual characteristic driven by hormones."},
    {q:"The Adam's Apple in the throat is caused by the growth of which structure during puberty?",opts:['A) The thyroid gland','B) The trachea','C) The larynx (voice box)','D) The oesophagus'],ans:2,exp:"The larynx grows significantly in boys under the influence of testosterone, forming the visible Adam's Apple and causing voice deepening."},
    {q:"Assertion (A): Acne is extremely common during adolescence. Reason (R): Hormones stimulate the sebaceous glands to produce excess oil, clogging skin pores and causing pimples. Choose the correct option:",opts:['A) Both A and R are true, and R is the correct explanation of A','B) Both A and R are true, but R is NOT the correct explanation of A','C) A is true, but R is false','D) A is false, but R is true'],ans:0,exp:"Both the assertion and reason are accurate — hormonal changes during puberty activate oil glands, directly causing the acne seen in about 85% of teenagers."},
    {q:"Which of the following is classified as a PRIMARY sexual characteristic?",opts:['A) Widening of hips','B) Deepening of voice','C) Breast development','D) Menstruation and sperm production'],ans:3,exp:"Primary sexual characteristics are directly involved in reproduction. Menstruation and sperm production are primary; voice change and breast development are secondary."}
  ],
  s2:[
    {q:"In which organ of the female reproductive system does fertilisation of the egg by sperm typically occur?",opts:['A) Uterus','B) Ovary','C) Fallopian tube','D) Vagina'],ans:2,exp:"The egg travels through the fallopian tube after release from the ovary. If sperm are present, fertilisation occurs here before the fertilised egg travels to the uterus."},
    {q:"On which day of the menstrual cycle does OVULATION typically occur?",opts:['A) Day 1','B) Day 5','C) Day 14','D) Day 28'],ans:2,exp:"Ovulation — the release of a mature egg from the ovary — occurs approximately on Day 14 of the 28-day cycle and represents the most fertile phase."},
    {q:"Assertion (A): Menstruation involves mild cramping and discomfort for many girls. Reason (R): Menstruation is the shedding of the thickened uterine lining, which involves muscular contractions of the uterus. Choose the correct option:",opts:['A) Both A and R are true, and R is the correct explanation of A','B) Both A and R are true, but R is NOT the correct explanation of A','C) A is true, but R is false','D) A is false, but R is true'],ans:0,exp:"Uterine muscles contract to expel the lining, which is a natural cause of the cramps experienced during menstruation — so R correctly explains A."},
    {q:"Which hormones primarily regulate the menstrual cycle in females?",opts:['A) Testosterone and adrenaline','B) Estrogen and progesterone','C) Insulin and glucagon','D) Cortisol and thyroxine'],ans:1,exp:"Estrogen and progesterone are the primary female sex hormones produced by the ovaries. They regulate egg maturation, uterine lining thickening, and the monthly menstrual cycle."},
    {q:"How frequently should sanitary pads be changed during menstruation to maintain proper hygiene?",opts:['A) Once every 24 hours','B) Only when soaked through','C) Every 4–6 hours, even with light flow','D) Every 12 hours'],ans:2,exp:"Pads should be changed every 4–6 hours to prevent bacterial growth, unpleasant odour, rashes, and infections — even if the flow appears light."}
  ],
  s3:[
    {q:"Why do adolescents often experience intense mood swings?",opts:['A) Because they do not sleep enough','B) Because of hormonal changes that affect the brain\'s emotional centres','C) Because of too much screen time','D) Because they eat unhealthy food'],ans:1,exp:"Hormones produced during adolescence act on the brain — particularly the amygdala — causing teens to experience emotions more intensely than at other life stages."},
    {q:"If an adolescent feels nervous before an exam and decides to ask a teacher for help, what is the most likely BEHAVIOUR outcome according to the Emotion→Decision→Behaviour chain?",opts:['A) An argument with the teacher','B) Increased anxiety and withdrawal','C) Calmly handling the situation and building confidence','D) Running away from the exam'],ans:2,exp:"Choosing a positive decision (asking for help) when feeling nervous leads to a constructive behaviour outcome — the problem is addressed and confidence grows."},
    {q:"Assertion (A): Adolescents are more likely to take impulsive risks compared to adults. Reason (R): The prefrontal cortex, responsible for decision-making, is still developing in adolescents. Choose the correct option:",opts:['A) Both A and R are true, and R is the correct explanation of A','B) Both A and R are true, but R is NOT the correct explanation of A','C) A is true, but R is false','D) A is false, but R is true'],ans:0,exp:"Since the prefrontal cortex (logical decision-making centre) is still maturing in adolescents, emotional responses often dominate before logic can intervene, leading to impulsive risk-taking."},
    {q:"Which of the following is a healthy coping strategy for managing strong emotions during adolescence?",opts:['A) Isolating yourself and avoiding all people','B) Suppressing feelings to appear strong','C) Expressing emotions through art, music, journaling, or sport','D) Blaming others for your mood'],ans:2,exp:"Healthy coping strategies channel strong emotions into constructive outlets. Art, music, physical activity, and journaling all help process emotions positively."},
    {q:"What does 'self-awareness' mean in the context of emotional development?",opts:['A) Being aware only of other people\'s mistakes','B) Understanding your own feelings and why you feel them','C) Memorising facts about emotions from a textbook','D) Hiding your emotions from others'],ans:1,exp:"Self-awareness is the ability to notice your emotional state and understand its cause. It enables you to respond wisely rather than reacting impulsively — a key sign of emotional maturity."}
  ],
  s4:[
    {q:"Why is iron especially important for adolescent girls?",opts:['A) It helps with digestion','B) It compensates for blood loss during menstruation and prevents anaemia','C) It builds bone density','D) It provides quick energy'],ans:1,exp:"Girls lose iron during menstruation each month. Adequate iron intake is essential to produce haemoglobin, prevent fatigue, and avoid iron-deficiency anaemia during this rapid growth phase."},
    {q:"Which nutrient group should occupy the LARGEST portion of an adolescent's daily diet for energy?",opts:['A) Fats','B) Vitamins and minerals','C) Carbohydrates','D) Proteins only'],ans:2,exp:"Carbohydrates are the body's primary energy source and should form the largest portion of the diet. They fuel daily activities, brain function, and the rapid physical growth of adolescence."},
    {q:"Assertion (A): Personal hygiene becomes especially important during adolescence. Reason (R): Sweat and oil glands become more active during adolescence due to hormonal changes. Choose the correct option:",opts:['A) Both A and R are true, and R is the correct explanation of A','B) Both A and R are true, but R is NOT the correct explanation of A','C) A is true, but R is false','D) A is false, but R is true'],ans:0,exp:"Hormones during adolescence increase activity of sweat and sebaceous (oil) glands, making regular hygiene critical to prevent infections, body odour, and skin conditions like acne."},
    {q:"Which chemical is released by the brain during exercise that helps boost mood and reduce stress?",opts:['A) Insulin','B) Adrenaline','C) Endorphins','D) Testosterone'],ans:2,exp:"Endorphins are natural mood-elevating chemicals released by the brain during physical activity. They reduce stress, improve sleep quality, and contribute to overall emotional wellbeing."},
    {q:"Which of the following is the MOST complete definition of a balanced diet for an adolescent?",opts:['A) Eating only fruits and vegetables','B) Avoiding junk food completely','C) Having proteins and vitamins in meals','D) Including carbohydrates, proteins, fats, vitamins, minerals, and water in correct proportions'],ans:3,exp:"A truly balanced diet includes all six nutrient groups — carbohydrates, proteins, fats, vitamins, minerals, and water — in the right amounts to support the rapid physical and mental growth of adolescence."}
  ],
  s5:[
    {q:"Anika keeps receiving hurtful, mocking messages on social media from an anonymous account. This situation BEST describes:",opts:['A) Friendly teasing between classmates','B) Cyberbullying','C) Constructive online feedback','D) Digital marketing'],ans:1,exp:"Repeated hurtful or threatening messages sent online to hurt or humiliate someone is the definition of cyberbullying. It is harmful, unacceptable, and should be reported to a trusted adult."},
    {q:"Which substance PRIMARILY causes mouth cancer, tooth loss, and bleeding gums in adolescents?",opts:['A) Alcohol','B) Cigarettes','C) Gutka / Chewing Tobacco','D) Illegal drugs'],ans:2,exp:"Gutka is a chewed tobacco product that contains carcinogens. It is directly linked to mouth cancer, gum disease, tooth loss, and staining — especially dangerous in adolescents whose tissues are still developing."},
    {q:"Assertion (A): Adolescents are at higher risk of developing addiction compared to adults. Reason (R): The prefrontal cortex (decision-making brain area) is still developing in adolescents, making them more susceptible to impulsive choices and peer pressure. Choose the correct option:",opts:['A) Both A and R are true, and R is the correct explanation of A','B) Both A and R are true, but R is NOT the correct explanation of A','C) A is true, but R is false','D) A is false, but R is true'],ans:0,exp:"An immature prefrontal cortex means adolescents are less able to evaluate long-term consequences, making them more susceptible to peer pressure, risk-taking, and substance experimentation that leads to addiction."},
    {q:"Which government initiative specifically helps adolescents resist drug and substance abuse in India?",opts:['A) Swachh Bharat Abhiyaan','B) Fit India Movement','C) Nasha Mukt Bharat Abhiyaan','D) Digital India Campaign'],ans:2,exp:"The Nasha Mukt Bharat Abhiyaan (Drug-Free India Campaign) is a national government programme targeting substance abuse prevention, especially among young people, with a helpline at 14446."},
    {q:"Which of the following BEST represents responsible social media behaviour for an adolescent?",opts:['A) Sharing a friend\'s photo in a group chat without asking','B) Accepting all friend requests to build a large network','C) Thinking carefully before posting and asking permission before tagging others','D) Posting every daily activity publicly to stay connected'],ans:2,exp:"Responsible digital citizenship means thinking before posting, respecting others' privacy, seeking permission before sharing content, and using social media in ways that do not harm others."}
  ]
};

function renderSectionMCQs(containerId,sectionId){
  const container=document.getElementById(containerId);
  if(!container||container.dataset.rendered)return;
  container.dataset.rendered='1';
  const qs=sectionMCQs[sectionId]||[];
  qs.forEach((q,qi)=>{
    const div=document.createElement('div');div.className='mcq-item';
    div.innerHTML=`<div class="mcq-q">${qi+1}. ${q.q}</div><div class="mcq-opts">${q.opts.map((o,oi)=>`<button class="mcq-opt" onclick="checkMCQ(this,${oi===q.ans},${qi},'${sectionId}','${containerId}')">${o}</button>`).join('')}</div><div class="mcq-feedback"></div>`;
    container.appendChild(div);
  });
}
function checkMCQ(btn,correct,qi,topic,cid){
  const item=btn.closest('.mcq-item');
  if(item.dataset.answered)return;
  item.dataset.answered='1';
  item.querySelectorAll('.mcq-opt').forEach(b=>b.disabled=true);
  btn.classList.add(correct?'correct':'wrong');
  const fb=item.querySelector('.mcq-feedback');
  fb.className='mcq-feedback show '+(correct?'correct':'wrong');
  if(correct){
    const qs=sectionMCQs[topic];
    fb.textContent='✅ Correct! '+qs[qi].exp;
    playSoundCorrect();
  }else{
    const qs=sectionMCQs[topic];
    const correctBtn=item.querySelectorAll('.mcq-opt')[qs[qi].ans];
    correctBtn.classList.add('correct');
    fb.textContent='❌ Not quite. '+qs[qi].exp;
    playSoundWrong();
  }
  trackQ(topic,correct);
}

// ======================== FLASHCARDS ========================
const flashcards=[
  // Topic 1 — Adolescence & Puberty (0–7)
  {icon:'🌱',name:'Adolescence',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'The transitional phase between childhood and adulthood, generally ages 10–19, marked by physical, emotional, and behavioural changes.',ex:'Comes from the Latin "adolescere" meaning "to grow up"'},
  {icon:'⚡',name:'Puberty',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'A biological phase triggered by hormones where the body develops and prepares for adulthood and reproduction.',ex:'Key hormones: Testosterone (boys), Oestrogen & Progesterone (girls)'},
  {icon:'🧬',name:'Hormones',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'Chemical messengers secreted by endocrine glands that regulate growth, development, mood, and reproduction.',ex:'Hormones travel through the bloodstream to reach target organs'},
  {icon:'🗣️',name:"Adam's Apple",color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'The visible bump on the throat caused by the growing larynx (voice box) during puberty, more prominent in boys.',ex:'Both boys and girls have a larynx, but boys experience more noticeable growth'},
  {icon:'🧴',name:'Acne',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'Skin condition caused by clogged pores due to excess oil (sebum) production from sebaceous glands during puberty.',ex:'About 85% of teens experience acne — it is natural and temporary'},
  {icon:'💪',name:'Secondary Sexual Characteristics',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'Physical features that appear during puberty distinguishing males and females, but NOT directly involved in reproduction.',ex:'Voice change, breast development, acne, body hair growth'},
  {icon:'🔴',name:'Primary Sexual Characteristics',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'Features directly involved in reproduction — such as ovaries releasing eggs and testes producing sperm.',ex:'Menstruation (girls), sperm production (boys) are primary characteristics'},
  {icon:'🌿',name:'Sebaceous Glands',color:'linear-gradient(135deg,#5BA58C,#7EBFA8)',def:'Oil-producing glands in the skin whose activity increases during puberty due to hormonal stimulation.',ex:'Excess sebum clogs pores, causing pimples and acne during adolescence'},
  // Topic 2 — Female Reproductive System & Menstrual Cycle (8–14)
  {icon:'🩸',name:'Menstrual Cycle',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'A 28–30 day cycle in which the female body prepares for possible pregnancy by releasing an egg and thickening the uterus lining.',ex:'4 phases: Menstruation → Follicular → Ovulation → Luteal'},
  {icon:'🌺',name:'Menarche',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'The first occurrence of menstruation in a girl\'s life, marking the onset of the menstrual cycle during adolescence.',ex:'Typically occurs between ages 10–14'},
  {icon:'🛑',name:'Menopause',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'The permanent cessation of menstruation, typically occurring around ages 45–50.',ex:'After menopause, the female body can no longer reproduce'},
  {icon:'🥚',name:'Ovulation',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'The release of a mature egg from the ovary, occurring around Day 14 of the menstrual cycle. The most fertile phase.',ex:'If the egg is fertilised, it can implant in the uterus and develop into a baby'},
  {icon:'🏠',name:'Uterus',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'A muscular organ where a fertilised egg can implant and develop into a baby. Prepares monthly by thickening its lining.',ex:'The lining is shed during menstruation if no fertilisation occurs'},
  {icon:'🔬',name:'Fallopian Tubes',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'Two tubes that carry the egg from the ovary to the uterus. Fertilisation by sperm usually takes place here.',ex:'Each ovary has one fallopian tube connecting it to the uterus'},
  {icon:'💧',name:'Menstrual Hygiene',color:'linear-gradient(135deg,#C25B7A,#D97B98)',def:'Practices to stay clean and healthy during menstruation, including changing pads every 4–6 hours to prevent bacterial growth.',ex:'Biodegradable cloth pads are eco-friendly; conventional pads take ~800 years to decompose'},
  // Topic 3 — Emotional & Behavioural Changes (15–20)
  {icon:'🧠',name:'Amygdala',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'The emotional centre of the brain that develops faster than the logical prefrontal cortex in adolescents, leading to stronger emotions.',ex:'This is why teens may react more emotionally than logically'},
  {icon:'🤔',name:'Prefrontal Cortex',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'The logical, decision-making part of the brain that is still developing in adolescents, making calm rational thinking harder.',ex:'Fully developed only by age 25 — which explains adolescent impulsiveness'},
  {icon:'🌊',name:'Mood Swings',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'Rapid and unpredictable changes in emotional state common during adolescence, caused by hormonal fluctuations and brain development.',ex:'Feeling very happy then suddenly irritable — both are normal for adolescents'},
  {icon:'🪞',name:'Self-Awareness',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'The ability to recognise and understand your own emotions, thoughts, and how they influence your behaviour.',ex:'Journaling is a great tool to build self-awareness during adolescence'},
  {icon:'🎯',name:'Coping Strategy',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'Healthy techniques to manage difficult emotions, such as exercise, journaling, talking to a trusted adult, art, or deep breathing.',ex:'Doing 30 min of exercise releases endorphins and reduces stress naturally'},
  {icon:'😊',name:'Endorphins',color:'linear-gradient(135deg,#8B6BB5,#AA8ED4)',def:'Natural "happy hormones" released by the brain during physical activity, reducing stress and improving mood.',ex:'Walking 30 min/day boosts endorphins and improves focus in studies'},
  // Topic 4 — Nutrition, Hygiene & Physical Activity (21–26)
  {icon:'🥛',name:'Balanced Diet',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'A diet containing all essential nutrients — carbohydrates, proteins, fats, vitamins, minerals and water — in the right amounts.',ex:'Key adolescent nutrients: Calcium, Iron, Protein, Vitamins A, C, D'},
  {icon:'🦴',name:'Calcium',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'A mineral essential for building strong bones and teeth during the rapid bone growth of adolescence.',ex:'Sources: Milk, curd, ragi, cheese, soya beans'},
  {icon:'🥬',name:'Iron',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'A mineral needed to produce haemoglobin in blood. Especially important for girls to compensate for blood loss during menstruation.',ex:'Sources: Spinach, jaggery, dates, lentils, fortified cereals'},
  {icon:'🛁',name:'Personal Hygiene',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'Daily practices that keep the body clean and healthy — bathing, brushing teeth, washing face and hands, clean clothes.',ex:'Sweat glands become more active during puberty — daily bathing is essential'},
  {icon:'⚽',name:'Physical Activity',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'Regular exercise that strengthens bones and muscles, releases endorphins, improves sleep, and sharpens concentration.',ex:'Even 30 minutes of daily walking or sport significantly improves brain function'},
  {icon:'🚭',name:'Harmful Substances',color:'linear-gradient(135deg,#C8A83A,#DEC069)',def:'Tobacco, alcohol, gutka, and illegal drugs that severely damage the still-developing adolescent body and brain.',ex:'The developing prefrontal cortex makes adolescents especially vulnerable to addiction'},
  // Topic 5 — Social Life, Online Safety & Healthy Choices (27–32)
  {icon:'💻',name:'Cyberbullying',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'The use of digital technology to hurt, tease, threaten, or humiliate a person — just as harmful as physical bullying.',ex:'Repeated hurtful messages, spreading rumours online, sharing photos without permission'},
  {icon:'📱',name:'Responsible Social Media',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'Using online platforms with kindness, respect, and caution — asking permission before tagging, keeping passwords private, and reporting harm.',ex:'Think before you post — everything online leaves a digital footprint'},
  {icon:'🤝',name:'Peer Pressure',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'Influence from friends or classmates to behave in a certain way, which may sometimes push adolescents towards risky choices.',ex:'Saying NO to peer pressure is a sign of strength and self-respect'},
  {icon:'🇮🇳',name:'Nasha Mukt Bharat',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'A national government campaign preventing drug and substance abuse among young people. National helpline: 14446.',ex:'Nasha Mukt Bharat Abhiyaan — "Drug-Free India" initiative for youth protection'},
  {icon:'💬',name:'Digital Citizenship',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'Responsible and ethical behaviour when using the internet and digital devices, treating others with the same respect as in person.',ex:'Avoid trolling, fake news, and sharing others\' private information online'},
  {icon:'🛡️',name:'Online Safety',color:'linear-gradient(135deg,#4A8BB5,#6AA8D4)',def:'Practices to protect oneself online — keeping passwords private, not sharing location, blocking harassers, and reporting harmful content.',ex:'Screenshot evidence of cyberbullying and always inform a trusted adult'},
];

// topic colour map so each card keeps its identity without a header label
const topicColor=[
  'var(--t1)','var(--t1)','var(--t1)','var(--t1)','var(--t1)','var(--t1)','var(--t1)','var(--t1)',
  'var(--t2)','var(--t2)','var(--t2)','var(--t2)','var(--t2)','var(--t2)','var(--t2)',
  'var(--t3)','var(--t3)','var(--t3)','var(--t3)','var(--t3)','var(--t3)',
  'var(--t4)','var(--t4)','var(--t4)','var(--t4)','var(--t4)','var(--t4)',
  'var(--t5)','var(--t5)','var(--t5)','var(--t5)','var(--t5)','var(--t5)',
];

let flashcardsRendered=false;
function renderFlashcards(){
  if(flashcardsRendered)return;
  flashcardsRendered=true;
  const grid=document.getElementById('flashcard-grid');
  // Counter badge
  const badge=document.createElement('div');
  badge.style.cssText='display:flex;align-items:center;justify-content:space-between;margin-bottom:16px;flex-wrap:wrap;gap:10px;';
  badge.innerHTML=`
    <div style="display:flex;gap:8px;flex-wrap:wrap;">
      <span style="background:var(--t1);color:#fff;border-radius:20px;padding:4px 12px;font-size:0.75rem;font-weight:700;font-family:'Baloo 2',sans-serif;">🌱 T1</span>
      <span style="background:var(--t2);color:#fff;border-radius:20px;padding:4px 12px;font-size:0.75rem;font-weight:700;font-family:'Baloo 2',sans-serif;">🩸 T2</span>
      <span style="background:var(--t3);color:#fff;border-radius:20px;padding:4px 12px;font-size:0.75rem;font-weight:700;font-family:'Baloo 2',sans-serif;">❤️ T3</span>
      <span style="background:var(--t4);color:#fff;border-radius:20px;padding:4px 12px;font-size:0.75rem;font-weight:700;font-family:'Baloo 2',sans-serif;">🥗 T4</span>
      <span style="background:var(--t5);color:#fff;border-radius:20px;padding:4px 12px;font-size:0.75rem;font-weight:700;font-family:'Baloo 2',sans-serif;">🌐 T5</span>
    </div>
    <span id="fc-flip-count" style="font-size:0.82rem;color:var(--text-muted);font-weight:600">0 / ${flashcards.length} flipped</span>`;
  grid.parentNode.insertBefore(badge,grid);

  let flippedCount=0;
  flashcards.forEach((fc,idx)=>{
    const tc=topicColor[idx]||'var(--primary)';
    const div=document.createElement('div');
    div.className='fc-wc';
    div.innerHTML=`<div class="fc-wc-inner">
      <div class="fc-wc-front" style="background:${fc.color};">
        <div class="fc-wc-icon">${fc.icon}</div>
        <div class="fc-wc-name">${fc.name}</div>
        <div class="fc-wc-tap">✦ tap to reveal ✦</div>
      </div>
      <div class="fc-wc-back">
        <div class="fc-wc-back-name" style="color:${tc}">${fc.icon} ${fc.name}</div>
        <div class="fc-wc-def">${fc.def}</div>
        <div class="fc-wc-ex">💡 ${fc.ex}</div>
      </div>
    </div>`;
    div.onclick=()=>{
      const wasFlipped=div.classList.contains('flipped');
      div.classList.toggle('flipped');
      playSoundFlip();
      trackQ('Flashcards',true);
      if(!wasFlipped){flippedCount++;const el=document.getElementById('fc-flip-count');if(el)el.textContent=`${flippedCount} / ${flashcards.length} flipped`;}
    };
    grid.appendChild(div);
  });
}

// ======================== MASTERCLASS QUIZ DATA (10 moderate MCQs — whole chapter) ========================
const masterclassQs=[
  {q:"Which of the following CORRECTLY pairs a hormone with its primary role during adolescence?",opts:['A) Testosterone → triggers breast development in girls','B) Oestrogen → deepens voice significantly in boys','C) Testosterone → responsible for voice deepening and facial hair in boys','D) Progesterone → causes acne in both boys and girls'],ans:2,diff:'medium',exp:"Testosterone is the primary male sex hormone that drives voice deepening, facial hair, and muscle development in boys. Oestrogen and Progesterone are female sex hormones controlling the menstrual cycle and breast development."},
  {q:"The term 'menarche' refers to:",opts:['A) The permanent end of menstruation around age 45–50','B) The release of a mature egg from the ovary','C) The first occurrence of menstruation in a girl\'s life','D) The thickening of the uterine lining each month'],ans:2,diff:'medium',exp:"Menarche is the first menstruation. Menopause is the permanent end of menstruation. Ovulation is the release of the egg. The uterine lining thickening is part of the follicular and luteal phases."},
  {q:"A 13-year-old boy's voice frequently cracks when he speaks. Which of the following correctly explains this?",opts:['A) His trachea is blocked due to an infection','B) His larynx is growing under the influence of testosterone, changing vocal cord size','C) He has a deficiency of calcium','D) His oesophagus is growing rapidly'],ans:1,diff:'medium',exp:"The larynx (voice box) grows rapidly during puberty in boys due to testosterone. As the vocal cords lengthen and thicken, the voice fluctuates between low and high pitches, causing cracking sounds."},
  {q:"During which phase of the menstrual cycle is the uterine lining being actively SHED?",opts:['A) Follicular Phase (Day 1–13)','B) Ovulation (Day 14)','C) Luteal Phase (Day 15–28)','D) Menstruation Phase (Day 1–5)'],ans:3,diff:'medium',exp:"During the menstruation phase (Days 1–5), the unfertilised egg and the thickened uterine lining are shed through the vagina, as pregnancy did not occur in the previous cycle."},
  {q:"Priya often feels very angry after school but immediately snaps at her family. According to the Emotion→Decision→Behaviour chain, what would be the HEALTHIEST first step for Priya?",opts:['A) Yell louder to release the emotion','B) Pause and recognise her emotion before deciding how to respond','C) Ignore the feeling until it goes away','D) Blame others for making her angry'],ans:1,diff:'medium',exp:"Self-awareness — recognising your emotion before acting — allows you to make a thoughtful decision rather than an impulsive reaction. This is the foundation of emotional maturity."},
  {q:"Which combination of nutrient and its function is CORRECTLY matched for adolescents?",opts:['A) Calcium → produces haemoglobin and prevents anaemia','B) Iron → strengthens bones and teeth','C) Vitamin C → helps in healing wounds and boosts immunity','D) Protein → provides the primary energy for daily activities'],ans:2,diff:'medium',exp:"Vitamin C supports immune function and wound healing. Calcium builds bones, Iron makes haemoglobin, and Carbohydrates (not protein) are the primary energy source."},
  {q:"Which of the following CORRECTLY differentiates primary from secondary sexual characteristics?",opts:['A) Primary: breast development and voice change; Secondary: menstruation','B) Primary: menstruation and sperm production; Secondary: voice change and body hair','C) Primary: acne and height increase; Secondary: ovulation','D) Primary: body hair; Secondary: testes producing sperm'],ans:1,diff:'medium',exp:"Primary sexual characteristics are directly involved in reproduction (menstruation, sperm production). Secondary characteristics are external signs of puberty (voice change, body hair, breast development) — not directly linked to reproduction."},
  {q:"Rohan's friend pressures him to try gutka, saying 'just once won't hurt'. Based on what you know about harmful substances and adolescent biology, what is the MOST accurate response?",opts:['A) One attempt is fine since the body can recover quickly at his age','B) Even a single attempt can begin addiction because the adolescent brain is still developing','C) Gutka only causes problems in adults, not in adolescents','D) The risk is only physical — it cannot affect his mental health'],ans:1,diff:'medium',exp:"The adolescent brain's prefrontal cortex is still developing, making it more susceptible to addiction. Even one exposure to substances like gutka can begin addictive patterns, with effects on both physical and mental health."},
  {q:"The amygdala develops faster than the prefrontal cortex during adolescence. What is the DIRECT consequence of this for a teenager?",opts:['A) They become better at making logical, calm decisions','B) They feel emotions intensely but may struggle to regulate their responses calmly','C) They stop feeling emotions as strongly as younger children','D) Their memory improves significantly compared to adults'],ans:1,diff:'medium',exp:"The amygdala (emotional brain) is more active than the prefrontal cortex (logical brain) during adolescence. This causes teens to feel emotions intensely and react impulsively before the logical brain can moderate the response."},
  {q:"Which of the following statements about menstruation and hygiene is SCIENTIFICALLY CORRECT?",opts:['A) Girls should avoid bathing during menstruation as it can cause illness','B) Sanitary pads can be changed once a day if the flow is light','C) Biodegradable pads take 500–800 years to decompose in landfills','D) Pads should be changed every 4–6 hours regardless of flow to prevent bacterial growth'],ans:3,diff:'medium',exp:"Pads must be changed every 4–6 hours even with light flow to prevent bacterial growth, odour, rashes, and infections. Bathing during periods is safe. It is conventional (plastic-backed) pads that take 500–800 years; biodegradable pads decompose in 6 months."},
  {q:"CASE STUDY — Read carefully and answer:\nNeha is 13 years old. Over the past year she has grown 8 cm taller, developed acne, and recently noticed her hips widening. She has NOT yet started menstruation. Her mother says 'something is wrong'. Which of the following responses is MOST accurate?",opts:['A) Neha has a hormonal disorder and needs a doctor immediately','B) These are all signs of secondary sexual characteristics; timing of menarche varies and this is completely normal','C) Only girls who start menstruation first are developing normally','D) Acne at 13 is abnormal and must be treated as a disease'],ans:1,diff:'medium',exp:"All the changes described — height increase, acne, hip widening — are secondary sexual characteristics driven by oestrogen during puberty. Menarche (first menstruation) occurs at different ages for different girls, and its delay does not indicate any disorder."},
  {q:"CASE STUDY — Read carefully and answer:\nArjun's friend Rishi started using chewing tobacco (gutka) after a classmate said it 'looks cool'. Rishi's older brother smokes. Rishi argues that a few attempts won't hurt since he's young and his body will recover. Based on adolescent biology, which statement BEST evaluates Rishi's reasoning?",opts:['A) Rishi is correct — young bodies heal faster so experimentation is less risky','B) Rishi is partly correct — only long-term use causes damage','C) Rishi is incorrect — the adolescent brain is especially vulnerable to addiction even from first use','D) Rishi is incorrect — only alcohol is dangerous, not gutka'],ans:2,diff:'medium',exp:"The prefrontal cortex (decision-making region) is still developing during adolescence, making the adolescent brain highly susceptible to addiction from even a single exposure. Gutka contains multiple carcinogens that cause mouth cancer, tooth loss, and gum disease regardless of age."},
  {q:"CASE STUDY — Read carefully and answer:\nSunita, a Class 7 student, often feels very sad and restless around exam time. A classmate tells her: 'Boys don't get stressed like this — emotional problems are only for girls.' What does your knowledge of adolescent emotional changes tell you about this claim?",opts:['A) The classmate is correct — hormonal changes cause more emotional stress in girls than boys','B) The classmate is incorrect — all adolescents experience emotional and behavioural changes due to hormonal and brain development, regardless of gender','C) The classmate is correct — boys have higher testosterone so they are naturally calmer','D) The classmate is incorrect, but only because Sunita is weak-minded'],ans:1,diff:'medium',exp:"Emotional changes during adolescence — mood swings, anxiety, irritability, self-doubt — are universal across all genders. Both boys and girls experience hormonal fluctuations and amygdala-prefrontal cortex imbalance. No gender is 'immune' to emotional changes."},
  {q:"CASE STUDY — Read carefully and answer:\nRahul's classmates are teasing Deepa online through a fake anonymous account — sharing edited photos and writing hurtful comments. Rahul sees this happening. What should Rahul do FIRST, and why?",opts:['A) Post a counter-message defending Deepa — fighting online is the best solution','B) Ignore it — getting involved may make things worse','C) Take a screenshot of the posts as evidence, then report to a trusted adult or school authority','D) Confront the bullies personally to show strength'],ans:2,diff:'medium',exp:"The first and most important step when encountering cyberbullying is to take a screenshot as evidence (without retaliating), then report immediately to a trusted adult — parent, teacher, or school counsellor. Retaliating escalates the situation; ignoring it allows harm to continue."},
  {q:"CASE STUDY — Read carefully and answer:\nDr. Sharma is checking 12-year-old Meera's diet. Meera says she avoids milk because it's 'fattening', skips lunch, and eats mostly chips and biscuits. She is experiencing fatigue and her bones feel weaker than before. Which nutrient deficiency is MOST likely causing her symptoms, and what is the BEST advice?",opts:['A) Iron deficiency — she should eat more red meat','B) Vitamin C deficiency — she should eat citrus fruits','C) Calcium deficiency — she needs milk, curd, ragi, and soya to support rapid bone growth during adolescence','D) Protein deficiency — she should eat more eggs and dal only'],ans:2,diff:'medium',exp:"Adolescence is the second-fastest growth phase. Calcium is critical for bone lengthening and strength during this period. Avoiding milk and eating only junk food denies the body calcium, causing weakness and increased fracture risk. Sources include milk, curd, ragi, paneer, and soya."}
];
let mcurQ=0,mcurScore=0,mcQuizDone=false;
function buildMasterclassQuiz(){
  mcurQ=0;mcurScore=0;mcQuizDone=false;
  renderMasterQ();
}
function renderMasterQ(){
  const area=document.getElementById('quiz-area');
  if(mcurQ>=masterclassQs.length){
    const pct=Math.round(mcurScore/masterclassQs.length*100);
    const grade=pct>=90?'⭐ Outstanding!':pct>=75?'🎉 Great Job!':pct>=60?'👍 Good Effort!':'💪 Keep Practising!';
    area.innerHTML=`<div class="quiz-card score-card"><div class="score-big">${mcurScore}/${masterclassQs.length}</div><div style="font-size:1.4rem;margin:8px 0">${grade}</div><p style="color:var(--text-muted)">Score: ${pct}%</p><button class="next-btn show" onclick="buildMasterclassQuiz()">🔄 Try Again</button></div>`;
    return;
  }
  const q=masterclassQs[mcurQ];
  const diffClass={'easy':'diff-easy','medium':'diff-medium','hard':'diff-hard'}[q.diff];
  area.innerHTML=`<div class="quiz-card">
    <div class="quiz-progress-bar"><div class="quiz-progress-fill" style="width:${(mcurQ/masterclassQs.length)*100}%"></div></div>
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px">
      <span class="diff-tag ${diffClass}">${q.diff.toUpperCase()}</span>
      <span class="quiz-score">Q${mcurQ+1}/${masterclassQs.length} | Score: ${mcurScore}</span>
    </div>
    <div class="quiz-q-text">${q.q.replace(/\n/g,'<br>')}</div>
    ${q.opts.map((o,i)=>`<button class="quiz-opt" onclick="checkMasterQ(this,${i})">${o}</button>`).join('')}
    <div class="quiz-explanation" id="qexp"></div>
    <button class="next-btn" id="qnext" onclick="mcurQ++;renderMasterQ()">Next →</button>
  </div>`;
}
function checkMasterQ(btn,idx){
  const q=masterclassQs[mcurQ];
  document.querySelectorAll('.quiz-opt').forEach(b=>b.disabled=true);
  const correct=idx===q.ans;
  btn.classList.add(correct?'correct':'wrong');
  if(!correct)document.querySelectorAll('.quiz-opt')[q.ans].classList.add('correct');
  if(correct){mcurScore++;playSoundCorrect();}else{playSoundWrong();}
  document.getElementById('qexp').textContent=(correct?'✅ ':'❌ ')+q.exp;
  document.getElementById('qexp').classList.add('show');
  document.getElementById('qnext').classList.add('show');
  trackQ('Masterclass',correct);
}

// ======================== OLYMPIAD QUIZ ========================
const olympiadQs=[
  {q:"Assertion (A): Adolescent boys experience voice cracking during puberty.\nReason (R): The larynx grows rapidly during puberty due to testosterone, and the vocal cords become longer and thicker.",opts:['A) Both A and R are true, R explains A','B) Both A and R are true, but R does not explain A','C) A is true, R is false','D) A is false, R is true'],ans:0,exp:"Both A and R are true, and R correctly explains A. Testosterone causes laryngeal growth which changes vocal cord dimensions, causing voice cracking."},
  {q:"Assertion (A): Adolescents often take more risks than adults.\nReason (R): The prefrontal cortex (decision-making brain region) is still maturing during adolescence.",opts:['A) Both A and R are true, R explains A','B) Both A and R are true, R does not explain A','C) A is true, R is false','D) A is false, R is true'],ans:0,exp:"Both statements are true, and R correctly explains A. An underdeveloped prefrontal cortex leads to impulsive, risk-seeking behaviour during adolescence."},
  {q:"Assertion (A): Menstrual blood is impure and girls should be isolated.\nReason (R): Menstruation involves the shedding of uterine lining which removes toxins from the body.",opts:['A) Both A and R are true, R explains A','B) A is true, R is false','C) A is false, R is true','D) Both A and R are false'],ans:3,exp:"Both are false. Menstruation is a healthy biological process, not impure. The uterine lining is shed because of no fertilisation, not to remove toxins."},
  {q:"A 12-year-old girl notices she has started menstruating. Which CORRECTLY describes what happened internally?",opts:['A) An egg was fertilised and the uterus is growing','B) An egg was not fertilised; the thickened uterine lining is being shed','C) Her ovaries have stopped functioning','D) Progesterone levels increased to prevent pregnancy'],ans:1,exp:"During menstruation, the unfertilised egg and the thickened uterine lining are shed through the vagina, as pregnancy did not occur."},
  {q:"Which combination of nutrients would BEST support an adolescent experiencing fatigue, pallor (pale appearance), and difficulty concentrating?",opts:['A) Vitamin C and calcium','B) Iron and Vitamin B12','C) Protein and carbohydrates','D) Fat and Vitamin A'],ans:1,exp:"Fatigue, pallor, and poor concentration are signs of anaemia (iron deficiency). Iron makes haemoglobin; Vitamin B12 supports healthy red blood cell formation."},
  {q:"The menstrual cycle occurs every 28 days. During which phase is fertilisation most likely to occur?",opts:['A) Day 1–5 (Menstruation phase)','B) Day 6–13 (Follicular phase)','C) Day 14 (Ovulation)','D) Day 15–28 (Luteal phase)'],ans:2,exp:"Ovulation occurs on Day 14 when the mature egg is released from the ovary. This is the fertile window — the egg can be fertilised for 12–24 hours."},
  {q:"Which of the following is NOT a secondary sexual characteristic?",opts:['A) Deepening of voice in boys','B) Production of sperm in testes','C) Growth of body hair in armpits','D) Widening of hips in girls'],ans:1,exp:"Sperm production is a PRIMARY sexual characteristic — it is directly involved in reproduction. The other options are secondary characteristics (outward signs of puberty)."},
  {q:"Adolescents who regularly exercise are less likely to experience severe mood swings because:",opts:['A) Exercise suppresses all hormones','B) Exercise releases endorphins which counteract negative emotions','C) Exercise prevents the brain from processing emotions','D) Exercise reduces blood flow to the amygdala permanently'],ans:1,exp:"Physical activity stimulates endorphin release — natural mood-boosting chemicals. This helps adolescents regulate the intense emotional swings caused by hormonal changes."},
  {q:"If the inner lining of the uterus is described as 'thickening', which phase of the menstrual cycle is occurring?",opts:['A) Menstruation','B) Ovulation','C) Follicular or Luteal phase','D) Menopause'],ans:2,exp:"During the Follicular phase (Days 1–13) and Luteal phase (Days 15–28), the uterus lining thickens in preparation for a possible fertilised egg."},
  {q:"Why are adolescent girls specifically advised to increase iron intake compared to boys of the same age?",opts:['A) Girls grow faster than boys','B) Iron requirements are genetically higher in females','C) Girls lose blood monthly through menstruation, increasing iron demand','D) Boys get iron from testosterone production'],ans:2,exp:"Menstruation involves blood loss every month. Since haemoglobin (iron-containing protein in blood) is lost, adolescent girls need higher iron intake to replenish it."},
];

let ocurQ=0,ocurScore=0;
function buildOlympiadQuiz(){
  ocurQ=0;ocurScore=0;
  renderOlympiadQ();
}
function renderOlympiadQ(){
  const area=document.getElementById('olympiad-area');
  if(ocurQ>=olympiadQs.length){
    const pct=Math.round(ocurScore/olympiadQs.length*100);
    const grade=pct>=90?'🏆 Olympiad Champion!':pct>=75?'🥈 Outstanding Performer!':pct>=60?'🥉 Strong Competitor!':'💪 Keep Preparing!';
    area.innerHTML=`<div class="quiz-card score-card"><div style="font-size:3rem">🏆</div><div class="score-big">${ocurScore}/${olympiadQs.length}</div><div style="font-size:1.4rem;margin:8px 0">${grade}</div><p style="color:var(--text-muted)">Score: ${pct}%</p><button class="next-btn show" onclick="buildOlympiadQuiz()">🔄 Try Again</button></div>`;
    return;
  }
  const q=olympiadQs[ocurQ];
  area.innerHTML=`<div class="quiz-card">
    <div class="quiz-progress-bar"><div class="quiz-progress-fill" style="width:${(ocurQ/olympiadQs.length)*100}%"></div></div>
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px">
      <span class="diff-tag diff-hard">🏆 OLYMPIAD</span>
      <span class="quiz-score">Q${ocurQ+1}/${olympiadQs.length} | Score: ${ocurScore}</span>
    </div>
    <div class="quiz-q-text" style="white-space:pre-line">${q.q}</div>
    ${q.opts.map((o,i)=>`<button class="quiz-opt" onclick="checkOlympiadQ(this,${i})">${o}</button>`).join('')}
    <div class="quiz-explanation" id="oqexp"></div>
    <button class="next-btn" id="oqnext" onclick="ocurQ++;renderOlympiadQ()">Next →</button>
  </div>`;
}
function checkOlympiadQ(btn,idx){
  const q=olympiadQs[ocurQ];
  document.querySelectorAll('#olympiad-area .quiz-opt').forEach(b=>b.disabled=true);
  const correct=idx===q.ans;
  btn.classList.add(correct?'correct':'wrong');
  if(!correct)document.querySelectorAll('#olympiad-area .quiz-opt')[q.ans].classList.add('correct');
  if(correct){ocurScore++;playSoundCorrect();}else{playSoundWrong();}
  document.getElementById('oqexp').textContent=(correct?'✅ ':'❌ ')+q.exp;
  document.getElementById('oqexp').classList.add('show');
  document.getElementById('oqnext').classList.add('show');
  trackQ('Olympiad',correct);
}

// ======================== ACTIVITIES ========================
const activities=[
  {title:'🔤 Fill in the Blanks',desc:'Complete the sentences by filling in the key biology terms.',type:'fill',questions:[
    {q:'The first menstruation in a girl is called ____.',ans:'menarche'},
    {q:'The voice box that grows during puberty is called the ____.',ans:'larynx'},
    {q:'Hormones are secreted by the ____ system.',ans:'endocrine'},
    {q:'The phase where the egg is released from the ovary is called ____.',ans:'ovulation'},
  ]},
  {title:'🔀 Match the Column',desc:'Match each term in Column A with its correct definition in Column B.',type:'match',pairs:[
    ['Menarche','First menstruation'],
    ['Sebaceous glands','Oil-producing skin glands'],
    ['Testosterone','Primary male sex hormone'],
    ['Uterus','Where fertilised egg implants'],
    ['Endorphins','Happy hormones from exercise'],
  ]},
  {title:'✅ Myth Buster',desc:"Decide: Is each statement a Myth or a Fact?",type:'mythfact',items:[
    {s:'Girls should not exercise during menstruation.',ans:'myth',exp:'Exercise is healthy during periods — it can even reduce cramps by releasing endorphins!'},
    {s:'Adolescence only involves physical changes.',ans:'myth',exp:'Adolescence includes physical, emotional, behavioural, and social changes.'},
    {s:'Acne during puberty is caused by increased oil gland activity.',ans:'fact',exp:'Hormones stimulate sebaceous glands to produce more oil, clogging pores.'},
    {s:"Everyone's puberty starts at the same age.",ans:'myth',exp:'Timing varies for every individual — both earlier and later than peers is normal.'},
    {s:'Iron helps form haemoglobin in blood.',ans:'fact',exp:'Iron is an essential component of haemoglobin, which carries oxygen in the blood.'},
  ]},
  {title:'🧠 Quick Recall Challenge',desc:'Answer these short-answer questions from memory. Then check your answers!',type:'reveal',items:[
    {q:'Name the 4 phases of the menstrual cycle in order.',ans:'Menstruation → Follicular Phase → Ovulation → Luteal Phase'},
    {q:'What does the Adam\'s apple indicate?',ans:'Growth of the larynx (voice box) during puberty, more visible in boys'},
    {q:"What is the difference between menarche and menopause?",ans:'Menarche = first menstruation (onset). Menopause = permanent stopping of menstruation (around ages 45–50)'},
    {q:'Name 3 healthy coping strategies for emotional changes.',ans:'Journaling, exercise/sports, talking to a trusted adult, art/music, deep breathing'},
    {q:'Why is calcium important during adolescence?',ans:'Rapid bone growth during adolescence requires calcium for strong, healthy bones and teeth'},
  ]},
  {title:'🌀 True or False',desc:"Say TRUE or FALSE for each statement, then reveal the answer!",type:'tf',items:[
    {s:'The menstrual cycle typically lasts 28–30 days.',ans:true},
    {s:'Oestrogen is the primary hormone in boys.',ans:false,exp:'Testosterone is the primary male hormone; oestrogen is the primary female hormone.'},
    {s:'Secondary sexual characteristics are directly involved in reproduction.',ans:false,exp:'Secondary characteristics (voice, hair, breast) are NOT directly linked to reproduction. That is primary characteristics.'},
    {s:'Endorphins released during exercise help improve mood.',ans:true},
    {s:'Girls are born with all the eggs they will ever have.',ans:true},
    {s:'Acne affects only a small percentage of teenagers.',ans:false,exp:'About 85% of teenagers experience acne during puberty.'},
  ]},
  {title:"🔬 HOTS: Think Deeper!",desc:"Higher Order Thinking questions. Think, then reveal the model answer.",type:'reveal',items:[
    {q:"Why is adolescence called a 'period of transition'?",ans:"It's a transition because the individual is no longer a child but not yet a full adult. Biologically, the body shifts from growth to reproductive maturity. Mentally, it is a time of intellectual development and emotional independence, with the brain and hormones still calibrating."},
    {q:"Explain why a balanced diet is especially critical during adolescence.",ans:"Adolescence is the second fastest growth phase after infancy. The body needs proteins for muscle building, calcium for bone lengthening, and iron for blood formation. Junk food provides 'empty calories' (energy without nutrients) which cannot support this structural development."},
    {q:"If a girl experiences irregular periods, what could be some possible reasons?",ans:"Stress and anxiety, poor nutrition (especially iron/protein deficiency), intense exercise, hormonal imbalance, illness, or the cycle not yet establishing itself in early adolescence. Medical advice should be sought if irregularity persists."},
  ]},
];

function buildActivities(){
  const grid=document.getElementById('activities-grid');
  if(grid.dataset.built)return;
  grid.dataset.built='1';
  activities.forEach((act,ai)=>{
    const card=document.createElement('div');card.className='activity-card';
    card.innerHTML=`<div class="activity-title">${act.title}</div><div class="activity-desc">${act.desc}</div><button class="act-btn" onclick="toggleActivity(${ai})">▶ Start Activity</button><div class="act-area" id="act-${ai}"></div>`;
    grid.appendChild(card);
    buildActivityContent(act,ai);
  });
}
function toggleActivity(ai){
  const area=document.getElementById('act-'+ai);
  const isOpen=area.classList.contains('show');
  document.querySelectorAll('.act-area').forEach(a=>a.classList.remove('show'));
  if(!isOpen){area.classList.add('show');trackActivity()}
}
function buildActivityContent(act,ai){
  const area=document.getElementById('act-'+ai);
  if(act.type==='fill'){
    let html='';
    act.questions.forEach((q,qi)=>{
      html+=`<p style="margin-bottom:8px;font-size:0.88rem"><strong>${qi+1}.</strong> ${q.q.replace('____',`<input class="fill-blank" id="fb-${ai}-${qi}" placeholder="type here">`)}</p>`;
    });
    html+=`<button class="act-btn" style="margin-top:8px" onclick="checkFill(${ai})">Check Answers</button><div id="fb-fb-${ai}" class="act-feedback" style="margin-top:8px;display:none"></div>`;
    area.innerHTML=html;
  }else if(act.type==='match'){
    const shuffled=[...act.pairs.map(p=>p[1])].sort(()=>Math.random()-0.5);
    let html='<div style="font-size:0.85rem">';
    act.pairs.forEach((p,i)=>{
      html+=`<div class="match-item"><strong>${p[0]}</strong> → <select id="ms-${ai}-${i}"><option value="">Select...</option>${shuffled.map(s=>`<option value="${s}">${s}</option>`).join('')}</select></div>`;
    });
    html+=`</div><button class="act-btn" style="margin-top:8px" onclick="checkMatch(${ai})">Check</button><div id="ms-fb-${ai}" class="act-feedback" style="display:none"></div>`;
    area.innerHTML=html;
  }else if(act.type==='mythfact'){
    let html='';
    act.items.forEach((item,i)=>{
      html+=`<div style="background:var(--card);border-radius:10px;padding:10px;margin-bottom:8px;border:1px solid var(--border)">
        <p style="font-size:0.88rem;margin-bottom:8px">${item.s}</p>
        <div style="display:flex;gap:8px">
          <button class="act-btn" style="background:linear-gradient(135deg,#EF4444,#F87171)" onclick="checkMF(this,${ai},${i},'myth')">🚫 Myth</button>
          <button class="act-btn" style="background:linear-gradient(135deg,#059669,#10B981)" onclick="checkMF(this,${ai},${i},'fact')">✅ Fact</button>
        </div>
        <div id="mf-${ai}-${i}" class="act-feedback" style="display:none"></div>
      </div>`;
    });
    area.innerHTML=html;
  }else if(act.type==='reveal'||act.type==='tf'){
    let html='';
    act.items.forEach((item,i)=>{
      if(act.type==='reveal'){
        html+=`<div style="background:var(--card);border-radius:10px;padding:12px;margin-bottom:8px;border:1px solid var(--border)">
          <p style="font-size:0.88rem;font-weight:600;margin-bottom:8px">${item.q}</p>
          <button class="show-sol-btn" onclick="toggleSol('sol-${ai}-${i}')">💡 Show Answer</button>
          <div class="solution-box" id="sol-${ai}-${i}">${item.ans}</div>
        </div>`;
      }else{
        html+=`<div style="background:var(--card);border-radius:10px;padding:10px;margin-bottom:8px;border:1px solid var(--border)">
          <p style="font-size:0.88rem;margin-bottom:8px">${item.s}</p>
          <div style="display:flex;gap:8px">
            <button class="act-btn" style="background:linear-gradient(135deg,#059669,#10B981)" onclick="checkTF(this,${ai},${i},true)">✅ True</button>
            <button class="act-btn" style="background:linear-gradient(135deg,#EF4444,#F87171)" onclick="checkTF(this,${ai},${i},false)">❌ False</button>
          </div>
          <div id="tf-${ai}-${i}" class="act-feedback" style="display:none"></div>
        </div>`;
      }
    });
    area.innerHTML=html;
  }
}
function shuffleFlashcards(){
  const grid=document.getElementById('flashcard-grid');
  if(!grid)return;
  const cards=[...grid.querySelectorAll('.fc-wc')];
  for(let i=cards.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));grid.appendChild(cards[j]);}
  showToast('🔀 Cards shuffled!');
}
function toggleSol(id){document.getElementById(id).classList.toggle('show')}
function checkFill(ai){
  const act=activities[ai];let score=0;let fb='';
  act.questions.forEach((q,qi)=>{
    const val=(document.getElementById(`fb-${ai}-${qi}`).value||'').trim().toLowerCase();
    const correct=val===q.ans.toLowerCase()||val.includes(q.ans.toLowerCase());
    if(correct)score++;
    fb+=`<div style="font-size:0.82rem;margin-bottom:4px">${correct?'✅':'❌'} Q${qi+1}: <strong>${q.ans}</strong></div>`;
  });
  const el=document.getElementById(`fb-fb-${ai}`);
  el.style.display='block';el.className=`act-feedback ${score===act.questions.length?'correct':'wrong'}`;
  el.innerHTML=`Score: ${score}/${act.questions.length}<br>${fb}`;
  trackQ('Activities',score===act.questions.length);
}
function checkMatch(ai){
  const act=activities[ai];let score=0;
  act.pairs.forEach((p,i)=>{
    const val=document.getElementById(`ms-${ai}-${i}`).value;
    if(val===p[1])score++;
  });
  const el=document.getElementById(`ms-fb-${ai}`);
  el.style.display='block';el.className=`act-feedback ${score===act.pairs.length?'correct':'wrong'}`;
  el.textContent=`Score: ${score}/${act.pairs.length}. ${score===act.pairs.length?'Perfect match! 🎉':'Check the correct answers above.'}`;
  trackQ('Activities',score===act.pairs.length);
}
function checkMF(btn,ai,i,choice){
  const item=activities[ai].items[i];
  const correct=choice===item.ans;
  btn.closest('div').querySelectorAll('.act-btn').forEach(b=>b.disabled=true);
  const el=document.getElementById(`mf-${ai}-${i}`);
  el.style.display='block';el.className='act-feedback '+(correct?'correct':'wrong');
  el.textContent=(correct?'✅ Correct! ':'❌ That\'s a '+(item.ans==='myth'?'MYTH':'FACT')+'! ')+(item.exp||'');
  trackQ('Activities',correct);
}
function checkTF(btn,ai,i,choice){
  const item=activities[ai].items[i];
  const correct=choice===item.ans;
  btn.closest('div').querySelectorAll('.act-btn').forEach(b=>b.disabled=true);
  const el=document.getElementById(`tf-${ai}-${i}`);
  el.style.display='block';el.className='act-feedback '+(correct?'correct':'wrong');
  el.textContent=(correct?'✅ Correct! ':'❌ The answer is '+(item.ans?'TRUE':'FALSE')+'. ')+(item.exp||'');
  trackQ('Activities',correct);
}

// ======================== REPORT CARD ========================
function updateReport(){
  const p=progress;
  const total=p.questions.total,correct=p.questions.correct,wrong=total-correct;
  const pct=total>0?Math.round(correct/total*100):0;
  document.getElementById('stat-total').textContent=total;
  document.getElementById('stat-correct').textContent=correct;
  document.getElementById('stat-wrong').textContent=wrong;
  document.getElementById('stat-pct').textContent=pct+'%';
  document.getElementById('stat-sec').textContent=p.sectionsVisited.size;
  document.getElementById('stat-act').textContent=p.activitiesDone;
  const grade=pct>=90?'A+':pct>=80?'A':pct>=70?'B+':pct>=60?'B':'C';
  const gb=document.getElementById('grade-badge');
  gb.textContent=grade;
  gb.style.background=pct>=80?'rgba(5,150,105,0.35)':pct>=60?'rgba(245,158,11,0.35)':'rgba(239,68,68,0.35)';
  const bars=document.getElementById('topic-bars');
  bars.innerHTML='';
  const topicNames={s1:'Adolescence & Puberty',s2:'Female Repro. System',s3:'Emotional & Behavioural',s4:'Nutrition & Hygiene',s5:'Social Life & Safety',Masterclass:'Masterclass Quiz',Olympiad:'Olympiad Express',Activities:'Activities',Flashcards:'Flashcards'};
  const strong=[],weak=[];
  Object.entries(p.questions.byTopic).forEach(([topic,data])=>{
    const tp=Math.round(data.correct/data.total*100);
    const name=topicNames[topic]||topic;
    bars.innerHTML+=`<div class="topic-bar"><div class="topic-label"><span>${name}</span><span>${data.correct}/${data.total} (${tp}%)</span></div><div class="bar-bg"><div class="bar-fill" style="width:${tp}%"></div></div></div>`;
    if(tp>=70)strong.push(name);else weak.push(name);
  });
  document.getElementById('strong-tags').innerHTML=strong.map(t=>`<span class="topic-tag tag-strong">✅ ${t}</span>`).join('')||'<span style="color:var(--text-muted);font-size:0.85rem">Complete more activities to see your strengths!</span>';
  document.getElementById('weak-tags').innerHTML=weak.map(t=>`<span class="topic-tag tag-weak">📚 ${t}</span>`).join('')||'<span style="color:var(--text-muted);font-size:0.85rem">Great job! No weak areas yet!</span>';
  const rec=pct>=85?'Excellent work! You have mastered most of the chapter. Challenge yourself with the Olympiad Express!':pct>=65?'Good progress! Revisit the topics marked for practice and try the quizzes again.':'You\'re on your journey! Go through the Read Chapter section and attempt the Masterclass Quiz. You\'ve got this!';
  document.getElementById('teacher-recommendation').innerHTML=`<strong>👨‍🏫 Teacher says:</strong> ${rec}`;
}
function resetProgress(){
  progress.questions={total:0,correct:0,byTopic:{}};
  progress.sectionsVisited=new Set();
  progress.activitiesDone=0;
  updateReport();showToast('Progress reset!');
}

// ======================== AI CHAT (ASK DOUBT) ========================
let chHistory=[];
let fabHistory=[];

const SYSTEM_PROMPT=`You are an enthusiastic and knowledgeable Biology teacher for Class 7 students in India. Your specialty is the chapter "Adolescence: A Stage of Growth and Change." 

You explain concepts clearly, use simple examples, and relate to everyday experiences. When explaining, you:
- Use simple language appropriate for 12-14 year olds
- Relate to Indian context and examples where possible  
- Explain terms like menarche, menopause, menstrual cycle, hormones, puberty etc. clearly and sensitively
- Address myths about menstruation and puberty scientifically
- Encourage healthy habits and positive body image
- Cover all subtopics: Introduction, Physical Changes, Emotional & Behavioural Changes, Female Reproductive Health, and Healthy Adolescence

Keep responses concise (under 200 words) unless a detailed explanation is truly needed. Be warm, supportive, and scientific.`;

async function callClaudeAPI(history,system){
  try{
    const messages=history.map(h=>({role:h.role,content:h.content}));
    const response=await fetch('https://api.anthropic.com/v1/messages',{
      method:'POST',
      headers:{'Content-Type':'application/json'},
      body:JSON.stringify({
        model:'claude-sonnet-4-20250514',
        max_tokens:1000,
        system:system,
        messages:messages
      })
    });
    const data=await response.json();
    return data.content?.[0]?.text||'Sorry, I could not process that.';
  }catch(e){
    return 'Connection error. Please try again in a moment.';
  }
}

function addMsg(containerId,text,role){
  const msgs=document.getElementById(containerId);
  const div=document.createElement('div');
  div.className='msg '+role;
  div.innerHTML=text.replace(/\*\*(.*?)\*\*/g,'<strong>$1</strong>').replace(/\*(.*?)\*/g,'<em>$1</em>').replace(/\n/g,'<br>');
  msgs.appendChild(div);
  msgs.scrollTop=msgs.scrollHeight;
}

async function sendMsg(override){
  const inp=document.getElementById('ch-input');
  const text=override||inp.value.trim();
  if(!text)return;
  inp.value='';
  addMsg('ch-msgs',text,'user');
  chHistory.push({role:'user',content:text});
  document.getElementById('ch-typing').style.display='block';
  const reply=await callClaudeAPI(chHistory,SYSTEM_PROMPT);
  document.getElementById('ch-typing').style.display='none';
  chHistory.push({role:'assistant',content:reply});
  addMsg('ch-msgs',reply,'bot');
}

async function sendFabMsg(override){
  const inp=document.getElementById('fab-input');
  const text=override||inp.value.trim();
  if(!text)return;
  inp.value='';
  addMsg('fab-msgs',text,'user');
  fabHistory.push({role:'user',content:text});
  document.getElementById('fab-typing').style.display='block';
  const reply=await callClaudeAPI(fabHistory,'You are a helpful Class 7 Biology tutor. Answer concisely and clearly in under 150 words.');
  document.getElementById('fab-typing').style.display='none';
  fabHistory.push({role:'assistant',content:reply});
  addMsg('fab-msgs',reply,'bot');
}

function switchGameTab(n){
  document.querySelectorAll('.games-tab-btn').forEach((b,i)=>{
    const active = i+1 === n;
    if(active){
      b.style.background = n===1
        ? 'linear-gradient(135deg,#7B3FB5,#C25B7A)'
        : 'linear-gradient(135deg,#2E7D32,#66BB6A)';
      b.style.color='#fff';
      b.style.border='2px solid transparent';
      b.style.boxShadow = n===1
        ? '0 4px 16px rgba(123,63,181,0.30)'
        : '0 4px 16px rgba(46,125,50,0.30)';
    } else {
      b.style.background='rgba(0,0,0,0.04)';
      b.style.color='#666';
      b.style.border='2px solid rgba(0,0,0,0.12)';
      b.style.boxShadow='none';
    }
  });
  document.querySelectorAll('.game-panel').forEach((p,i)=>{
    p.style.display = i+1===n ? 'block' : 'none';
  });
}

let fabOpen=false;
function toggleFab(){
  fabOpen=!fabOpen;
  document.getElementById('fab-panel').classList.toggle('show',fabOpen);
}

function startMic(targetId){
  if(!('webkitSpeechRecognition' in window||'SpeechRecognition' in window)){showToast('Voice input not supported.');return}
  const SR=window.SpeechRecognition||window.webkitSpeechRecognition;
  const rec=new SR();rec.lang='en-IN';rec.interimResults=false;rec.continuous=false;
  rec.onresult=function(e){document.getElementById(targetId).value=e.results[0][0].transcript};
  rec.start();showToast('🎤 Listening...');
}


// ======================== GLOBAL PAGE-WIDE AMBIENT ANIMATION ========================
(function(){
  const canvas = document.getElementById('globalCanvas');
  if(!canvas) return;
  const ctx = canvas.getContext('2d');
  let W, H;
  function resize(){ W = canvas.width = window.innerWidth; H = canvas.height = document.body.scrollHeight; }
  resize();
  window.addEventListener('resize', resize);
  window.addEventListener('scroll', resize);

  // Bio-themed floating icons
  const iconPool = ['🧬','🫀','🧠','🔬','💊','🩸','🌿','⚗️','🦠','🔭','💡','🧪','🌱','⚡','🫁','🩺'];
  const orbs = [];
  for(let i=0;i<22;i++){
    orbs.push({
      x: Math.random()*1600, y: Math.random()*3000,
      icon: iconPool[Math.floor(Math.random()*iconPool.length)],
      size: 14 + Math.random()*22,
      vx: (Math.random()-0.5)*0.22,
      vy: -0.12 - Math.random()*0.18,
      opacity: 0.04 + Math.random()*0.09,
      phase: Math.random()*Math.PI*2,
      speed: 0.008 + Math.random()*0.012,
      driftAmp: 20 + Math.random()*40
    });
  }

  // Glowing gradient blobs
  const blobs = [
    {xf:0.12,yf:0.08,r:320,c0:'rgba(91,165,140,0.055)',speed:0.0006,phase:0},
    {xf:0.88,yf:0.20,r:280,c0:'rgba(194,91,122,0.045)',speed:0.0008,phase:1.2},
    {xf:0.50,yf:0.45,r:360,c0:'rgba(139,107,181,0.040)',speed:0.0005,phase:2.4},
    {xf:0.15,yf:0.70,r:260,c0:'rgba(200,168,58,0.040)',speed:0.0009,phase:0.8},
    {xf:0.80,yf:0.85,r:300,c0:'rgba(74,139,181,0.050)',speed:0.0007,phase:1.9},
  ];

  // Thin animated connection lines (like neural network)
  const nodes = [];
  for(let i=0;i<28;i++){
    nodes.push({
      xf: Math.random(), yf: Math.random(),
      vxf: (Math.random()-0.5)*0.00012,
      vyf: (Math.random()-0.5)*0.00010,
    });
  }

  let t = 0;
  function draw(){
    resize(); // keep canvas sized to page
    ctx.clearRect(0,0,W,H);

    // ── Drifting gradient blobs ──
    blobs.forEach(b=>{
      const bx = b.xf*W + Math.sin(t*b.speed+b.phase)*80;
      const by = b.yf*H + Math.cos(t*b.speed*0.7+b.phase)*60;
      const grad = ctx.createRadialGradient(bx,by,0,bx,by,b.r);
      grad.addColorStop(0, b.c0);
      grad.addColorStop(1,'rgba(0,0,0,0)');
      ctx.beginPath();ctx.arc(bx,by,b.r,0,Math.PI*2);
      ctx.fillStyle=grad;ctx.fill();
    });

    // ── Neural-network-style node connections ──
    nodes.forEach(n=>{
      n.xf += n.vxf; n.yf += n.vyf;
      if(n.xf<0||n.xf>1) n.vxf*=-1;
      if(n.yf<0||n.yf>1) n.vyf*=-1;
    });
    ctx.lineWidth=0.7;
    nodes.forEach((n,i)=>{
      nodes.forEach((m,j)=>{
        if(j<=i) return;
        const dx=(m.xf-n.xf)*W, dy=(m.yf-n.yf)*H;
        const dist=Math.sqrt(dx*dx+dy*dy);
        if(dist<W*0.18){
          const alpha=0.055*(1-dist/(W*0.18));
          ctx.strokeStyle=`rgba(42,107,138,${alpha})`;
          ctx.beginPath();ctx.moveTo(n.xf*W,n.yf*H);ctx.lineTo(m.xf*W,m.yf*H);ctx.stroke();
        }
      });
    });

    // ── Floating bio icons ──
    orbs.forEach(o=>{
      o.x += o.vx + Math.sin(t*o.speed+o.phase)*0.15;
      o.y += o.vy;
      o.phase += o.speed;
      if(o.y < -50){ o.y = H+30; o.x=Math.random()*W; }
      if(o.x<-40||o.x>W+40){ o.x=Math.random()*W; }
      const pulse = o.opacity*(0.75+Math.sin(t*0.03+o.phase)*0.25);
      ctx.save();
      ctx.globalAlpha = pulse;
      ctx.font = `${o.size}px serif`;
      ctx.textAlign='center';ctx.textBaseline='middle';
      ctx.fillText(o.icon, o.x, o.y);
      ctx.restore();
    });

    t++;
    requestAnimationFrame(draw);
  }
  draw();
})();

// ======================== INIT ========================
trackSection('s1');

// ---- Hero click-burst particles ----
(function(){
  const hero=document.querySelector('.hero');
  if(!hero)return;
  const colors=['#5BA58C','#C25B7A','#E86B50','#8B6BB5','#C8A83A','#4A8BB5'];
  hero.addEventListener('click',function(e){
    const rect=hero.getBoundingClientRect();
    const ox=e.clientX-rect.left, oy=e.clientY-rect.top;
    for(let i=0;i<14;i++){
      const p=document.createElement('span');
      const angle=(i/14)*Math.PI*2;
      const dist=40+Math.random()*60;
      const size=4+Math.random()*7;
      const c=colors[Math.floor(Math.random()*colors.length)];
      p.style.cssText=`position:absolute;left:${ox}px;top:${oy}px;width:${size}px;height:${size}px;
        border-radius:50%;background:${c};pointer-events:none;z-index:10;
        transform:translate(-50%,-50%);
        transition:transform 0.6s cubic-bezier(0.2,0.8,0.4,1),opacity 0.6s;`;
      hero.appendChild(p);
      requestAnimationFrame(()=>{
        p.style.transform=`translate(calc(-50% + ${Math.cos(angle)*dist}px), calc(-50% + ${Math.sin(angle)*dist}px))`;
        p.style.opacity='0';
      });
      setTimeout(()=>p.remove(),650);
    }
  });
})();

// ---- Hero content soft parallax on mouse ----
(function(){
  const hero=document.querySelector('.hero');
  const content=document.querySelector('.hero-content');
  if(!hero||!content)return;
  hero.addEventListener('mousemove',function(e){
    const rect=hero.getBoundingClientRect();
    const dx=(e.clientX-rect.left)/rect.width-0.5;
    const dy=(e.clientY-rect.top)/rect.height-0.5;
    content.style.transform=`translate(${dx*10}px,${dy*6}px)`;
  });
  hero.addEventListener('mouseleave',()=>{content.style.transform='';});
})();

// ---- Entrance animation for menu cards ----
(function(){
  document.querySelectorAll('.menu-card').forEach((card,i)=>{
    card.style.opacity='0';
    card.style.transform='translateY(24px)';
    setTimeout(()=>{
      card.style.transition='opacity 0.45s ease, transform 0.45s cubic-bezier(0.23,1,0.32,1)';
      card.style.opacity='1';card.style.transform='translateY(0)';
    },80+i*60);
  });
})();
</script>
</body>
</html>
