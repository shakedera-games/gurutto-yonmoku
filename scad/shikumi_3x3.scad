// ぐるっと四目：くるっと回してカチッ、引き上げるとレールが出るしくみ。3×3のお試し版。寸法はここだけで変える
// 座標：下ろした時、わくのまん中が x=y=0、起きる板の上の面が z=0。奥（取っ手）が＋y、手前（ちょうつがい）が−y。わくの部品だけは、うらの面が z=0
PART="kumi"; CASE=""; T=0; M=0; $fn=48;       // T＝板を起こした角度、M＝わくを回した角度
P=24; N=3; F=P*N/2;                   // ますの間、数、遊ぶ所の半分
B=3; KT=2.4; KH=8.6;                  // わくの床、かべの厚さ、かべの高さ
QD=6; QR=1.5; QH=3.6;                 // わくの角の柱（一辺・角の丸み・高さ）
AW=6.2; AL=12;                        // 床の穴（はば・長さ）
RW=5.4; RL=10.5; RM=1.2; DZ=.02;      // レール（はば・長さ・先のななめ）、板にのったわくのすき間（検査用）
DT=3; DR=39; G=7.4;                   // 起きる板の厚さ、半分の大きさ。下ろした時に、わくの底が板の上の面から何mm上か
YC=58; HZ=8.7; HR=4; HX=26; HW=14; HS=.4; HK=6;   // ちょうつがい：まん中からの遠さ、高さ、丸の半径、左右の場所、板のうでのはば、横のすき間、受けのはば
TL=12.6; TH=-2;                       // しっぽ（60度で土台に当たって止まる）の長さと、下の角の高さ
PT=2.1; PU=2.5;                       // とめ棒（フィラメントの切れ端）の穴：土台、板
UT=3; UG=.2; UX=44; UF=45; UB=70;     // 土台の厚さ、板とのすき間、左右、奥のふち、手前のふち
PD=8;                                 // わくをささえる柱4本の太さ
JR=6.8; JT=.9; JK=4.4; JP=[7.7,8.1];  // まん中の軸：うでの外の半径、うでの厚さ、芯の半径、出っぱりの先の半径（1＝かるい 2＝かたい）
WR=7.2;                               // わくのまん中の穴の半径
KM=4; BH=4.2; KS=23.6; KR=4; BR=1.5; BDS=[17,17.2,17.4];     // コマ
O=F+KT; ZU=-DT-UG;                    // わくの外の半分、土台の上の面
module kado(s,r)offset(r)square(s-2*r,center=true);
module naga(w,l,r=1)offset(r,$fn=8)square([w-2*r,l-2*r],center=true);
module narabi()for(i=[1:N-1],j=[0:N-1])translate([-F+i*P,-F+(j+.5)*P])children();
module ougi(r,a,b)intersection(){circle(r,$fn=96);polygon([[0,0],for(i=[0:12])let(q=a+(b-a)*i/12)2*r*[cos(q),sin(q)]]);}
// ---- わく。まん中の穴に、90度ごとのくぼみ（ななめ45度の向き）
module kubomi(d)for(a=[45:90:360])rotate(a)polygon([[WR-.4,-1.45-d],[8.1+d,-.3],[8.4+d,-.3],[8.4+d,.3],[8.1+d,.3],[WR-.4,1.45+d]]);
module yuka(d,e)difference(){kado(2*O,5);for(a=[0,90])rotate(a)narabi()naga(AW+d,AL+d);circle(WR+e,$fn=96);kubomi(e);}
module waku(){
  for(q=[[0,.2,1.2,.8],[.2,.4,.8,.6],[.4,.6,.4,.4],[.6,.8,0,.2],[.8,B-.2,0,0],[B-.2,B,.6,.3]])translate([0,0,q[0]])linear_extrude(q[1]-q[0]+(q[1]<B?.01:0))yuka(q[2],q[3]);
  translate([0,0,B-.01])linear_extrude(KH+.01)difference(){kado(2*O,5);kado(2*F,2);}
  translate([0,0,B-.01])linear_extrude(QH+.01)for(i=[1:N-1],j=[1:N-1])translate([-F+i*P,-F+j*P])kado(QD,QR,$fn=24);}
// ---- 起きる板。レール・ちょうつがいのうで・しっぽ・取っ手
module ude2d(){difference(){union(){circle(HR);polygon([[-1.5,-HZ-DT],[20,-HZ-DT],[20,-HZ],[7,-HZ],[HR,-HZ+3],[HR,0],[0,HR],[-2,HR],[-TL,2],[-TL,TH]]);}circle(d=PU,$fn=24);}}
module yz(x0,w)translate([x0,-YC,HZ])rotate([90,0,90])linear_extrude(w)children();
module ita(){h=DZ+B+QH-.2;
  translate([0,0,-DT])linear_extrude(DT)difference(){
    union(){kado(2*DR,5);translate([-17,30])offset(3)offset(-3)square([34,36]);translate([-HX-HW/2,-YC+9])square([2*HX+HW,20]);}
    for(x=[-1,0,1],y=[-1,0,1])translate([x*P,y*P])if(x==0&&y==0)naga(18.2,22,2);else kado(13.4,3,$fn=24);}
  translate([0,0,-.01])linear_extrude(h-RM+.01)narabi()naga(RW,RL);
  narabi()translate([0,0,h-RM-.001])linear_extrude(RM+.001,scale=[(RW-2*RM)/RW,(RL-2*RM)/RL])naga(RW,RL);
  for(s=[-1,1])yz(s*HX-HW/2,HW)ude2d();
  hull(){translate([0,60,-.01])linear_extrude(10.01)naga(28,6,2.5);translate([0,60,11.4])linear_extrude(.6)naga(26,4,1.9);}}
// ---- 土台。柱4本、ちょうつがいの受け、まん中の軸をさす穴
module uke2d()difference(){union(){hull(){circle(HR);translate([-8,ZU-HZ-.5])square([16,.5]);}}circle(d=PT,$fn=24);}
module sashi(d,z0,z1,r)translate([0,0,z0])linear_extrude(z1-z0)for(a=[0,180])rotate(a+JA)translate([0,-2.5-d])square([r+d,5+2*d]);
module dodai(){difference(){
    translate([0,0,ZU-UT])linear_extrude(UT)difference(){translate([-UX,-UB])offset(6)offset(-6)square([2*UX,UB+UF]);
      circle(8.6);for(p=[[-1,0],[1,0],[0,1]])translate(p*28)kado(22,4);translate([0,-29])kado(20,4);}
    sashi(.15,ZU-UT-1,ZU+1,11);sashi(.15,ZU-UT-1,ZU-UT+1.4,12.5);}
  for(x=[-P,P],y=[-P,P])translate([x,y,ZU-.01]){cylinder(d=PD,h=G-ZU-.59);translate([0,0,G-ZU-.6])cylinder(d1=PD,d2=PD-1.2,h=.61);cylinder(d1=PD+3,d2=PD,h=1.5);}
  for(s=[-1,1],k=[-1,1])yz(s*HX+k*(HW/2+HS+HK/2)-HK/2,HK)uke2d();}
// ---- まん中の軸。うで2本がばね。立てて刷る（うでは、層の線にそってしなる）
JB=121; JA=45-JB;                     // うでの先の場所、出っぱりをくぼみ（45度）に合わせる向き
module jiku2d(n,sage=0){circle(JK);for(a=[0,180])rotate(a+JA){ougi(JR,-14,10);
    difference(){ougi(JR-sage,-14,JB+8);circle(JR-JT-sage,$fn=96);}
    rotate(JB)polygon([[JR-.3-sage,-1.55],[JP[n-1]-sage,-(8.35-JP[n-1])],[JP[n-1]-sage,8.35-JP[n-1]],[JR-.3-sage,1.55]]);}}
module jiku(n,sage=0,z1=G+B-.4,tp=4){z0=ZU-UT;                   // z1＝頭の高さ、tp＝頭のななめの段（0.2mmずつ）
  translate([0,0,z0])linear_extrude(z1-.2*tp-z0+.01)jiku2d(n,sage);
  for(i=[0:tp-1])translate([0,0,z1-.2*tp+i*.2])linear_extrude(.2+(i<tp-1?.01:0))offset(delta=-.2*(i+1))jiku2d(n,sage);
  sashi(0,z0,ZU,11);sashi(0,z0,z0+1.2,12.5);
  }
module jiku_in(n)difference(){jiku(n);for(i=[1:n])translate([(i-(n+1)/2)*3,0,G+B-1])cylinder(d=1.6,h=3,$fn=16);}   // 点の数で見分ける
// 前の軸は、わくと まっすぐ かみ合う所が約1.2mmしかなく、はまらなかった。頭を上げ、ななめを1段にした（3＝床より0.2mm下、4＝床と同じ高さ。ばねは2と同じ）
JZ=[0,0,G+B-.2,G+B];
module jiku_t(k)difference(){jiku(2,0,JZ[k-1],1);for(i=[1:k])translate([(i-(k+1)/2)*2.2,0,G+B-1])cylinder(d=1.3,h=3,$fn=16);}
// 前の軸は、はまる時の勢いが強く、わくが飛んでコマがずれた。出っぱりを低く、なだらかにした（線1本＝いちばんやさしい、線2本＝少ししっかり）。うでの厚さは、出っぱりの所も同じ。頭は床より0.4mm下
JY=[[7.6,.8],[7.7,.9]]; YK=.35; YM=.8; JYZ=G+B-.4;      // 先の半径・うでの厚さ、かたむき、先の丸み、頭の高さ
function yama(R,q)=let(x=7.3*abs(q)*PI/180,f=YK*YM)max(JR,R-(x<f?x*x/(2*YM):YK*x-YK*f/2));
module jiku2d_y(n,sage=0){R=JY[n-1][0];t=JY[n-1][1];qs=[-14:1:JB+23];circle(JK);for(a=[0,180])rotate(a+JA){ougi(JR,-14,10);
    polygon([for(q=qs)(yama(R,q-JB)-sage)*[cos(q),sin(q)],for(i=[JB+23+14:-1:0])let(q=-14+i)(yama(R,q-JB)-sage-t)*[cos(q),sin(q)]]);}}
module jiku_y(n,sage=0){z0=ZU-UT;translate([0,0,z0])linear_extrude(JYZ-.2-z0+.01)jiku2d_y(n,sage);translate([0,0,JYZ-.2])linear_extrude(.2)offset(delta=-.2)jiku2d_y(n,sage);
  sashi(0,z0,ZU,11);sashi(0,z0,z0+1.2,12.5);}
module jiku_yt(n)difference(){jiku_y(n);for(i=[1:n])translate([0,(i-(n+1)/2)*2.4,JYZ-1+1.5])cube([6,.8,3],center=true);}
// ---- コマ（刷る向き＝前が下）
module koma(n){z=KM+BH;bd=BDS[n-1];difference(){
    union(){hull(){linear_extrude(.6)kado(KS-1.2,KR-.6);translate([0,0,.6])linear_extrude(KM-.6)kado(KS,KR);}
      linear_extrude(z-.4)kado(bd,BR);hull(){translate([0,0,z-.401])linear_extrude(.001)kado(bd,BR);translate([0,0,z-.001])linear_extrude(.001)kado(bd-1.6,BR);}}
    for(i=[0:n-1])translate([(i-(n-1)/2)*6,0,-.01])cylinder(d=3.6,h=1.2,$fn=24);}}
// ---- 組み立てた場所。わくは、手前の柱のふち(-YS)と、板の奥のふちにのる
YS=P+PD/2-.6; E=O;
function rt(t,y,z)=[y*cos(t)-z*sin(t),y*sin(t)+z*cos(t)];
function oku_f(t)=rt(t,YC+E,-HZ)+[-YC,HZ];
function kf(t)=let(q=oku_f(t))q[1]<=G?0:min(t,atan2(q[1]-G,q[0]+YS));
function kc(t)=let(q=oku_f(t),f=kf(t))q[1]<=G?[0,G]:f<t?q-rt(f,E,0):rt(t,YC,-HZ)+[-YC,HZ];
module ita_oku(t=T)translate([0,-YC,HZ])rotate([t,0,0])translate([0,YC,-HZ])ita();
module waku_za(t=T)translate([0,kc(t)[0],kc(t)[1]])rotate([kf(t),0,0])translate([0,0,DZ])children();
module oku(r,c,n=3,a=0)translate([-F+(c+.5)*P,-F+(r+.5)*P,B+BH+KM+.05])rotate([0,180,a])koma(n);
module michi(c)translate([-F+(c+.5)*P,0,B+.05]){linear_extrude(BH)square([BDS[2],2*F-6],center=true);translate([0,0,BH])linear_extrude(KM)naga(KS,2*F-.4,KR);}
module bou()for(s=[-1,1])translate([s*HX-HW/2-HS-HK,-YC,HZ])rotate([0,90,0])cylinder(d=1.75,h=HW+2*HS+2*HK,$fn=24);
if(PART=="k_waku")waku();
if(PART=="k_ita")translate([0,0,DT])ita();
if(PART=="k_dodai")translate([0,0,-ZU+UT])dodai();
if(PART=="k_jiku1")translate([0,0,-ZU+UT])jiku_in(1);
if(PART=="k_jiku2")translate([0,0,-ZU+UT])jiku_in(2);
if(PART=="k_jiku3")translate([0,0,-ZU+UT])jiku_t(3);
if(PART=="k_jiku4")translate([0,0,-ZU+UT])jiku_t(4);
if(PART=="k_jikuS3")translate([0,0,-ZU+UT])jiku(2,1.05,JZ[2],1);
if(PART=="k_jikuS4")translate([0,0,-ZU+UT])jiku(2,1.05,JZ[3],1);
if(PART=="k_jikuY1")translate([0,0,-ZU+UT])jiku_yt(1);
if(PART=="k_jikuY2")translate([0,0,-ZU+UT])jiku_yt(2);
if(PART=="k_jikuYS1")translate([0,0,-ZU+UT])jiku_y(1,.45);     // 検査用：わくの穴の中で、しなった形
if(PART=="k_jikuYS2")translate([0,0,-ZU+UT])jiku_y(2,.55);
if(PART=="k_jikuYN2")translate([0,0,-ZU+UT])jiku_y(2,.2);     // 検査用：くぼみにはまって休んでいる形
if(PART=="k_jikuS")translate([0,0,-ZU+UT])jiku(2,1.05);     // 検査用：うでが、しなって引っこんだ形
if(PART=="k_koma1")koma(1);
if(PART=="k_koma2")koma(2);
if(PART=="k_koma3")koma(3);
if(PART=="k_bou")bou();
if(PART=="k_michi")for(c=[0:2])michi(c);
if(PART=="kumi"){color("SlateGray")dodai();color("Gold")jiku(2);color("SeaGreen")ita_oku();waku_za()rotate(M){color("SteelBlue")waku();color("Tomato"){oku(0,0,1);oku(0,1,2);oku(1,0,3);}}}
