From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] R: update mirrors
Date: Wed, 18 Feb 2015 12:46:18 +0000
Message-ID: <6432.patch.621d1ab4444c@nixpkgs.nixlore.dev>
In-Reply-To: <6432@nixpkgs.nixlore.dev>
References: <6432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6432/commits/621d1ab4444c4bf8830c9fd0810407fda186db36
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 29 +++++++++++++++++--------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 8a90353982f1..7f61ddc77db1 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -296,19 +296,20 @@ rec {
   cran = [
     http://cran.r-project.org/
     http://cran.rstudio.com/
+    http://cran.usthb.dz/
     http://mirror.fcaglp.unlp.edu.ar/CRAN/
-    http://r.mirror.mendoza-conicet.gob.ar/
     http://cran.csiro.au/
     http://cran.ms.unimelb.edu.au/
     http://cran.at.r-project.org/
     http://www.freestatistics.org/cran/
+    http://nbcgib.uesc.br/mirrors/cran/
     http://cran-r.c3sl.ufpr.br/
     http://cran.fiocruz.br/
     http://www.vps.fmvz.usp.br/CRAN/
     http://brieger.esalq.usp.br/CRAN/
     http://cran.stat.sfu.ca/
     http://mirror.its.dal.ca/cran/
-    http://probability.ca/cran/
+    http://cran.utstat.utoronto.ca/
     http://cran.skazkaforyou.com/
     http://cran.parentingamerica.com/
     http://dirichlet.mat.puc.cl/
@@ -318,30 +319,38 @@ rec {
     http://mirrors.xmu.edu.cn/CRAN/
     http://www.laqee.unal.edu.co/CRAN/
     http://www.icesi.edu.co/CRAN/
+    http://mirrors.nic.cz/R/
     http://mirrors.dotsrc.org/cran/
     http://cran.espol.edu.ec/
+    http://cran.salud.gob.sv/
+    http://ftp.eenet.ee/pub/cran/
     http://cran.univ-lyon1.fr/
     http://mirror.ibcp.fr/pub/CRAN/
     http://ftp.igh.cnrs.fr/pub/CRAN/
     http://cran.irsn.fr/
     http://cran.univ-paris1.fr/
+    http://cran.cardse.net/
     http://mirrors.softliste.de/cran/
-    http://cran.r-mirror.de/
     http://ftp5.gwdg.de/pub/misc/cran/
-    http://cran.cc.uoc.gr/
+    http://cran.sciserv.eu/
+    http://cran.uni-muenster.de/
+    http://cran.cc.uoc.gr/mirrors/CRAN/
     http://cran.rapporter.net/
+    http://cran.hafro.is/
     http://ftp.iitm.ac.in/cran/
     http://cran.repo.bppt.go.id/
+    http://cran.unej.ac.id/
     http://cran.um.ac.ir/
     http://ftp.heanet.ie/mirrors/cran.r-project.org/
     http://cran.mirror.garr.it/mirrors/CRAN/
     http://cran.stat.unipd.it/
     http://dssm.unipa.it/CRAN/
-    http://essrc.hyogo-u.ac.jp/cran/
-    http://cran.md.tsukuba.ac.jp/
     http://cran.ism.ac.jp/
+    http://cran.md.tsukuba.ac.jp/
     http://cran.nexr.com/
-    http://biostat.cau.ac.kr/CRAN/
+    http://healthstat.snu.ac.kr/CRAN/
+    http://cran.biodisk.org/
+    http://rmirror.lau.edu.lb/
     http://cran.itam.mx/
     http://www.est.colpos.mx/R-mirror/
     http://cran.xl-mirror.nl/
@@ -356,15 +365,18 @@ rec {
     http://cran.fyxm.net/
     http://r.adu.org.za/
     http://cran.mirror.ac.za/
+    http://ftp.cixug.es/CRAN/
     http://cran.es.r-project.org/
     http://ftp.sunet.se/pub/lang/CRAN/
     http://stat.ethz.ch/CRAN/
-    http://cran.cs.pu.edu.tw/
+    http://ftp.yzu.edu.tw/CRAN/
     http://cran.csie.ntu.edu.tw/
     http://mirrors.psu.ac.th/pub/cran/
     http://cran.pau.edu.tr/
     http://www.stats.bris.ac.uk/R/
+    http://mirrors.ebi.ac.uk/CRAN/
     http://cran.ma.imperial.ac.uk/
+    http://mirror.mdx.ac.uk/R/
     http://star-www.st-andrews.ac.uk/cran/
     http://cran.cnr.berkeley.edu/
     http://cran.stat.ucla.edu/
@@ -384,7 +396,6 @@ rec {
     http://cran.cs.wwu.edu/
     http://camoruco.ing.uc.edu.ve/cran/
     http://cran.vinastat.com/
-    http://lib.stat.cmu.edu/
   ];
 
   # Hackage mirrors
