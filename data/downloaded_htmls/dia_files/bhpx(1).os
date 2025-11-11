
try {
    var grv_queryString_4185 = window.location.search;
    var grv_urlParams_4185 = new URLSearchParams(grv_queryString_4185);
    var grv_sandbox = grv_urlParams_4185.get('grvsandbox') || null;
    if (!window.grv_beenhere && grv_sandbox) {
        window.grv_beenhere = true;
        const grv_IdFormatInURL = String(grv_sandbox).split("-")[1];
        let grvAdsConfig = [],
            grvAdTagVersion = 300,
            fs = {
                init: (ad) => {
                    //console.log(`🥳 The init function is working for ${ad.id}!`);
                }
            };
        if (grv_IdFormatInURL == "236") {
            grvAdsConfig.push({
                format: grv_IdFormatInURL,
                shop: 12,
                client: 4185,
                version: grvAdTagVersion,
                floating: {
                    enabled: false,
                    top: null,
                    right: null,
                    bottom: null,
                    left: null
                },
                takeover: false,
                qs: ['#gallery-layout-container', 0], // [position, index]
                styles: [['boxSizing', 'border-box'], ['width', '100%'], ['margin', '11px 11px 0px'], ['height', '410px']],
                mq: '@media (max-width: 639px) { #gm { height: 460px !important; }} @media (min-width: 640px) and (max-width: 1025px) { #gm { height: 460px !important; }} @media (min-width: 1026px) { #gm { height: 410px !important;}}',
                filter: null,
                width: null,
                height: null,
                frequency: null,
                interval: null,
                info: null,
                fs: fs,
                currentPlaceHolder: null,
                passback: null,
                previewSession: false,
                viewabilityThreshold: 0.3,
                closedloopActivation: false,
                urlParams: new URLSearchParams(window.location.search)
            });
        }
        if (grv_IdFormatInURL == "235") {
            grvAdsConfig.push({
                format: grv_IdFormatInURL,
                shop: 12,
                client: 4185,
                version: grvAdTagVersion,
                floating: {
                    enabled: false,
                    top: null,
                    right: null,
                    bottom: null,
                    left: null
                },
                takeover: false,
                qs: ['#gallery-layout-container', 0], // [position, index]
                styles: [["boxSizing", "border-box"], ['margin', '11px 0px 0px 0px'], ['height', '442px'], ['width', '50%']],
                mq: '@media (max-width: 639px) { #gm { width: 100%; }} @media (min-width: 640px) and (max-width: 1023px) { #gm { width: 66.66% }} @media (min-width: 1024px) { #gm { width: 50% }}',
                filter: null,
                width: null,
                height: null,
                frequency: null,
                interval: null,
                info: null,
                fs: fs,
                currentPlaceHolder: null,
                passback: null,
                previewSession: false,
                viewabilityThreshold: 0.3,
                closedloopActivation: false,
                urlParams: new URLSearchParams(window.location.search)
            });
        }
        document.addEventListener('grvScriptLoaded', function () {
            if (typeof grvCreateRetailMediaAd === "function") {
                grvCreateRetailMediaAd(grvAdsConfig);
            }
        });
        if (grvAdsConfig.length > 0) {
            let grvTesting = new URLSearchParams(window.location.search).has('grvtesting') && new URLSearchParams(window.location.search).get('grvtesting') === '1';
            if (grvTesting) {
                window.grvLogging = true;
                let grv_rm_tag = document.createElement('script');
                grv_rm_tag.src = 'https://static-banners.groovinads.com/grv/client.js?r=' + Math.round((new Date()).getTime());
                grv_rm_tag.defer = true;
                grv_rm_tag.onload = function () {
                    document.dispatchEvent(new Event('grvScriptLoaded'));
                };
                document.head.appendChild(grv_rm_tag);
            } else {
                window.grvLogging = new URLSearchParams(window.location.search).has('grvlogging') && new URLSearchParams(window.location.search).get('grvlogging') === '1';
                window.grvCreateRetailMediaAd=e=>{const t=!!window.grvLogging,o={},r=300,i=[],n=(e,o,r)=>{if(t){const t=`GRV ::: ${Math.round((new Date).getTime())} ${r?"::: ERROR! ":""}::: ${e} --\x3e`;"number"==typeof o||"boolean"==typeof o||"string"==typeof o?console.log(t,o):(console.log(t),console.log(o))}};n("ℹ️ creativeVersion",r),n("🚧 Feature not ready yet","Takeover mode",!1),n("🚧 Feature not ready yet","Function: engageScreen",!1),n("🚧 Feature not ready yet","Date support in info",!1),n("🚧 Feature not ready yet","Passback handling",!1),n("ℹ️ Placement list",e);var a=e=>{if(e){const t=new Image(1,1);t.src=e,t.style.display="none",document.head.appendChild(t)}};!e||"array"!=typeof e&&"object"!=typeof e||e.forEach((e=>{n("ℹ️ Placement data",e);const l=String((new Date).getTime())+String(Math.random()).replace(/^0\./,"").replace(/\./g,"");e.format=e.hasOwnProperty("format")?e.format:void 0,e.shop=e.hasOwnProperty("shop")?e.shop:void 0,e.client=e.hasOwnProperty("client")?e.client:void 0,e.version=e.hasOwnProperty("version")?e.version:void 0,e.floating=e.hasOwnProperty("floating")?e.floating:void 0,e.takeover=e.hasOwnProperty("takeover")?e.takeover:void 0,e.qs=e.hasOwnProperty("qs")?e.qs:void 0,e.styles=e.hasOwnProperty("styles")?e.styles:void 0,e.mediaQuery=e.hasOwnProperty("mediaQuery")?e.mediaQuery:void 0,e.filter=e.hasOwnProperty("filter")?e.filter:void 0,e.width=e.hasOwnProperty("width")?e.width:void 0,e.height=e.hasOwnProperty("height")?e.height:void 0,e.frequency=e.hasOwnProperty("frequency")?e.frequency:void 0,e.interval=e.hasOwnProperty("interval")?e.interval:void 0,e.info=e.hasOwnProperty("info")?e.info:void 0,e.fs=e.hasOwnProperty("fs")?e.fs:void 0,e.currentPlaceHolder=e.hasOwnProperty("currentPlaceHolder")?e.currentPlaceHolder:void 0,e.passback=e.hasOwnProperty("passback")?e.passback:void 0,e.previewSession=e.hasOwnProperty("previewSession")?e.previewSession:void 0,e.viewabilityThreshold=e.hasOwnProperty("viewabilityThreshold")?e.viewabilityThreshold:void 0,e.closedloopActivation=e.hasOwnProperty("closedloopActivation")?e.closedloopActivation:void 0;const s={campaign:null,dataSource:null};if(e.urlParams&&Array.from(e.urlParams).length>0){if(e.urlParams.has("grvpreview"))try{let t=(e=>{try{let t=decodeURIComponent(e),o=atob(t);return JSON.parse(o)}catch(e){n("❌ Error in previewDecoded function",e,!0)}})(e.urlParams.get("grvpreview"));s.campaign=t.IdCampaign,s.dataSource=t.IdDataSource,e.shop=t.IdShop,e.format=t.IdFormat,e.frequency=null,e.interval=null,e.filter=null,e.closedloopActivation=null,n("💭 Preview configuration routine",s,!1)}catch(e){n("❌ Error preview configuration routine",e,!0)}e.urlParams.forEach(((t,o)=>{o.startsWith("grv_")&&e.hasOwnProperty(o.slice(4))&&(o=o.slice(4),""!==t&&(isNaN(t)||(t=Number(t)),e[o]=t,n(`💭 Parametric intervention for property ${o}`,t,!1),n("ℹ️ Placement intervened",e,!1)))}))}Number.isFinite(Number(e.version))?Number(e.version)<r&&(e.version=r):e.version=r;const{format:c,shop:d,client:p,version:u,floating:m,takeover:f,qs:h,styles:v,mediaQuery:y,filter:g,width:w,height:b,frequency:k,interval:O,info:P,fs:S,currentPlaceHolder:I,passback:$,previewSession:C,viewabilityThreshold:T,closedloopActivation:R,urlParams:N}=e,E=document.querySelector(h[0]),D=parseInt(h[1]);let A="undefined"!=typeof OSClickTracker&&""!==OSClickTracker&&"%%CLICK_URL_UNESC%%"!==OSClickTracker?OSClickTracker:null,q=null,x=null,F=null,L=null;if(R){if(N){let e=N.get("utm_source")||null;e&&e.includes("groovin")&&((e,t,o)=>{const r={value:t,expiry:(new Date).getTime()+24*o*60*60*1e3};localStorage.setItem(e,JSON.stringify(r))})("grvClosedLoopValues",window.location.search.substring(1),30)}q=(e=>{const t=localStorage.getItem(e);if(!t)return null;const o=JSON.parse(t);return(new Date).getTime()>o.expiry?(localStorage.removeItem(e),null):o.value})("grvClosedLoopValues"),n("💭 Closed loop activation detected and handled.",q,!1)}if(g?.type&&g?.context){const{type:t,context:o}=e.filter;"upselling"===t?F=o:"skuToCompete"===t?L=o:"keywords"===t&&(x=o),n("💭 Filters detected",g,!1)}const _=new Date,Q=_.toDateString(),U=_.getTime(),J=`grvStoredControl${c}`,M=localStorage.getItem(J);let H={date:"",count:0,lastDisplayTime:0},V=!1,z=!1;if(M&&(H=JSON.parse(M)),k&&!isNaN(k)?H.date!==Q?(H.date=Q,H.count=1,V=!0):H.count<k&&(H.count++,V=!0):V=!0,O&&!isNaN(O)){const e=(U-H.lastDisplayTime)/6e4;H.date!==Q?(H.date=Q,H.lastDisplayTime=U,z=!0):e>=O&&(H.lastDisplayTime=U,z=!0)}else z=!0;if(d&&p&&c&&E&&V&&z){const e=`https://ads01.groovinads.com/grv/shop.os?${t?"nocache=1&r="+Math.round((new Date).getTime())+"&":""}${s.campaign&&s.dataSource?"NOLOG=1&IdCampaign="+s.campaign+"&IdDataSource="+s.dataSource+"&":""}IdShop=${d}&IdClient=${p}&IdFormat=${c}${A?"&clicktrack="+encodeURIComponent(A):""}${x?"&keywords="+encodeURIComponent(x):""}${L?"&skutocompete="+encodeURIComponent(L):""}${F?"&recomend="+encodeURIComponent(F):""}${q?"&closedloop="+encodeURIComponent(q):""}`;n("ℹ️ Endpoint",e,!1);const r=`gm_${p}_${c}_${l}`;((e,t,o,r=5e3)=>{const i=document.createElement("script");let n=!1;const a=setTimeout((()=>{n||(n=!0,o?.(`Loading timeout for script ${e}`),i.remove())}),r);i.onload=()=>{n||(n=!0,clearTimeout(a),t?.())},i.onerror=()=>{n||(n=!0,clearTimeout(a),o?.(`Loading ERROR for script ${e}`),i.remove())},i.src=e,document.head.appendChild(i)})(e,(()=>{n("✅ Ad loaded",window.placementConfig.format,!1),f||((e,t,r,a,l,s,c,d,p,u,m,f)=>{if(!t.enabled)return n(`🤷🏻‍♂️ No ads or passback found for the placement id ${e}.`,t,fasle),null;if(!(t.passback||t.ad&&t.offers))return n(`❌ There is something wrong in data for placement id ${e}.`,t,!0),null;const h=t.offers.rs_offers,v=h.offer[0],y={viewable:v.viewable||null,start:v.start||null,midpoint:v.midpoint||null,thirdQuartile:v.thirdQuartile||null,close:v.close||null,complete:v.complete||null,activate:v.activate||null,like:v.like||null,dislike:v.dislike||null},g=document.createElement("iframe"),w={id:e,scrolling:"no",marginwidth:0,marginheight:0,frameborder:0,allowfullscreen:!0,...r&&{width:r},...a&&{height:a}};for(const[e,t]of Object.entries(w))g.setAttribute(e,t);if(l)for(const[e,t]of l)g.style[e]=t;if(s){s=s.replace(/\gm/g,e);const t=document.createElement("style");t.innerHTML=s,document.head.append(t)}c?.enabled&&(g.style.position="fixed",g.style.zIndex="10000",g.style.boxSizing="border-box",g.style.display="inline-block",g.style.top=c.top,g.style.right=c.right,g.style.bottom=c.bottom,g.style.left=c.left),((e,t,o)=>{const r=e.childNodes,i=r.length;o<0?o=0:o>i&&(o=i),0===o?e.prepend(t):o===i?e.appendChild(t):e.insertBefore(t,r[o])})(d,g,p);let b,k=t.ad;k=k.replace(/\/\/#offers#\/\//g,`var offers = ${JSON.stringify(h)};`),k=k.replace(/\/\/#version#\/\//g,m);try{b=JSON.stringify(u)}catch(e){n("❌ Error serializing info in createAd function",e,!0),b="null"}k=k.replace("//#window.name#//",`window.name='${e}'; window.info=${b};`);const O=g.contentWindow.document;O.open("text/html","replace"),O.write(k),O.close(),f&&(o[e]={iframe:g,onReady:f}),window.addEventListener("message",(t=>{const r=t.data;"IFRAME_READY"===r?.type&&o[r.id]&&!i.includes(e)&&(i.push(e),n(`✅ Ad ${r.id} ready to be rendered`,o[r.id].iframe,!1),o[r.id].onReady(o[r.id].iframe,y))}))})(r,window.placementConfig,w,b,v,y,m,E,D,P,u,((e,t)=>{n(`ℹ️ Ad in placement ${r}`,e,!1),n("🔗 Communication ready between ad and placement",!0,!1),localStorage.setItem(J,JSON.stringify(H)),n(`ℹ️ Pacing control data saved in ${J}`,localStorage.getItem(J),!1),S&&"function"==typeof S.init&&(S.init(e),n("ℹ️ Init function executed",S,!1));let o=!1;((e,r)=>{let i=!1,l=null;r=r||.3;new IntersectionObserver((s=>{s.forEach((s=>{const c=s.isIntersecting&&s.intersectionRatio>=r,d=(100*s.intersectionRatio).toFixed(2);c?i||(i=!0,l=setTimeout((()=>{o||(n(`👁️ It's viewable! Viewability of ${e.id}`,`${d}%`,!1),a(t.viewable),o=!0)}),1e3)):i&&(i=!1,l&&(clearTimeout(l),l=null))}))}),{threshold:r}).observe(e)})(e,T),window.addEventListener("message",(o=>{let r=o.data;if(r[1]===e.id)switch(n(`ℹ️ Request from ${e.id}`,r,!1),r[0]){case"closeAd":e.parentElement.removeChild(e),a(t.close);break;case"start":a(t.start);break;case"midpoint":a(t.midpoint);break;case"thirdQuartile":a(t.thirdQuartile);break;case"complete":a(t.complete);break;case"activate":a(t.activate);break;case"like":a(t.like);break;case"dislike":a(t.dislike)}}))}))}),(e=>{n("❌ Error loading the script",e,!0)}))}else n("❌ Missing required parameters or context",{shop:d,client:p,format:c,position:E,isFrequencyOK:V,isIntervalOK:z},!0)}))};
                document.dispatchEvent(new Event('grvScriptLoaded'));
            }
        }
    }
} catch (err) {
    console.log();
}

try{
    var grv_referer = window.location;
    grvimg1 = new Image();
       grvimg1.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?noredir=1&idc=4185&sku=174367&URL='+escape(grv_referer)+'';
}catch(err){
    console.log(err);
}
var grv_queryString = window.location.search;var grv_urlParams = new URLSearchParams(grv_queryString);var grv_source = grv_urlParams.get('utm_source');if(grv_source!='' && grv_source!=null){ grvfiregoalpx2 = new Image(); grvfiregoalpx2.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&noredir=1&src='+grv_source;}if(grv_source=='' || grv_source==null){ var grv_source = grv_urlParams.get('cmpid');if(grv_source!='' && grv_source!=null){ grvfiregoalpx2 = new Image(); grvfiregoalpx2.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&noredir=1&cmpid=1&src='+grv_source;}}var grv_clid = grv_urlParams.get('fbclid');if(grv_clid!='' && grv_clid!=null){ grvfiregoalpx2 = new Image(); grvfiregoalpx2.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&noredir=1&src=fbk&fbclid='+grv_clid;}var grv_clid = grv_urlParams.get('gclid');if(grv_clid!='' && grv_clid!=null){ grvfiregoalpx2 = new Image(); grvfiregoalpx2.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&noredir=1&src=googcl&fbclid='+grv_clid;}var grv_clid = grv_urlParams.get('dclid');if(grv_clid!='' && grv_clid!=null && grv_clid==''){ grvfiregoalpx2 = new Image(); grvfiregoalpx2.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&noredir=1&src=dbl&fbclid='+grv_clid;}
    try{var grvclid = grv_urlParams.get('grvclid');
    var grv_idadsitem = grv_urlParams.get('grv_iai');
    if(grvclid!='' & grvclid!=null & typeof grvclid!==undefined ){localStorage.setItem("grvclid",grvclid);}
    else if(localStorage.getItem("grvclid")==undefined || localStorage.getItem("grvclid")==null || localStorage.getItem("grvclid")=='' || !isNaN(localStorage.getItem("grvclid")) ){localStorage.setItem("grvclid","8ca8b43a0c3197c"); grvclid="8ca8b43a0c3197c";} else grvclid=localStorage.getItem("grvclid");}catch(err){}
    if(grv_idadsitem!='' & grv_idadsitem!=null & typeof grv_idadsitem!==undefined ){
    var grv_data = {
        value: grv_idadsitem,
        timestamp: Date.now()
    };
    localStorage.setItem("grv_idadsitem", JSON.stringify(grv_data));
    }
    try{
        var grv_clid_search = localStorage.getItem('grvclid');
        if(grv_clid_search && grv_clid_search !== 'null' && grv_clid_search !== 'undefined' && grv_clid_search !== '') {
            var grv_searchterm = grv_urlParams.get('s') || grv_urlParams.get('q') || grv_urlParams.get('_q') || '';
            if(grv_searchterm && grv_searchterm !== '') {
                var grv_search_img = new Image();
                grv_search_img.src = 'https://ads01.groovinads.com/grv/track/bhpx.os?idc=4185&fjs=0&noredir=1&st=' + encodeURIComponent(grv_searchterm) + '&grvclid=' + grv_clid_search;
            }
        }
    }catch(err){}
    if (typeof grvclidscp389 === 'undefined') var grvclidscp389 = document.createElement('script');
		grvclidscp389.setAttribute(
		'src',
		'https://ads01.groovinads.com//grv/track/bhpx.os?idc=4185&sku=174367&fgjs=1&idcategory=Perfumer%C3%ADa%2FCuidado%20Bucal%2FPastas%20de%20dientes&uid=undefined&match=1&grvclid='+escape(grvclid)
		);
		grvclidscp389.setAttribute('async', '');
		document.body.appendChild(grvclidscp389);