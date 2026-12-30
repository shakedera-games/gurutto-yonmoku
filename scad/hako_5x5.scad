// ぐるっと四目：持ち運べる箱の形（5×5ます）。まだ刷っていない
// しくみ（出てくるレール・わく・軸）は shikumi_3x3.scad の物を5×5にして使う。座標も同じ：起きる板の上の面が z=0、奥が＋y、ちょうつがいが−y
include <shikumi_3x3.scad>
N=5; YC=70; HX=66; HW=6; HK=5; TL=11; TH=-2; TD=1.5; YS=2*P+PD/2-.6;     // TD＝しっぽが当たる台の高さ（約58度で止まる）。ちょうつがいは、手前の2つの角。わくの角が通る丸（半径86.2）の外
HB=174; HY=0;  HR2=10; FT=2.2; FS=.35;        // 箱の一辺（回すわくの角が、外へ出ない大きさ）、まん中のずれ、角の丸み、ふたの厚さ、ふたのすき間
FU=G+B+KH+.5;                                  // ふたの天井（わくの上のふちから0.5mm上）
RT=5; RI=2;                                    // 土台のふちの立ち上がりの高さ、厚さ
// ふたのとめ。左右のふちの小さい山（ふちから.55出る）が、ふたの内がわのみぞに入る。上下どちらもななめなので、引けば外れる。かたさは未確認
TM=2.8; module tome(d,r,l)for(s=[-1,1],y=[-35,35])translate([s*(HB/2-FT-FS),HY+y-l/2,ZU+TM])rotate([-90,0,0])linear_extrude(l)polygon([[-s*.5,-(r+.5)],[s*r,0],[-s*.5,r+.5]]);
module shikaku(d=0)translate([0,HY])offset(HR2+d)square(HB-2*HR2,center=true);
module masu(d=0)for(x=[-2:2],y=[-2:2])translate([x*P,y*P])children();
module ita(){h=DZ+B+QH-.2;
  translate([0,0,-DT])linear_extrude(DT)difference(){
    union(){offset(5)square(2*63-10,center=true);translate([-20,55])offset(4)offset(-4)square([40,20]);for(s=[-1,1])translate([s*HX-HW/2-(s>0?6:0),-YC+9])square([HW+6,20]);}
    for(x=[-2:2],y=[-2:2])if(!(x==0&&y==0))translate([x*P,y*P-(y==-2?1.5:0)])naga(13.4,y==-2?16.4:13.4,3,$fn=24);for(s=[-1,1])translate([s*59.4-3.4,-65])square([6.8,4.2]);naga(18.2,22,2);}
  translate([0,0,-.01])linear_extrude(h-RM+.01)narabi()naga(RW,RL);
  narabi()translate([0,0,h-RM-.001])linear_extrude(RM+.001,scale=[(RW-2*RM)/RW,(RL-2*RM)/RL])naga(RW,RL);
  for(s=[-1,1])yz(s*HX-HW/2,HW)ude2d();
  translate([0,72.5,-.01])linear_extrude(2)naga(36,3,1.2);}      // 指がかかる、ひくいふち
module dodai(){difference(){union(){
      translate([0,0,ZU-UT])linear_extrude(.6)shikaku(-.6);translate([0,0,ZU-UT+.6])linear_extrude(UT-.6)shikaku();
      translate([0,0,ZU-.01])linear_extrude(RT)difference(){shikaku(-FT-FS);shikaku(-FT-FS-RI);}
      tome(0,.55,16);}
    sashi(.15,ZU-UT-1,ZU+1,11);sashi(.15,ZU-UT-1,ZU-UT+1.4,12.5);
    translate([0,0,ZU-UT-1])linear_extrude(UT+20)translate([-24,68])offset(4)offset(-4)square([48,40]);
    for(s=[-1,1])translate([s*66-7,-81.5,ZU])cube([14,8,20]);}    // しっぽの通り道
  for(s=[-1,1])translate([s*66-3,-79,ZU-.01])cube([6,6.4,TD]);    // 指を入れる切りかき
  for(x=[-2*P,2*P],y=[-2*P,2*P])translate([x,y,ZU-.01]){cylinder(d=PD,h=G-ZU-.59);translate([0,0,G-ZU-.6])cylinder(d1=PD,d2=PD-1.2,h=.61);cylinder(d1=PD+3,d2=PD,h=1.5);}
  for(s=[-1,1],k=[-1,1])yz(s*HX+k*(HW/2+HS+HK/2)-HK/2,HK)uke2d();}
module shirushi(h)for(i=[0:3])translate([(i-1.5)*20,(i-1.5)*20+HY,0])linear_extrude(h)kado(15,3);      // ふたの印：ななめの4つ
module futa(m=1){difference(){union(){translate([0,0,ZU])linear_extrude(FU+FT-ZU-1)shikaku();for(i=[0:4])translate([0,0,FU+FT-1+i*.2-.01])linear_extrude(.21)shikaku(-.15*(i+1));}
    translate([0,0,ZU-1])linear_extrude(FU-ZU+1)shikaku(-FT);tome(0,.55+FS,18);if(m)translate([0,0,FU+FT-.8])shirushi(2);}}
module koma5(k){z=KM+BH;bd=BDS[1];difference(){
    union(){hull(){linear_extrude(.6)kado(KS-1.2,KR-.6);translate([0,0,.6])linear_extrude(KM-.6)kado(KS,KR);}linear_extrude(z-.4)kado(bd,BR);translate([0,0,z-.4])linear_extrude(.4,scale=(bd-1.6)/bd)kado(bd,BR);}
    translate([0,0,-.01])linear_extrude(.8)if(k==0)difference(){circle(6.2);circle(4.2);}else for(a=[45,135])rotate(a)naga(14,2,.9);}}
module oku5(x,y,k)translate([x*P,y*P,B+BH+KM+.05])rotate([0,180,0])koma5(k);
UE=ZU-UT;
if(PART=="m_waku")waku();
if(PART=="m_ita")translate([0,0,DT])ita();
if(PART=="m_dodai")translate([0,0,-UE])dodai();
if(PART=="m_futa")translate([0,0,FU+FT])rotate([180,0,0])futa();
if(PART=="m_koma0")koma5(0);
if(PART=="m_koma1")koma5(1);
if(PART=="m_shirushi")shirushi(.8);
if(PART=="m_bou")bou();
