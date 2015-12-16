From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] plasma55: 5.5.0 -> 5.5.1
Date: Wed, 16 Dec 2015 15:14:41 +0000
Message-ID: <11764.patch.da89338993f6@nixpkgs.nixlore.dev>
In-Reply-To: <11764@nixpkgs.nixlore.dev>
References: <11764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11764/commits/da89338993f649eb342df5a8e29f5c009126514a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5.5/fetchsrcs.sh |   2 +-
 pkgs/desktops/plasma-5.5/srcs.nix     | 304 +++++++++++++-------------
 2 files changed, 153 insertions(+), 153 deletions(-)

diff --git a/pkgs/desktops/plasma-5.5/fetchsrcs.sh b/pkgs/desktops/plasma-5.5/fetchsrcs.sh
index 7ccb8e3a2e23..2ea23dc56569 100755
--- a/pkgs/desktops/plasma-5.5/fetchsrcs.sh
+++ b/pkgs/desktops/plasma-5.5/fetchsrcs.sh
@@ -4,7 +4,7 @@
 set -x
 
 # The trailing slash at the end is necessary!
-RELEASE_URL="http://download.kde.org/stable/plasma/5.5.0/"
+RELEASE_URL="http://download.kde.org/stable/plasma/5.5.1/"
 EXTRA_WGET_ARGS='-A *.tar.xz'
 
 mkdir tmp; cd tmp
diff --git a/pkgs/desktops/plasma-5.5/srcs.nix b/pkgs/desktops/plasma-5.5/srcs.nix
index 488f4de17ff3..63b6a7bee927 100644
--- a/pkgs/desktops/plasma-5.5/srcs.nix
+++ b/pkgs/desktops/plasma-5.5/srcs.nix
@@ -3,307 +3,307 @@
 
 {
   bluedevil = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/bluedevil-5.5.0.tar.xz";
-      sha256 = "0h0i6npmi2llrma4d0k7jaibfjkwvi7qm003i73prza5b2lm9qgk";
-      name = "bluedevil-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/bluedevil-5.5.1.tar.xz";
+      sha256 = "09id2vyjdmwl20km0zfwhz2rsyrb2yrfygczh39v1s3nqz88mw97";
+      name = "bluedevil-5.5.1.tar.xz";
     };
   };
   breeze = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/breeze-5.5.0.tar.xz";
-      sha256 = "0jaw8ir5vd3ari4hx52mrnl5mrq9njdci8caq37b3k1p4irxba3p";
-      name = "breeze-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/breeze-5.5.1.tar.xz";
+      sha256 = "03chjfi878r9cz6vy7px0fma8lzrynpnnvbfqw2pbz00mny89hkw";
+      name = "breeze-5.5.1.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.5.0.1";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/breeze-gtk-5.5.0.1.tar.xz";
-      sha256 = "04jjb81022k7xfzhzmdani057inmly2r7ksc1wvbg5adi7m0xn4n";
-      name = "breeze-gtk-5.5.0.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/breeze-gtk-5.5.1.tar.xz";
+      sha256 = "10nnahdsyl7rh6r4wzrxjhw6pl5j5b29wkv7a9kkyqjmhmfxsmpq";
+      name = "breeze-gtk-5.5.1.tar.xz";
     };
   };
   discover = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/discover-5.5.0.tar.xz";
-      sha256 = "0ngxdgkr4ikqmi2x8dgbf6xbpvhwqcv79b7ir2jgmcjjl93958f4";
-      name = "discover-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/discover-5.5.1.tar.xz";
+      sha256 = "0nr48126xb48ra9gc40bhbsz74ssrf6dnx189n3sdvb00y7a26wf";
+      name = "discover-5.5.1.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kde-cli-tools-5.5.0.tar.xz";
-      sha256 = "0l45hx1w1pyfbsg60lwdma9pgzdffprvrz12rqq6ylnjsz1askwv";
-      name = "kde-cli-tools-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kde-cli-tools-5.5.1.tar.xz";
+      sha256 = "0izn9fqbrjxcpwwjfr4522jazz2aw8h0r5c4s99hmy5q6hyr59bj";
+      name = "kde-cli-tools-5.5.1.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kdecoration-5.5.0.tar.xz";
-      sha256 = "1wdwnj3dridk745mgmi9xnyd7dy0n0444nvq1mggn2mj4ca6q9ra";
-      name = "kdecoration-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kdecoration-5.5.1.tar.xz";
+      sha256 = "1fdflipbfbivy3p90n30wc6flqck5hx5q4zli42v2a039bzj44jn";
+      name = "kdecoration-5.5.1.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kde-gtk-config-5.5.0.tar.xz";
-      sha256 = "1bi6dr7bv42rn5jf212qrr5bik8xglvaabz5srqwhs2n4z35913a";
-      name = "kde-gtk-config-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kde-gtk-config-5.5.1.tar.xz";
+      sha256 = "1pjs59i9xwz3csd86qmvb4c7n766q1dam8llvklkx17i8f9ddri0";
+      name = "kde-gtk-config-5.5.1.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kdeplasma-addons-5.5.0.tar.xz";
-      sha256 = "1y3w97pbg24d2mzp2x882a43ljn5wqs74q6ry594a6mip2zzvlrz";
-      name = "kdeplasma-addons-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kdeplasma-addons-5.5.1.tar.xz";
+      sha256 = "0i59p4dyaz7kz9rcx2hpwg3c7sbwsk4cab9ldcck6vb83szxi1il";
+      name = "kdeplasma-addons-5.5.1.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kgamma5-5.5.0.tar.xz";
-      sha256 = "1i6c0m0dr23z09r1rdfcna168bmnaysqxwxmp55ix3jad9ilfa8f";
-      name = "kgamma5-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kgamma5-5.5.1.tar.xz";
+      sha256 = "0qwb2fl27pprr6m2vhr021whpashgan3lx2s91iyb09cxf56883y";
+      name = "kgamma5-5.5.1.tar.xz";
     };
   };
   khelpcenter = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/khelpcenter-5.5.0.tar.xz";
-      sha256 = "0piwsa446ja6fmkxc8shzxqmbq7hcbydpc4xsc6bsjbzbskz8c09";
-      name = "khelpcenter-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/khelpcenter-5.5.1.tar.xz";
+      sha256 = "0alsn8xsac0l2zdsk9fvawz3zvg431qgg443p05v6a2pfadb2b0s";
+      name = "khelpcenter-5.5.1.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/khotkeys-5.5.0.tar.xz";
-      sha256 = "197fhzm1rcm65k8idf0wlzsnfxpimdzg516syjzkwah5smg1qshl";
-      name = "khotkeys-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/khotkeys-5.5.1.tar.xz";
+      sha256 = "0rbmdh8yv8ms19kn3r0qcgy0wlrin5jhxic55pc4hdccxy0alchi";
+      name = "khotkeys-5.5.1.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kinfocenter-5.5.0.tar.xz";
-      sha256 = "1xr9l8wg20n0fyg5x9rgyhbimgwmlf97cf2v3yi8aff5mx348avy";
-      name = "kinfocenter-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kinfocenter-5.5.1.tar.xz";
+      sha256 = "0b1z8qsa1qpl9w13ag8154biry44r19nrg1mb5r3wjy22s1nmf40";
+      name = "kinfocenter-5.5.1.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kmenuedit-5.5.0.tar.xz";
-      sha256 = "1hbifshppw64zmsybvcnm4sjy14zjq9rg2jxb36blfnvw08i9z4n";
-      name = "kmenuedit-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kmenuedit-5.5.1.tar.xz";
+      sha256 = "0wk5lainva9pc8ccflpfgil9b9vi6wf1vfd5pkn11n9dqr1sbgcq";
+      name = "kmenuedit-5.5.1.tar.xz";
     };
   };
   kscreen = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kscreen-5.5.0.tar.xz";
-      sha256 = "0mznp9lb9z65vfqb752iw7scz0hs3if3bmk9nq1i6ns3c520gcx6";
-      name = "kscreen-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kscreen-5.5.1.tar.xz";
+      sha256 = "1zn31yfk2x9xpqvr0liyna98sk486qqbdgzisx8dl5jm8j7lxm5c";
+      name = "kscreen-5.5.1.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kscreenlocker-5.5.0.tar.xz";
-      sha256 = "1myx3ykcq4p9f04bp2w7anqnr9f6b2rjajhkvxbwa9rvxjhwf3n9";
-      name = "kscreenlocker-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kscreenlocker-5.5.1.tar.xz";
+      sha256 = "0614w38isbqhvw425620mabvczjph52b6mpzzp0ac462ryl5061s";
+      name = "kscreenlocker-5.5.1.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/ksshaskpass-5.5.0.tar.xz";
-      sha256 = "12m88cvgvsnfvzvpyaji7x4pcb4b2xw977x5w50b73mbznxw9hhh";
-      name = "ksshaskpass-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/ksshaskpass-5.5.1.tar.xz";
+      sha256 = "0xafh56wpa7ypj2j4pbgp8p7gk95xa7q3wbab3qw8n7gwjwvgm8v";
+      name = "ksshaskpass-5.5.1.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/ksysguard-5.5.0.tar.xz";
-      sha256 = "1paj03yccnym83l5585scn6mhd82xpzz5pqwqc4gz45cfq6ix3bv";
-      name = "ksysguard-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/ksysguard-5.5.1.tar.xz";
+      sha256 = "0zp3hd22hljn1xqdbmayhrbm4niksp9s6p8fx0nv7pnnv8h02vw1";
+      name = "ksysguard-5.5.1.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kwallet-pam-5.5.0.tar.xz";
-      sha256 = "084yyrm00i2yaikbl9sqzp2im56zb987cfqxqlrdgkkwf8p4g60g";
-      name = "kwallet-pam-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kwallet-pam-5.5.1.tar.xz";
+      sha256 = "1hk8a82dmvf9h5bhykpfx02b65vx30ziak698sjs0zp0hxfilq56";
+      name = "kwallet-pam-5.5.1.tar.xz";
     };
   };
   kwayland = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kwayland-5.5.0.tar.xz";
-      sha256 = "1dxa3xkqg96jw3gmc2jya3wym910pdzljhcdspk3n88045wn8hs9";
-      name = "kwayland-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kwayland-5.5.1.tar.xz";
+      sha256 = "18dxhyphd5chswa39isn47xjhp6v2di5jjs03g21wfc4q0avpd45";
+      name = "kwayland-5.5.1.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kwayland-integration-5.5.0.tar.xz";
-      sha256 = "0x2kqy89nzswx06n0diskjs14bjcsi0wyydbcx57553r1dkhkhn4";
-      name = "kwayland-integration-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kwayland-integration-5.5.1.tar.xz";
+      sha256 = "1ss19cxisz9xj4nh6zjmndpcp6r4gvmpsbqa2wycrvsqq6wrsr5f";
+      name = "kwayland-integration-5.5.1.tar.xz";
     };
   };
   kwin = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kwin-5.5.0.tar.xz";
-      sha256 = "0f7km0kj1wvm4knpskm3fa82f1nqbv8y8l7mj3nr00zm3rd2zc1l";
-      name = "kwin-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kwin-5.5.1.tar.xz";
+      sha256 = "0gqh98v4h6mc087xdqma5ab478f0zl2v1p6614q9w4si7770i8vl";
+      name = "kwin-5.5.1.tar.xz";
     };
   };
   kwrited = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/kwrited-5.5.0.tar.xz";
-      sha256 = "1f0zkm0xd3cff947nprcxf45cyk6jkcglv1b7dzn727afm456js8";
-      name = "kwrited-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/kwrited-5.5.1.tar.xz";
+      sha256 = "0din1v4jls2bmxx50dx6hs4anfzrr50cb5m8qdq6n0j35p60xq30";
+      name = "kwrited-5.5.1.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/libkscreen-5.5.0.tar.xz";
-      sha256 = "0w03fjcqazx60zzp4sx77fpz53i38hzgn400jqajiwbb6d3mrxw3";
-      name = "libkscreen-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/libkscreen-5.5.1.tar.xz";
+      sha256 = "1v31hxdrwhrx0n582cp2is09k9slw8a7c8qr5yxc8gi96sj3hb2y";
+      name = "libkscreen-5.5.1.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/libksysguard-5.5.0.tar.xz";
-      sha256 = "1p2nhf9wnw8jf4sinkk6rq7b1daymb16lmhd22lji34ayv1fh9i8";
-      name = "libksysguard-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/libksysguard-5.5.1.tar.xz";
+      sha256 = "1zgvxvrmi0amxmn4cmd0g4bdb7b97msdkycsckp7krv5mw5h55dx";
+      name = "libksysguard-5.5.1.tar.xz";
     };
   };
   milou = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/milou-5.5.0.tar.xz";
-      sha256 = "0xh5fbf6j896dj7krd8fcapn5b10swgg0dmcv3sa8hzkpaw36gfm";
-      name = "milou-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/milou-5.5.1.tar.xz";
+      sha256 = "10qsfqx8rqzzy7yg1sikyxh9ycfplmvv30y8rgv4hihnh1yywhks";
+      name = "milou-5.5.1.tar.xz";
     };
   };
   oxygen = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/oxygen-5.5.0.tar.xz";
-      sha256 = "12l0m2b5d970grpi5mxd6rl3g8ry50mfr1pjv4ar7jhic6w4zi7x";
-      name = "oxygen-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/oxygen-5.5.1.tar.xz";
+      sha256 = "0fszhf3xavmygm82kb3i8pymvz9bc5av5mi35d0qj3fzwfgdkd6h";
+      name = "oxygen-5.5.1.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-desktop-5.5.0.tar.xz";
-      sha256 = "1iak4j4jiigm0sm8f1w2g4w52v2q1rja6s5sy5247j9wyyfc6vw4";
-      name = "plasma-desktop-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-desktop-5.5.1.tar.xz";
+      sha256 = "1gazhr4501176z6r8psz8wjg3hcfigvpfm02q82aw9jpyy7sjini";
+      name = "plasma-desktop-5.5.1.tar.xz";
     };
   };
   plasma-mediacenter = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-mediacenter-5.5.0.tar.xz";
-      sha256 = "10jrbs3mrf3vwnw6a0rsipryfr4pd0jp5s89srcqk10p25pimq52";
-      name = "plasma-mediacenter-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-mediacenter-5.5.1.tar.xz";
+      sha256 = "12xlixrjbs6lmdabp7f9mp6dhwai7qnj5n867q86qv6i836y10dy";
+      name = "plasma-mediacenter-5.5.1.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-nm-5.5.0.tar.xz";
-      sha256 = "1clzmrj78g1gs2d6qbnwk3snlz5rhipfrrzm5rsimjqxv111jfd4";
-      name = "plasma-nm-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-nm-5.5.1.tar.xz";
+      sha256 = "0q0189vz7770xv65skj7a47lbavfgz9a4x4csqv834k40pawkyhg";
+      name = "plasma-nm-5.5.1.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-pa-5.5.0.tar.xz";
-      sha256 = "0yi0snf6xndvwwzlylgyzpv90b9nsknrm3lsk4gvm49q8cvzy8km";
-      name = "plasma-pa-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-pa-5.5.1.tar.xz";
+      sha256 = "13falp4xq028jnkqf5nsv71vv9icclvyk701s5dbcff7v2k2zphk";
+      name = "plasma-pa-5.5.1.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-sdk-5.5.0.tar.xz";
-      sha256 = "196lna5zbqa8py082c96xl5d3c2l9p4rcnb06fyd91x3z1csq54v";
-      name = "plasma-sdk-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-sdk-5.5.1.tar.xz";
+      sha256 = "1s1k8zdkzpp51dn7w1ra4mswjnrr7nnf7nywdx8k10c0fyxny7hy";
+      name = "plasma-sdk-5.5.1.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.5.0";
+    version = "5.5.1.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-workspace-5.5.0.tar.xz";
-      sha256 = "013z03s0iy3aw9ks703wif7m6mlxx0vrxj98zvscmiaiasryhf13";
-      name = "plasma-workspace-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-workspace-5.5.1.1.tar.xz";
+      sha256 = "019pmhlry3zyrq4mvs35k1lmz35cwk4xvpl8wy7awx8r631dm4by";
+      name = "plasma-workspace-5.5.1.1.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/plasma-workspace-wallpapers-5.5.0.tar.xz";
-      sha256 = "0qs547zy8qdmypa6cd60ksian94fykaysnjn7di00gjf2jpfy4dz";
-      name = "plasma-workspace-wallpapers-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/plasma-workspace-wallpapers-5.5.1.tar.xz";
+      sha256 = "1w2bbgcbjvdjxlgd4r3wva87i08y2ngqy85fngpl4387rq234zri";
+      name = "plasma-workspace-wallpapers-5.5.1.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.5.0";
+    version = "1-5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/polkit-kde-agent-1-5.5.0.tar.xz";
-      sha256 = "0ahv82zyj42r1sp4mwp7s8iw44dw9rjx5yqvy7jvdmrvsa9n4f1c";
-      name = "polkit-kde-agent-1-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/polkit-kde-agent-1-5.5.1.tar.xz";
+      sha256 = "181d0l0dh7kxdz2ykl6g8mirxjcldm5p2737py3c7g617ysl97c1";
+      name = "polkit-kde-agent-1-5.5.1.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/powerdevil-5.5.0.tar.xz";
-      sha256 = "03gayczhaxql54had50f0jf4vfcckhdxfndv1k33kf16ldyg3w4f";
-      name = "powerdevil-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/powerdevil-5.5.1.tar.xz";
+      sha256 = "1gjhclm58dxlmb6g8dm2alfqk7iw9fy5vyryn0z6i71j7760aqpp";
+      name = "powerdevil-5.5.1.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/sddm-kcm-5.5.0.tar.xz";
-      sha256 = "1wvxi4z3bxzj1wgq5n76zlq7d7pydfllx7ghghkdqhl6g4vf6nk0";
-      name = "sddm-kcm-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/sddm-kcm-5.5.1.tar.xz";
+      sha256 = "0fbnyvyklr409n2qdbyvn1sqhkl7jdabldpv6brq010wd5f2rfrv";
+      name = "sddm-kcm-5.5.1.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/systemsettings-5.5.0.tar.xz";
-      sha256 = "1azq8zq214p2lhyq28saw3m07ngi3z4bgx4rx0pflzswqfb6fxr1";
-      name = "systemsettings-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/systemsettings-5.5.1.tar.xz";
+      sha256 = "19q9yvlvyq61m3xjnii6zfpf5kwnja906i3709ia29132ai4x3sn";
+      name = "systemsettings-5.5.1.tar.xz";
     };
   };
   user-manager = {
-    version = "5.5.0";
+    version = "5.5.1";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.5.0/user-manager-5.5.0.tar.xz";
-      sha256 = "08v49rwfpq8is829z4zb04qhj49wa2d2c9l2h0di06k1km6vs729";
-      name = "user-manager-5.5.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.5.1/user-manager-5.5.1.tar.xz";
+      sha256 = "12mrn2fila5m1nzrj196s6q15g91c52zqqbgzi9zqk22n2801l9f";
+      name = "user-manager-5.5.1.tar.xz";
     };
   };
 }
