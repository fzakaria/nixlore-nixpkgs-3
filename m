From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde5.applications: 15.12.1 -> 15.12.3
Date: Wed, 30 Mar 2016 11:39:38 +0000
Message-ID: <14316.patch.83d6492b0248@nixpkgs.nixlore.dev>
In-Reply-To: <14316@nixpkgs.nixlore.dev>
References: <14316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14316/commits/83d6492b02486b1bc3d2c340a779398dc82faf49
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7079075d4caab68a22e8a1aac82df774f1d99d58)
---
 .../kde-5/applications-15.12/fetchsrcs.sh     |    2 +-
 .../kde-5/applications-15.12/srcs.nix         | 1928 ++++++++---------
 2 files changed, 965 insertions(+), 965 deletions(-)

diff --git a/pkgs/desktops/kde-5/applications-15.12/fetchsrcs.sh b/pkgs/desktops/kde-5/applications-15.12/fetchsrcs.sh
index 93da9d332f7c..ff118a53e3ab 100755
--- a/pkgs/desktops/kde-5/applications-15.12/fetchsrcs.sh
+++ b/pkgs/desktops/kde-5/applications-15.12/fetchsrcs.sh
@@ -4,7 +4,7 @@
 set -x
 
 # The trailing slash at the end is necessary!
-WGET_ARGS='http://download.kde.org/stable/applications/15.12.1/ -A *.tar.xz'
+WGET_ARGS='http://download.kde.org/stable/applications/15.12.3/ -A *.tar.xz'
 
 mkdir tmp; cd tmp
 
diff --git a/pkgs/desktops/kde-5/applications-15.12/srcs.nix b/pkgs/desktops/kde-5/applications-15.12/srcs.nix
index cd123f49f76b..7db99c26c3c8 100644
--- a/pkgs/desktops/kde-5/applications-15.12/srcs.nix
+++ b/pkgs/desktops/kde-5/applications-15.12/srcs.nix
@@ -3,1931 +3,1931 @@
 
 {
   akonadi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/akonadi-15.12.1.tar.xz";
-      sha256 = "1v9l1i9yny1ckyvq95wvd0bn3ain3fdlba76gf4f2zjwd57kw4il";
-      name = "akonadi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/akonadi-15.12.3.tar.xz";
+      sha256 = "17qzwsf8x95jm5swbxx5692i5yzwzqylnqrdbx2bflaaw7i2k3by";
+      name = "akonadi-15.12.3.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/akonadi-calendar-15.12.1.tar.xz";
-      sha256 = "120fzy2l7c3rl4jlvk021wsrkp0gihqxhihmk6jrlwj4v7nswp69";
-      name = "akonadi-calendar-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/akonadi-calendar-15.12.3.tar.xz";
+      sha256 = "15algxz73wi143b93yps7dlbac0dp9isaxlf0h9xv1cia8s98a17";
+      name = "akonadi-calendar-15.12.3.tar.xz";
     };
   };
   akonadi-search = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/akonadi-search-15.12.1.tar.xz";
-      sha256 = "1kzjhqxa3n8216x1cs2xkyqyzjq7i8py5y5d303yr38m62z3f4qr";
-      name = "akonadi-search-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/akonadi-search-15.12.3.tar.xz";
+      sha256 = "0dxr8rppaf0vnfmcys5hp6h936lim3s8f1ykhrygrvjr3va0fw3f";
+      name = "akonadi-search-15.12.3.tar.xz";
     };
   };
   analitza = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/analitza-15.12.1.tar.xz";
-      sha256 = "0lvjsrraffqfl53gkdsbzmrsznrz1sqnhpsbx015v21pgiwnx6ll";
-      name = "analitza-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/analitza-15.12.3.tar.xz";
+      sha256 = "0hz59vfzh4kysrchafiaa3l8lw2zv0nky1dyi9ybzqwi5ilxcs9b";
+      name = "analitza-15.12.3.tar.xz";
     };
   };
   ark = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ark-15.12.1.tar.xz";
-      sha256 = "0x61k21rjydcjz4b2z52xa559kymsji52ik0hjdkljvwhggcw96a";
-      name = "ark-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ark-15.12.3.tar.xz";
+      sha256 = "13pl4phk7zg19gc16x1faaycgipdd85xg2s7rj6silmvyxr47kzf";
+      name = "ark-15.12.3.tar.xz";
     };
   };
   artikulate = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/artikulate-15.12.1.tar.xz";
-      sha256 = "1nlpyslrsqs0zirkaryq4sk2cb53sh2b8mk3cdzpj9w9isx9565x";
-      name = "artikulate-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/artikulate-15.12.3.tar.xz";
+      sha256 = "00dhgpkzjdqjag6k2m2d8l8pp40grzhqhvvivxzy6lcz67yr68m1";
+      name = "artikulate-15.12.3.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/audiocd-kio-15.12.1.tar.xz";
-      sha256 = "0x9x25x096grhm5lb3zibvrdy1x0hf2ryqkgp3l05580iirdjwss";
-      name = "audiocd-kio-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/audiocd-kio-15.12.3.tar.xz";
+      sha256 = "0ibasnpjqbfhxgkfar88pzmywcnnjpamkkd2arzwgdmrv311f4rj";
+      name = "audiocd-kio-15.12.3.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/baloo-widgets-15.12.1.tar.xz";
-      sha256 = "01nrw2wrvzkvnh1xgzxqzy6zpx2p74iwrz44rrgr5dixciy5bqf5";
-      name = "baloo-widgets-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/baloo-widgets-15.12.3.tar.xz";
+      sha256 = "19yxc4njgnxyqd7izjkf93mml0wnnl23w58pv44w23a10jihydrg";
+      name = "baloo-widgets-15.12.3.tar.xz";
     };
   };
   blinken = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/blinken-15.12.1.tar.xz";
-      sha256 = "1x9pdji26s0hwrni26wl8r0rqbykxdpl348671d0jwmnidq6rabv";
-      name = "blinken-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/blinken-15.12.3.tar.xz";
+      sha256 = "04jkf6gh676ghf6mhgn3pyv2vl6dypja3bxjc2np1j7j44575jx1";
+      name = "blinken-15.12.3.tar.xz";
     };
   };
   bomber = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/bomber-15.12.1.tar.xz";
-      sha256 = "0666ghxjcpscnc4d0q1jh29kx6knabkglbvggpkk1zqq3zl0fw6y";
-      name = "bomber-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/bomber-15.12.3.tar.xz";
+      sha256 = "03ydvhdcbgvalkn3ch512s7z7hn2ykamjilbs7iv6p9q21va6iws";
+      name = "bomber-15.12.3.tar.xz";
     };
   };
   bovo = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/bovo-15.12.1.tar.xz";
-      sha256 = "0cma6b1896nj2m7gra5g7jc9lwb7m70mhd593nib93w1i2mkamfr";
-      name = "bovo-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/bovo-15.12.3.tar.xz";
+      sha256 = "086nxgdl37jgmi5x759ln7ai4nxv6mahzhlkf3m8m3faa6hxm2af";
+      name = "bovo-15.12.3.tar.xz";
     };
   };
   cantor = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/cantor-15.12.1.tar.xz";
-      sha256 = "15bdh85hrcx54ynq70jh42aw4m46g9sszg1rvymjpqi0za80srrj";
-      name = "cantor-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/cantor-15.12.3.tar.xz";
+      sha256 = "0fs2zsd8aq5q0l5d2p8343af6cbi4qvi603gvrcjyyyc728djrqc";
+      name = "cantor-15.12.3.tar.xz";
     };
   };
   cervisia = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/cervisia-15.12.1.tar.xz";
-      sha256 = "1kgnvv3az7mdl6q29wxwaj8k3cnxzyizri7l6zjkp6n5jywxpq5h";
-      name = "cervisia-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/cervisia-15.12.3.tar.xz";
+      sha256 = "04gs4yjjdn0ndqfcpr7ww3qwn80929g4ylilznhpp6xp35gb5dsa";
+      name = "cervisia-15.12.3.tar.xz";
     };
   };
   dolphin = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/dolphin-15.12.1.tar.xz";
-      sha256 = "0lpc21abdw242cans08jnswbsf9avckf6v12za029g6p4nnvmspx";
-      name = "dolphin-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/dolphin-15.12.3.tar.xz";
+      sha256 = "1pdxsf8n5kys7zwlhr71mwj4scwk8qglqml65cb3bijyysxlghr6";
+      name = "dolphin-15.12.3.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/dolphin-plugins-15.12.1.tar.xz";
-      sha256 = "0k438rhcscqin9735mjq8qrapc4ff4kimwp8bl6b77743b2bk59f";
-      name = "dolphin-plugins-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/dolphin-plugins-15.12.3.tar.xz";
+      sha256 = "179c1k6xd1f1mjrdgx23jfhgn3y72qqwmpnx8pyw83gc8rcjgrzz";
+      name = "dolphin-plugins-15.12.3.tar.xz";
     };
   };
   dragon = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/dragon-15.12.1.tar.xz";
-      sha256 = "0kqd7m8vjpc4ywz3hpqa8cy3fdlznnhv291wrgvvgm7dv83wylq3";
-      name = "dragon-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/dragon-15.12.3.tar.xz";
+      sha256 = "0hkm0w85w5bc1pfmbaz64kxcplpm9459ggpv9gfabgg3ydy3k8l7";
+      name = "dragon-15.12.3.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ffmpegthumbs-15.12.1.tar.xz";
-      sha256 = "1apcafjdjzhpqm72h2rvzxcy00fjdl8dah49ss7mj2ld0f36vl07";
-      name = "ffmpegthumbs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ffmpegthumbs-15.12.3.tar.xz";
+      sha256 = "1wkxz3xhmfafq52ws9i8401s0nacdh896xfin86ypfqb6dk94119";
+      name = "ffmpegthumbs-15.12.3.tar.xz";
     };
   };
   filelight = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/filelight-15.12.1.tar.xz";
-      sha256 = "0za42abixfhkxczcddy9n4b98ryf3wvq2gngnqwgrs0m4wv3y530";
-      name = "filelight-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/filelight-15.12.3.tar.xz";
+      sha256 = "1s31q8x2yywi2v8kql7zw5yz9r05v1509334kwlyyfz63zz54kgm";
+      name = "filelight-15.12.3.tar.xz";
     };
   };
   gpgmepp = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/gpgmepp-15.12.1.tar.xz";
-      sha256 = "0ygmdmampd3yc0mkfbw7ihrdc6vmxb178kd5y3dxms4kiilxw6lv";
-      name = "gpgmepp-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/gpgmepp-15.12.3.tar.xz";
+      sha256 = "1vrr3i5d9nfyvn5v1hn6rxi3hkw4gi1bj7plnd4fhbl3s4nfhlsp";
+      name = "gpgmepp-15.12.3.tar.xz";
     };
   };
   granatier = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/granatier-15.12.1.tar.xz";
-      sha256 = "09v0fwwkz7k8dx2rqc18qdrlmzkbmxna0ppxwq4cdhxixyppi0py";
-      name = "granatier-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/granatier-15.12.3.tar.xz";
+      sha256 = "1mjwgw4laxlkpy7zjd0jj7i2nq9mqpzzz048fw0swkndbh1ykrnc";
+      name = "granatier-15.12.3.tar.xz";
     };
   };
   gwenview = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/gwenview-15.12.1.tar.xz";
-      sha256 = "1bqcq277h6421rwhqvy8b2dn95h0zqqiskw38xfzrablfmr4ba9h";
-      name = "gwenview-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/gwenview-15.12.3.tar.xz";
+      sha256 = "11wia3ljhwxfqbakiavi9b0h59fa2l5i1skgkbpnnglafj6j9dn9";
+      name = "gwenview-15.12.3.tar.xz";
     };
   };
   jovie = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/jovie-15.12.1.tar.xz";
-      sha256 = "0z6lxvzv92z5hkbin6l7d75l6alnk94l3mhdkfa6p9mfimxvzixy";
-      name = "jovie-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/jovie-15.12.3.tar.xz";
+      sha256 = "07rmig3zfxhipf817gvphc68gm9zkliiwznw06z76zlpavcmmlgp";
+      name = "jovie-15.12.3.tar.xz";
     };
   };
   juk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/juk-15.12.1.tar.xz";
-      sha256 = "1k9js66kmbpc6wyxxgp3z2zx7zhyvdsawy8fra9j76zd2fjyja60";
-      name = "juk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/juk-15.12.3.tar.xz";
+      sha256 = "1nbjv5vdxb3n5m213s7srfxh38y7bavvib9v4maabg84q84c4531";
+      name = "juk-15.12.3.tar.xz";
     };
   };
   kaccessible = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kaccessible-15.12.1.tar.xz";
-      sha256 = "1vjla5wf63h88y738f0p8prqkmzdifl0l6akmjvkasjipy3bcdw6";
-      name = "kaccessible-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kaccessible-15.12.3.tar.xz";
+      sha256 = "0pg7jc7y6c8x246qyn0f9qdl38cg055bj4cfvnlp9bqkq69r4mw4";
+      name = "kaccessible-15.12.3.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kaccounts-integration-15.12.1.tar.xz";
-      sha256 = "1q7gjv4jr534q42am40x27kbk2sqs8im800xjw214y3dgw146g6d";
-      name = "kaccounts-integration-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kaccounts-integration-15.12.3.tar.xz";
+      sha256 = "0l3x3fgj7wvhlzx73qi0qb8yhk305yw71jrv8x4vvaagw0ffmkb9";
+      name = "kaccounts-integration-15.12.3.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kaccounts-providers-15.12.1.tar.xz";
-      sha256 = "1ir7cb3ma8j1jfnjk4m9xx5mj7yj769pblsjz1v6nh6s846ri1fh";
-      name = "kaccounts-providers-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kaccounts-providers-15.12.3.tar.xz";
+      sha256 = "0lmsv1296zgcrzlsidfwv4wlc6vdiaznbaw45xzfy6ki6yfldwc9";
+      name = "kaccounts-providers-15.12.3.tar.xz";
     };
   };
   kajongg = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kajongg-15.12.1.tar.xz";
-      sha256 = "1dzw9dvh3an26i6w8zf319337x7d4iggfgz0v9c46kngh8b9lydx";
-      name = "kajongg-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kajongg-15.12.3.tar.xz";
+      sha256 = "13r7mgdmcv3ywn6ni7l1y9g021jrqga1lc9q4i4h4pi4ymc8vqn3";
+      name = "kajongg-15.12.3.tar.xz";
     };
   };
   kalarmcal = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kalarmcal-15.12.1.tar.xz";
-      sha256 = "1kdbqy6hb19sip49nca05375rjwj2502mq1vmylrqfggbrh277wz";
-      name = "kalarmcal-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kalarmcal-15.12.3.tar.xz";
+      sha256 = "15cby2615r420zzfx7h2fpb0vsmnrbrr1l62arx2vswpb694d0hi";
+      name = "kalarmcal-15.12.3.tar.xz";
     };
   };
   kalgebra = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kalgebra-15.12.1.tar.xz";
-      sha256 = "1f4kqjljw2rwzi82vzfbk7j9h4b9i127lnhklw47vyapllw2jjjc";
-      name = "kalgebra-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kalgebra-15.12.3.tar.xz";
+      sha256 = "0da88b30yi0f5h2alysmd1z94bzb9006zbh7939sx1v4fwg8nvha";
+      name = "kalgebra-15.12.3.tar.xz";
     };
   };
   kalzium = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kalzium-15.12.1.tar.xz";
-      sha256 = "00fh91p4rrw7y6qdkg33dqf74c15q4j76b8xp1a6ydcvwjjcp4cv";
-      name = "kalzium-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kalzium-15.12.3.tar.xz";
+      sha256 = "0lrca50kczjynhn7c9b2sls6pjr7f86k69yq7b7krf3xk59a1hm1";
+      name = "kalzium-15.12.3.tar.xz";
     };
   };
   kamera = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kamera-15.12.1.tar.xz";
-      sha256 = "01vd2zg2gyzbzcgdk6yd10vndn41wrf4cqg6vk65y0idk2gqjfbi";
-      name = "kamera-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kamera-15.12.3.tar.xz";
+      sha256 = "1azzvdj0gmafjkq7w19ns1mxjm240p0yx7cpq9dqhz0hhyl63666";
+      name = "kamera-15.12.3.tar.xz";
     };
   };
   kanagram = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kanagram-15.12.1.tar.xz";
-      sha256 = "0pifl0qh33cm09m1fl8ma7p4nzd6bw2sisq3aj1x6r2yal48n5l7";
-      name = "kanagram-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kanagram-15.12.3.tar.xz";
+      sha256 = "1adhc1f4hdrgc780v1yadhjpb1dbydwh1xzvgwpd953df7pfxzzj";
+      name = "kanagram-15.12.3.tar.xz";
     };
   };
   kapman = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kapman-15.12.1.tar.xz";
-      sha256 = "1fygp0v0s4dk6cb30samg63dbzdspx0fmd7shijhx4rdphq6jr5f";
-      name = "kapman-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kapman-15.12.3.tar.xz";
+      sha256 = "0iks3c18dqxds55fmf0fi93lbh14mfdhjh82xx4hc1fn9j8xhfw5";
+      name = "kapman-15.12.3.tar.xz";
     };
   };
   kapptemplate = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kapptemplate-15.12.1.tar.xz";
-      sha256 = "045v0gb8gbhsnqk63zvwhmq7nncf6wd8zpbrp1s92sjkyjc7p8rn";
-      name = "kapptemplate-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kapptemplate-15.12.3.tar.xz";
+      sha256 = "1d1z6j5w80cjs8ls6c44sn0wwa1z4nly9gkk6qr47j8265a1rqnx";
+      name = "kapptemplate-15.12.3.tar.xz";
     };
   };
   kate = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kate-15.12.1.tar.xz";
-      sha256 = "1nwg578z49pswj098awlqblxzj7a5isqg6j9fy28zdg29rzfwchx";
-      name = "kate-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kate-15.12.3.tar.xz";
+      sha256 = "1yxqs6j41cpx4zws5hfs7j01gqn47b6inddifbwglrp5w9j33wpv";
+      name = "kate-15.12.3.tar.xz";
     };
   };
   katomic = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/katomic-15.12.1.tar.xz";
-      sha256 = "1xvqpazmak4xdzg0wlan5ysn0xnpjqfz8c0j5vhsbglhfw8a71d6";
-      name = "katomic-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/katomic-15.12.3.tar.xz";
+      sha256 = "0ydflzaxfxbk4yb26j4yziywr72dijva5g3xi9car3b0hckvqpf0";
+      name = "katomic-15.12.3.tar.xz";
     };
   };
   kblackbox = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kblackbox-15.12.1.tar.xz";
-      sha256 = "1dgla3c0wd1vl3yx8civn60xv10kab7nkngmclp6kw4v6f4vqk7q";
-      name = "kblackbox-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kblackbox-15.12.3.tar.xz";
+      sha256 = "1yzw61b62plad78wchids243x4lb5bzla3zrlmi3lv5q3g7imz0f";
+      name = "kblackbox-15.12.3.tar.xz";
     };
   };
   kblocks = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kblocks-15.12.1.tar.xz";
-      sha256 = "1zzdwg8bmf28r8yfjw4105j96xja30yq0aqg5cvpp0krmnr3254i";
-      name = "kblocks-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kblocks-15.12.3.tar.xz";
+      sha256 = "0hgmm4gyysn9k031im3xk7aiawavv4920y8xd44scxlcwxfid8cw";
+      name = "kblocks-15.12.3.tar.xz";
     };
   };
   kblog = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kblog-15.12.1.tar.xz";
-      sha256 = "0yzi0q64szwgrda3x1w6vblfymgaqp3rq61z71fr327n8hngnpq8";
-      name = "kblog-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kblog-15.12.3.tar.xz";
+      sha256 = "01z3n0lzg9d6ygqn87yvi8wg6yyg5b8jhf96ywcmb5zzacamb2hq";
+      name = "kblog-15.12.3.tar.xz";
     };
   };
   kbounce = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kbounce-15.12.1.tar.xz";
-      sha256 = "18z8q2ny5m3fik4q0zi0hkqy3w87qfhbpffp9nd6vrsi3wdj013p";
-      name = "kbounce-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kbounce-15.12.3.tar.xz";
+      sha256 = "1gbks7hyis7czvvvqb53qwfkbzmlwg85d51m5mg1m54qixq4blq9";
+      name = "kbounce-15.12.3.tar.xz";
     };
   };
   kbreakout = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kbreakout-15.12.1.tar.xz";
-      sha256 = "02d964h3ay2sr5xk2g2kam80w9pi8ah98k6ld3vx5l5mjs5qffib";
-      name = "kbreakout-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kbreakout-15.12.3.tar.xz";
+      sha256 = "01d7i3ga4sdgvvyl4s77i9x15f80nbh3kcqmwmrj511icvynzkl8";
+      name = "kbreakout-15.12.3.tar.xz";
     };
   };
   kbruch = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kbruch-15.12.1.tar.xz";
-      sha256 = "05s8ghmg562za2y7g9vqwdh4jbifz7kjd9fj45j9mjwb5rxdckpr";
-      name = "kbruch-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kbruch-15.12.3.tar.xz";
+      sha256 = "1y4dipifj3dz78y6h7852840msg80iwix427l6wxb8ybyzhapmz1";
+      name = "kbruch-15.12.3.tar.xz";
     };
   };
   kcachegrind = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcachegrind-15.12.1.tar.xz";
-      sha256 = "0v036sc9lmvc00gllyzzvlgbap3m7q2gx4m0c931iaw6sal473q0";
-      name = "kcachegrind-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcachegrind-15.12.3.tar.xz";
+      sha256 = "0zprqhzqlhgvw3fyvqs4cdkmxgibw8l8i15ng6badnmdyi5dkz29";
+      name = "kcachegrind-15.12.3.tar.xz";
     };
   };
   kcalc = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcalc-15.12.1.tar.xz";
-      sha256 = "1dgpifj3w26d595gbv6m4r16729i92lkwl6p8hk0l5v5hxx82dkw";
-      name = "kcalc-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcalc-15.12.3.tar.xz";
+      sha256 = "00138746j1j92dkc22c680wi9qqc891040d2b0i5fi1hp1a3z2r4";
+      name = "kcalc-15.12.3.tar.xz";
     };
   };
   kcalcore = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcalcore-15.12.1.tar.xz";
-      sha256 = "14w47ljak5v5nnbcgilsqc1hxf212vi8vycfxddflvmxzcy6b9c3";
-      name = "kcalcore-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcalcore-15.12.3.tar.xz";
+      sha256 = "1zdkqxli6gr65947xgwsbyl84ar0px6flbky0zjy1i4h9jiysfan";
+      name = "kcalcore-15.12.3.tar.xz";
     };
   };
   kcalutils = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcalutils-15.12.1.tar.xz";
-      sha256 = "0p10vvbnn01qnaxgyinyil4dwqfbwgqk7ngkgblfbmfg9h8drwfp";
-      name = "kcalutils-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcalutils-15.12.3.tar.xz";
+      sha256 = "0l65bc71i734j700akkr1ksjv5q09f7v2dfqcnciabqiphchr5cd";
+      name = "kcalutils-15.12.3.tar.xz";
     };
   };
   kcharselect = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcharselect-15.12.1.tar.xz";
-      sha256 = "1jagbaxs9nfih2wic0i9cgbmz76kwnrscrmcvd0w8jg4w5rnf59d";
-      name = "kcharselect-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcharselect-15.12.3.tar.xz";
+      sha256 = "0ahk95k0vssk7kdsdddz1s1n3hzy4049s0dq4j5kiill3j5z47ba";
+      name = "kcharselect-15.12.3.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcolorchooser-15.12.1.tar.xz";
-      sha256 = "1djcknlp97zlwvrs9fswg4v188qs2acb7lzw8y9j2p982d0g1idc";
-      name = "kcolorchooser-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcolorchooser-15.12.3.tar.xz";
+      sha256 = "0paki5clb420w8fhx9y9cyxrf86nz1bp5w6jgkyk5fqdw69d77wk";
+      name = "kcolorchooser-15.12.3.tar.xz";
     };
   };
   kcontacts = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcontacts-15.12.1.tar.xz";
-      sha256 = "0i6mx1ss19g86j55kj47qvrcvqwp6ax7wyg0ar436aa18digfa96";
-      name = "kcontacts-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcontacts-15.12.3.tar.xz";
+      sha256 = "0xavlrf2zxvizv1w620w2wp46qx1267df7qilmws50qmyzdzd8pz";
+      name = "kcontacts-15.12.3.tar.xz";
     };
   };
   kcron = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kcron-15.12.1.tar.xz";
-      sha256 = "04w3017y3955fj3z76ng28fksyzjbqlw09g6g6b9l8nyi5y1zgm0";
-      name = "kcron-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kcron-15.12.3.tar.xz";
+      sha256 = "1dwcqng0128n2d9lk059b94vzyn98xm0yx34wp5qibqg8c7a2z0z";
+      name = "kcron-15.12.3.tar.xz";
     };
   };
   kde-baseapps = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-baseapps-15.12.1.tar.xz";
-      sha256 = "0n0g7jjb2kf8h9nr9sc0l5ia796nc2nzlfxnibyvvlp68sj4ffwd";
-      name = "kde-baseapps-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-baseapps-15.12.3.tar.xz";
+      sha256 = "1rqdbv5lhy7k8i4csp1lqvril7df12lz9vvjqnq7ccbbn67yjcfk";
+      name = "kde-baseapps-15.12.3.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdebugsettings-15.12.1.tar.xz";
-      sha256 = "1b7w5rnbxg0m4xlrlisd1ipv4w0xl5125m5vxvrqdrcsl647xbk0";
-      name = "kdebugsettings-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdebugsettings-15.12.3.tar.xz";
+      sha256 = "1ik2j2i9k3rcfznwia9fxbivsva2ngb31wzrdciircl6i55k4sdd";
+      name = "kdebugsettings-15.12.3.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-dev-scripts-15.12.1.tar.xz";
-      sha256 = "1d2d1r11xnk3wbxgmnkm8k6azbjxz8gm0mpp37lrx5aq181i8598";
-      name = "kde-dev-scripts-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-dev-scripts-15.12.3.tar.xz";
+      sha256 = "0cvcd2yv0xkk0q6zhpyqv0bjnpy6s09aw3kjjyyq5ddai5m5hp4q";
+      name = "kde-dev-scripts-15.12.3.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-dev-utils-15.12.1.tar.xz";
-      sha256 = "1igpf4qa502nsz7rxqmv3phrlj58fgjdbamlrz9fz4czlcd4j8fb";
-      name = "kde-dev-utils-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-dev-utils-15.12.3.tar.xz";
+      sha256 = "1k0d7z7rm6dgzy56dggxjwzzhz9ar2wfmvjs257l6lbjxxxry2gc";
+      name = "kde-dev-utils-15.12.3.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdeedu-data-15.12.1.tar.xz";
-      sha256 = "0avpy6w5n554hxi2qhsfi8n9m1x9wf3faklqzfj650j1574n17yj";
-      name = "kdeedu-data-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdeedu-data-15.12.3.tar.xz";
+      sha256 = "18jssqnkjxxz98rmzd4gv0ix1zbb60qv22k150lqp32kckmgkn0y";
+      name = "kdeedu-data-15.12.3.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdegraphics-mobipocket-15.12.1.tar.xz";
-      sha256 = "0ya6cli7c0yh7myh00b818qydlm481cnszc39b3557iq43qrxd89";
-      name = "kdegraphics-mobipocket-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdegraphics-mobipocket-15.12.3.tar.xz";
+      sha256 = "05fhnh2qs1mgz1hfdvqb5dfd4h2vsz00hb2vl902qprnsjlpc6fb";
+      name = "kdegraphics-mobipocket-15.12.3.tar.xz";
     };
   };
   kdegraphics-strigi-analyzer = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdegraphics-strigi-analyzer-15.12.1.tar.xz";
-      sha256 = "1i0sqdyl2fcg7v0q9c7pvk5v4klzsfphv82knapmkpvlddj7mwyz";
-      name = "kdegraphics-strigi-analyzer-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdegraphics-strigi-analyzer-15.12.3.tar.xz";
+      sha256 = "1bfxmv9pxxd5w2ppm673sdg459w04493p7lp8rwd3n7aa5dhw5fp";
+      name = "kdegraphics-strigi-analyzer-15.12.3.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdegraphics-thumbnailers-15.12.1.tar.xz";
-      sha256 = "03fvrlk6dgj6s6dr3vvhxn9877ay3798kf156hjn9pqx4iypqhz3";
-      name = "kdegraphics-thumbnailers-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdegraphics-thumbnailers-15.12.3.tar.xz";
+      sha256 = "1limkjpdd8n8hcj3ysr3zwa0fyydfjb1m5rl9lwb9mb08bl5qg70";
+      name = "kdegraphics-thumbnailers-15.12.3.tar.xz";
     };
   };
   kde-l10n-ar = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ar-15.12.1.tar.xz";
-      sha256 = "1p417hkkikggy01awyazd1njyq2bs6y1jvspd7ijr3y4w1jia78q";
-      name = "kde-l10n-ar-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ar-15.12.3.tar.xz";
+      sha256 = "1s1xi98zk277rkfiip568712yammb30ld828rspxrl51ysqaj6gs";
+      name = "kde-l10n-ar-15.12.3.tar.xz";
     };
   };
   kde-l10n-bg = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-bg-15.12.1.tar.xz";
-      sha256 = "1l2s8h2rpyp71xs8jkww6s5zi58xxizf38k5xh4jrvx9vias4cl8";
-      name = "kde-l10n-bg-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-bg-15.12.3.tar.xz";
+      sha256 = "19yz3x4f2mkqfpa37gzgkqmmka1xs5fnr54w7w0lz7scmi3pfqyp";
+      name = "kde-l10n-bg-15.12.3.tar.xz";
     };
   };
   kde-l10n-bs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-bs-15.12.1.tar.xz";
-      sha256 = "10a5680bl5w30ynndf019627l235bx2v5bi5yyx27l7ki3infs86";
-      name = "kde-l10n-bs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-bs-15.12.3.tar.xz";
+      sha256 = "1k8kawr0psvlg6cgryqwwjb59g209bz08n8h7jg5h6vkb784v3bb";
+      name = "kde-l10n-bs-15.12.3.tar.xz";
     };
   };
   kde-l10n-ca = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ca-15.12.1.tar.xz";
-      sha256 = "1841vmsf1iya41zwkcpgmcs2agc825l8mjbpmvpa5d5xyh9nsyp3";
-      name = "kde-l10n-ca-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ca-15.12.3.tar.xz";
+      sha256 = "0hf6cml2hw5mj5iwa5cbp56a6ns3qzy21c0c167p6yp2i6kshzcb";
+      name = "kde-l10n-ca-15.12.3.tar.xz";
     };
   };
   kde-l10n-ca_valencia = {
-    version = "ca_valencia-15.12.1";
+    version = "ca_valencia-15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ca@valencia-15.12.1.tar.xz";
-      sha256 = "0yz30y1khvsng166wkq49kr17vv8y67n3cns5y6zrnq6wb7zplri";
-      name = "kde-l10n-ca_valencia-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ca@valencia-15.12.3.tar.xz";
+      sha256 = "0ibamck48cklkx6pjvcyw9bjfwnzib82822pagwrzgrr3g51djgf";
+      name = "kde-l10n-ca_valencia-15.12.3.tar.xz";
     };
   };
   kde-l10n-cs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-cs-15.12.1.tar.xz";
-      sha256 = "1vvi8mlj3sxwvpbz5fp2yhkzm1933nfmmhhfklpj264dynw6jxzm";
-      name = "kde-l10n-cs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-cs-15.12.3.tar.xz";
+      sha256 = "1vp1aisfp0qw94w1kn66sxa79askj8yqn70adhf6q37rc8x3hz6z";
+      name = "kde-l10n-cs-15.12.3.tar.xz";
     };
   };
   kde-l10n-da = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-da-15.12.1.tar.xz";
-      sha256 = "00vy9if529za7iybb8i7xxdazd8f4y9kiy1yjpgky39yhsjp65bw";
-      name = "kde-l10n-da-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-da-15.12.3.tar.xz";
+      sha256 = "0z7p992xinf0hw646mp5bgi93890kivs8kn407m1m4m0334m687c";
+      name = "kde-l10n-da-15.12.3.tar.xz";
     };
   };
   kde-l10n-de = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-de-15.12.1.tar.xz";
-      sha256 = "0s9ibm1sjw1xa4gx36g0midy2wvc8baixaq7ldv23a56gr9ls37a";
-      name = "kde-l10n-de-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-de-15.12.3.tar.xz";
+      sha256 = "0f2z6qpv6qzajmh91skqbx6vn14ih74r3yzavj9xwzw940apiw34";
+      name = "kde-l10n-de-15.12.3.tar.xz";
     };
   };
   kde-l10n-el = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-el-15.12.1.tar.xz";
-      sha256 = "16xfri6pv01vvxh47h0an2gy9hd38l0lvnmvq33kf60424p20iy9";
-      name = "kde-l10n-el-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-el-15.12.3.tar.xz";
+      sha256 = "0pdx8zlv2vv33iq2581yl67c3ly37s7hhg3m9lnnlm3wnybj658r";
+      name = "kde-l10n-el-15.12.3.tar.xz";
     };
   };
   kde-l10n-en_GB = {
-    version = "en_GB-15.12.1";
+    version = "en_GB-15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-en_GB-15.12.1.tar.xz";
-      sha256 = "170hd2g8a7dafsjr35lkpc9wwiwj0gsg0bmrir3dmqjw78fkfrjw";
-      name = "kde-l10n-en_GB-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-en_GB-15.12.3.tar.xz";
+      sha256 = "041hwzh05ryqkzll6klva9cq7n0mcyqi8b7pgx0argkc68mn123y";
+      name = "kde-l10n-en_GB-15.12.3.tar.xz";
     };
   };
   kde-l10n-eo = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-eo-15.12.1.tar.xz";
-      sha256 = "0jrhrr4rxz9qfapx2gvw8i7q17fc4zzp45q1scz0h7cvnmw087ac";
-      name = "kde-l10n-eo-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-eo-15.12.3.tar.xz";
+      sha256 = "1nrrk5a9m15xyj97shpxwnw4vjnafmwh25mq8906z150mr8fy4na";
+      name = "kde-l10n-eo-15.12.3.tar.xz";
     };
   };
   kde-l10n-es = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-es-15.12.1.tar.xz";
-      sha256 = "1f54wg365mqbcgf93rs6lay78ac9zijff0kszylzjm1k2a2vl5wj";
-      name = "kde-l10n-es-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-es-15.12.3.tar.xz";
+      sha256 = "0bhws59jd9vbfdy7kv8d7gpsg5a39z4jkypd3pyqk98v0ahxlj5p";
+      name = "kde-l10n-es-15.12.3.tar.xz";
     };
   };
   kde-l10n-et = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-et-15.12.1.tar.xz";
-      sha256 = "0arrgznymzv4vfc97g40b51z3szbg7y4k1nncl01w0758szrp6c0";
-      name = "kde-l10n-et-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-et-15.12.3.tar.xz";
+      sha256 = "0lafw4b9qdfy091w5dvhp9idn29p7in05p8jlvpa39v2cxmp271q";
+      name = "kde-l10n-et-15.12.3.tar.xz";
     };
   };
   kde-l10n-eu = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-eu-15.12.1.tar.xz";
-      sha256 = "15dpm0isgh8645qwqw5mza295hb8ls6lp2pnil1iy2lpcmsr53cr";
-      name = "kde-l10n-eu-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-eu-15.12.3.tar.xz";
+      sha256 = "0p7lrd3k3mjxnhk4mr1p6znjp8j14xr93lg83s3v90w4vd34frsz";
+      name = "kde-l10n-eu-15.12.3.tar.xz";
     };
   };
   kde-l10n-fa = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-fa-15.12.1.tar.xz";
-      sha256 = "1867bxi0bvy5dgig41z4gwghnkjgy43h4i5w65al8djf0haqyr52";
-      name = "kde-l10n-fa-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-fa-15.12.3.tar.xz";
+      sha256 = "0gzx0bz9gv4kwd89ryny9qf4d7fjvicai54ryk3z3qibs3sy3g66";
+      name = "kde-l10n-fa-15.12.3.tar.xz";
     };
   };
   kde-l10n-fi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-fi-15.12.1.tar.xz";
-      sha256 = "1028psgc58wk5lp245jk905w54m654pmwkfj24g06jxas65pglrd";
-      name = "kde-l10n-fi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-fi-15.12.3.tar.xz";
+      sha256 = "1nh79mkcn5la6wnbpclcbcg6gia6srcv87462wax4sbhmz7b3gh8";
+      name = "kde-l10n-fi-15.12.3.tar.xz";
     };
   };
   kde-l10n-fr = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-fr-15.12.1.tar.xz";
-      sha256 = "0hi3dzd07ns8hrm7rv6hxx1b6idwmgvr3jgdmzs2883gkjivv6g8";
-      name = "kde-l10n-fr-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-fr-15.12.3.tar.xz";
+      sha256 = "1gwwc596p6mqjbjlhcz57hkc30slb5r3qgmnm5x68jlp4glhyyfm";
+      name = "kde-l10n-fr-15.12.3.tar.xz";
     };
   };
   kde-l10n-ga = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ga-15.12.1.tar.xz";
-      sha256 = "1gq7j053c3lv30pmf0q2xlsazyl21jgpcr0kfmza6yrg5cxaivjb";
-      name = "kde-l10n-ga-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ga-15.12.3.tar.xz";
+      sha256 = "134r2i4f6j2db24rlc2y50da98spjwv5crd3yw27k4m2whw28g1q";
+      name = "kde-l10n-ga-15.12.3.tar.xz";
     };
   };
   kde-l10n-gl = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-gl-15.12.1.tar.xz";
-      sha256 = "1pmizbmfqi95lcwbka5h87f015p3ml1vf59npkchfq6v7iv45zxf";
-      name = "kde-l10n-gl-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-gl-15.12.3.tar.xz";
+      sha256 = "1bpki1gk1gc5rqrrwkhil44mxmh76v5fygwvvlglk7rwyxkm0bfn";
+      name = "kde-l10n-gl-15.12.3.tar.xz";
     };
   };
   kde-l10n-he = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-he-15.12.1.tar.xz";
-      sha256 = "1kyf48hpj42hzc75r1s1js730n0gw94ldcrap3ypd1vjzg67f6wn";
-      name = "kde-l10n-he-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-he-15.12.3.tar.xz";
+      sha256 = "12da700i3dbim64f5ybgfp5s8rky8s9828qklsnvrw6gj9i1qdh8";
+      name = "kde-l10n-he-15.12.3.tar.xz";
     };
   };
   kde-l10n-hi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-hi-15.12.1.tar.xz";
-      sha256 = "0rarsx7y0plr1l0vh5nx4dm9xdq69wr3szcdcvlxx1xdx0f2xyxk";
-      name = "kde-l10n-hi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-hi-15.12.3.tar.xz";
+      sha256 = "0r5z5652j52j16gdb08z1wnfa8vr871f7msip2xikmfm3kcgiwki";
+      name = "kde-l10n-hi-15.12.3.tar.xz";
     };
   };
   kde-l10n-hr = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-hr-15.12.1.tar.xz";
-      sha256 = "15gxrrla5gwvwsx5ncf97naj9p09x3g03jbxkpzjf2vn4xgkq7wf";
-      name = "kde-l10n-hr-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-hr-15.12.3.tar.xz";
+      sha256 = "1mz95pqd3pslg1f5cl1n8s35j19wijhhqpa64m6ahjm82p3dfqiz";
+      name = "kde-l10n-hr-15.12.3.tar.xz";
     };
   };
   kde-l10n-hu = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-hu-15.12.1.tar.xz";
-      sha256 = "15cw97fjcbqn6n6h03mldf40vjsmzzjwgb63z0qlcg5s87yl8lik";
-      name = "kde-l10n-hu-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-hu-15.12.3.tar.xz";
+      sha256 = "0gz3lvzpf58j0jdzmjg16nkz3078gjzlfwbanx5w6f4dfqp9ha4q";
+      name = "kde-l10n-hu-15.12.3.tar.xz";
     };
   };
   kde-l10n-ia = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ia-15.12.1.tar.xz";
-      sha256 = "1ab7pivq4xbzvjwq18rnw1c7lyaz0yyhfqkkw0w31qdvh8zx91xg";
-      name = "kde-l10n-ia-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ia-15.12.3.tar.xz";
+      sha256 = "0flv662j20sqfd0cgy2p6wr2fk41sq47sxf2gkbmhr7n7n6an1fr";
+      name = "kde-l10n-ia-15.12.3.tar.xz";
     };
   };
   kde-l10n-id = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-id-15.12.1.tar.xz";
-      sha256 = "1w7s7m7p4mia0q9x32rcmdszsz0x7zw210pssw1zk3vh9dc29f1j";
-      name = "kde-l10n-id-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-id-15.12.3.tar.xz";
+      sha256 = "07r4y1hnqz3xb649gvp818alwzyci8657fi4f3lpj8z54dngddx0";
+      name = "kde-l10n-id-15.12.3.tar.xz";
     };
   };
   kde-l10n-is = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-is-15.12.1.tar.xz";
-      sha256 = "0w1b8fsw3q6ry63bs27s7rbv9q5cps3kd5rd4bhkja0v950p2lfg";
-      name = "kde-l10n-is-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-is-15.12.3.tar.xz";
+      sha256 = "14xs3n9468l4qgw5bpm57k4xmh37ixjr3sq370fbfmbrifrydrsb";
+      name = "kde-l10n-is-15.12.3.tar.xz";
     };
   };
   kde-l10n-it = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-it-15.12.1.tar.xz";
-      sha256 = "03cal5i75540q6vk8ln32lfg93s1hy02qnnajggm96ncpmlw1fp4";
-      name = "kde-l10n-it-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-it-15.12.3.tar.xz";
+      sha256 = "0arvj4ms0qc283i1xqdmh6x8qjgjfsld57y341xk55b1birq87dp";
+      name = "kde-l10n-it-15.12.3.tar.xz";
     };
   };
   kde-l10n-ja = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ja-15.12.1.tar.xz";
-      sha256 = "1d8p2pvz5h9mr0agbazggjd363h4ggmxs35lfkc41sw2ka8wc7zk";
-      name = "kde-l10n-ja-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ja-15.12.3.tar.xz";
+      sha256 = "1fby4r9aam0f31xlp00lmnhi156wfb3rbvwffvhm9qwam3gnypv2";
+      name = "kde-l10n-ja-15.12.3.tar.xz";
     };
   };
   kde-l10n-kk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-kk-15.12.1.tar.xz";
-      sha256 = "06pr04sq9szkgvgrj0saiwc5axqv09sz48alz97qvhprfi63k7gm";
-      name = "kde-l10n-kk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-kk-15.12.3.tar.xz";
+      sha256 = "04yf8m84ywf6bzq3dfxxxcgz2syy4i72q5xjq3sba76p1w9wz8hf";
+      name = "kde-l10n-kk-15.12.3.tar.xz";
     };
   };
   kde-l10n-km = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-km-15.12.1.tar.xz";
-      sha256 = "1j0jf01j12y1jsyx8n47nz5wjwk545z6wn3hp8shkf3gfrda6x8h";
-      name = "kde-l10n-km-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-km-15.12.3.tar.xz";
+      sha256 = "0q70agf08ln5xfg4hc0rw39qiq4mn0jq418d8f53qkdjvrj07hs2";
+      name = "kde-l10n-km-15.12.3.tar.xz";
     };
   };
   kde-l10n-ko = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ko-15.12.1.tar.xz";
-      sha256 = "08hknapyy10205h71zapj3n5k46gqjjfd7acpqz85ff92l0iryxd";
-      name = "kde-l10n-ko-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ko-15.12.3.tar.xz";
+      sha256 = "0545nv721g2xlljv1jbq42j9b6g2l19yclv0lmy07dp0fx0ms2kc";
+      name = "kde-l10n-ko-15.12.3.tar.xz";
     };
   };
   kde-l10n-lt = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-lt-15.12.1.tar.xz";
-      sha256 = "0l844nsr0najfhfbqzwhi4pvagir9fvq2gx2p1xkfk06m1ki1krw";
-      name = "kde-l10n-lt-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-lt-15.12.3.tar.xz";
+      sha256 = "0sc9g2iya3k4pzwmlcjlyvf25dag9z2ckbk2gz0fzzrwgvn61875";
+      name = "kde-l10n-lt-15.12.3.tar.xz";
     };
   };
   kde-l10n-lv = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-lv-15.12.1.tar.xz";
-      sha256 = "09pnn4m70655pn9ycqpmxlich8pih5j0kgqa64r3ip2gsw4gx5js";
-      name = "kde-l10n-lv-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-lv-15.12.3.tar.xz";
+      sha256 = "0mllwxbcvfgvmxcv23azchkvirlamgh16hzi5575qd8mprxxayjx";
+      name = "kde-l10n-lv-15.12.3.tar.xz";
     };
   };
   kde-l10n-mr = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-mr-15.12.1.tar.xz";
-      sha256 = "1nqvacfyar88zgq1h836r6amm56qk8whr4xh7q571969qmcbz8mc";
-      name = "kde-l10n-mr-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-mr-15.12.3.tar.xz";
+      sha256 = "1sg9s1d6yg6pjjqp986lixg5w8g3y9a0hi15iyv6iww2iwab821w";
+      name = "kde-l10n-mr-15.12.3.tar.xz";
     };
   };
   kde-l10n-nb = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-nb-15.12.1.tar.xz";
-      sha256 = "0h9w9ya8ridprsav2ypn1rl92gdkx7cdnzjhjfyb028c6mrzx2xl";
-      name = "kde-l10n-nb-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-nb-15.12.3.tar.xz";
+      sha256 = "0841zkw34afiq7kpl65mjxl66fvb7pbc2m5c7cbbpykb92hqy4gw";
+      name = "kde-l10n-nb-15.12.3.tar.xz";
     };
   };
   kde-l10n-nds = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-nds-15.12.1.tar.xz";
-      sha256 = "0xj644sdicdqg4f5qvvmb3gzdw46rcma1bz2wr19prismswm61q4";
-      name = "kde-l10n-nds-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-nds-15.12.3.tar.xz";
+      sha256 = "1y0svbp1fgr6azfqpicvfxz1bbfkkn27l91rl8mhpaqz79zmdsjz";
+      name = "kde-l10n-nds-15.12.3.tar.xz";
     };
   };
   kde-l10n-nl = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-nl-15.12.1.tar.xz";
-      sha256 = "00wimacv53ggjrccm33mm406yd501c57pkvzdvzzx6ljdq0gz3j1";
-      name = "kde-l10n-nl-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-nl-15.12.3.tar.xz";
+      sha256 = "0l2l0hypza8hrrz86pahvkn4qdwg1bzdsv4mk0w3f8anlfv5nlhy";
+      name = "kde-l10n-nl-15.12.3.tar.xz";
     };
   };
   kde-l10n-nn = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-nn-15.12.1.tar.xz";
-      sha256 = "13cb7inz00i0cj9da3zhlbh6mb3rrya4c79ydy2gvwj5p54bdbxy";
-      name = "kde-l10n-nn-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-nn-15.12.3.tar.xz";
+      sha256 = "1ryqkbjrc9fam4wlpfx3af5mppajcpf4qj6ghh16y2vjpxmy6226";
+      name = "kde-l10n-nn-15.12.3.tar.xz";
     };
   };
   kde-l10n-pa = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-pa-15.12.1.tar.xz";
-      sha256 = "1f58fnmlzgsyfmn9f2lfsla1v0ynpmg4d5x6kk8b92a6ad2an9dc";
-      name = "kde-l10n-pa-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-pa-15.12.3.tar.xz";
+      sha256 = "0dq0sv7yh8xkk5g005q8mh6c5drzp2alday28lz2i4a2wi6m1pbn";
+      name = "kde-l10n-pa-15.12.3.tar.xz";
     };
   };
   kde-l10n-pl = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-pl-15.12.1.tar.xz";
-      sha256 = "0wfl6sgdbzwbg00c8rqj9i2avi46vdppdjk48w222j9cibf1ifwp";
-      name = "kde-l10n-pl-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-pl-15.12.3.tar.xz";
+      sha256 = "186lb0ydgcgwmpjasdjnj1i6cn43m1l26lvh7c97kqmh0k7ixwbl";
+      name = "kde-l10n-pl-15.12.3.tar.xz";
     };
   };
   kde-l10n-pt = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-pt-15.12.1.tar.xz";
-      sha256 = "0ljxz362ahz1r8hvvh8zliiki3jmsqzx656jn5f6g3c4xjxmmhd9";
-      name = "kde-l10n-pt-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-pt-15.12.3.tar.xz";
+      sha256 = "1s71gn3xb98y5s6ly9qfjh51afk8w8ml3xqiri3vi1c7li3v6kas";
+      name = "kde-l10n-pt-15.12.3.tar.xz";
     };
   };
   kde-l10n-pt_BR = {
-    version = "pt_BR-15.12.1";
+    version = "pt_BR-15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-pt_BR-15.12.1.tar.xz";
-      sha256 = "072jn9r4sfi62mb5yh6ayisana18da0xrvdf9r2c03rhl1hlqiiq";
-      name = "kde-l10n-pt_BR-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-pt_BR-15.12.3.tar.xz";
+      sha256 = "1iq83ycsilracwa1cml7dliy6vsf7frk4k0rzawnprygnf89iavr";
+      name = "kde-l10n-pt_BR-15.12.3.tar.xz";
     };
   };
   kde-l10n-ro = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ro-15.12.1.tar.xz";
-      sha256 = "0pp328zj5v50paf7xgajh2l4mk75hg3am6xyiw7p94fx3m6lnw9g";
-      name = "kde-l10n-ro-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ro-15.12.3.tar.xz";
+      sha256 = "1i4kmxjc9mr8ybg4gnbhdanp7s5illknaxh0av8v45an7j051vjd";
+      name = "kde-l10n-ro-15.12.3.tar.xz";
     };
   };
   kde-l10n-ru = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ru-15.12.1.tar.xz";
-      sha256 = "1sg38y0778ld1cjvvm2zfn8gmav195dak52596lpzklh6ahnp9dc";
-      name = "kde-l10n-ru-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ru-15.12.3.tar.xz";
+      sha256 = "1xbd5nvyf6ckdry0c5d52s3qrnqbnmndbnbxz7ayqllz6b61vmp0";
+      name = "kde-l10n-ru-15.12.3.tar.xz";
     };
   };
   kde-l10n-sk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-sk-15.12.1.tar.xz";
-      sha256 = "16nxrz95x558n5kqvs8q0rdy8lqas0w7zlgr910v92497hsmxmsg";
-      name = "kde-l10n-sk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-sk-15.12.3.tar.xz";
+      sha256 = "03i2ngldf35ix4pgyv6pjjzfg4i330dmyml9rd9v6cspm0vpq7r2";
+      name = "kde-l10n-sk-15.12.3.tar.xz";
     };
   };
   kde-l10n-sl = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-sl-15.12.1.tar.xz";
-      sha256 = "128jp5pis4np8734dn8j77xf2h8a8hq041gnjdlfd0yvq61pn9dk";
-      name = "kde-l10n-sl-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-sl-15.12.3.tar.xz";
+      sha256 = "08cp9dzvii5afjck3wx05q7mjwsd10g1yg2bsxw4qldjzad31xhq";
+      name = "kde-l10n-sl-15.12.3.tar.xz";
     };
   };
   kde-l10n-sr = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-sr-15.12.1.tar.xz";
-      sha256 = "0cmchn7niddx48lvjflzvqv0xlbp1fxwr492ldb8vs0l71ifsl6v";
-      name = "kde-l10n-sr-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-sr-15.12.3.tar.xz";
+      sha256 = "0j8gfj1qx10yllj5vq85h4pw2l8hq1kimgm315v4wwyr4jyf4vi7";
+      name = "kde-l10n-sr-15.12.3.tar.xz";
     };
   };
   kde-l10n-sv = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-sv-15.12.1.tar.xz";
-      sha256 = "02sh0z394bd03m0as4n6qdk9mm8yy8z80b2xk9d42f27v6snqr29";
-      name = "kde-l10n-sv-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-sv-15.12.3.tar.xz";
+      sha256 = "0ijyxzm7akcpkf5vwppay063vkbn6rz8irc4yi9flc5mm1rpmb64";
+      name = "kde-l10n-sv-15.12.3.tar.xz";
     };
   };
   kde-l10n-tr = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-tr-15.12.1.tar.xz";
-      sha256 = "18rlg2xdif54npfi2dhw2my494pbg089r3wvl6msc17nf0c72w10";
-      name = "kde-l10n-tr-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-tr-15.12.3.tar.xz";
+      sha256 = "1yyz8zf10jn8v5vz2h08m88l12gz95hsdvld4h8imbqc4b8ih9xh";
+      name = "kde-l10n-tr-15.12.3.tar.xz";
     };
   };
   kde-l10n-ug = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-ug-15.12.1.tar.xz";
-      sha256 = "1dkv3vqa66fvyksqxjdvrm6jmks07dp34934ccx9dm2kqq0nciz9";
-      name = "kde-l10n-ug-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-ug-15.12.3.tar.xz";
+      sha256 = "0db4pf7j6m376irsby31qz42z4d0m45i1zhqmn5mplrq8hi3sy5n";
+      name = "kde-l10n-ug-15.12.3.tar.xz";
     };
   };
   kde-l10n-uk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-uk-15.12.1.tar.xz";
-      sha256 = "15vl45g85f9xncn2dxz527kxig151iddf1pbh57hngdhdirz98cd";
-      name = "kde-l10n-uk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-uk-15.12.3.tar.xz";
+      sha256 = "0xsn75g7dw8p0gxfmk2xkr6cix5wvglj2hhbbcqdzixm0bnshiwj";
+      name = "kde-l10n-uk-15.12.3.tar.xz";
     };
   };
   kde-l10n-wa = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-wa-15.12.1.tar.xz";
-      sha256 = "192rb9hrfw9b525czwc33x2djjg9klm5icdx4l7jp0qsrwzdgr0g";
-      name = "kde-l10n-wa-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-wa-15.12.3.tar.xz";
+      sha256 = "1zx5k0hnh17015c1jcf3hgbi3abnsrdr5zl9m06lvsccl32rcgla";
+      name = "kde-l10n-wa-15.12.3.tar.xz";
     };
   };
   kde-l10n-zh_CN = {
-    version = "zh_CN-15.12.1";
+    version = "zh_CN-15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-zh_CN-15.12.1.tar.xz";
-      sha256 = "055prxx6dspsyp3j51a8chmg6fdzl0ncjkhhyr21hlfiwv91fac0";
-      name = "kde-l10n-zh_CN-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-zh_CN-15.12.3.tar.xz";
+      sha256 = "0lfm6q4xk5c5rywivhg6dbs5dczddixz4jjfdz5gb2xmnv5ns9z7";
+      name = "kde-l10n-zh_CN-15.12.3.tar.xz";
     };
   };
   kde-l10n-zh_TW = {
-    version = "zh_TW-15.12.1";
+    version = "zh_TW-15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-l10n/kde-l10n-zh_TW-15.12.1.tar.xz";
-      sha256 = "14kargm5s1vb6ylf7nrnv1s3pbjaplmbi8kr4qrggcyinda4wp74";
-      name = "kde-l10n-zh_TW-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-l10n/kde-l10n-zh_TW-15.12.3.tar.xz";
+      sha256 = "1s0gp678sq6zxk9gkzhmkx1c0nxzx0n08pszv737a76lnnzg0fb0";
+      name = "kde-l10n-zh_TW-15.12.3.tar.xz";
     };
   };
   kdelibs = {
-    version = "4.14.16";
+    version = "4.14.18";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdelibs-4.14.16.tar.xz";
-      sha256 = "1amkwrwjm2v0jd1rl1n0pfi8ahvzaszj03093bmxqllrqhqbkxkv";
-      name = "kdelibs-4.14.16.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdelibs-4.14.18.tar.xz";
+      sha256 = "0qyfsci3z4vm79c5xkdk45qlh63as1iyfdgk3iny6q9c5wwqd3kp";
+      name = "kdelibs-4.14.18.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdenetwork-filesharing-15.12.1.tar.xz";
-      sha256 = "15fj3kk76gg6vk43yiz508cks1l9yazlhmqf7s4q0b9xwmvdahsj";
-      name = "kdenetwork-filesharing-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdenetwork-filesharing-15.12.3.tar.xz";
+      sha256 = "0psln12gnyf7pp6r01p7bi5lygqpg5frfkc8hh1wn982i1vbkn8s";
+      name = "kdenetwork-filesharing-15.12.3.tar.xz";
     };
   };
   kdenetwork-strigi-analyzers = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdenetwork-strigi-analyzers-15.12.1.tar.xz";
-      sha256 = "1nwckiggwrmvsdhyfmhqv1w79zcvzh4s2jyivyprvk418c1qy69b";
-      name = "kdenetwork-strigi-analyzers-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdenetwork-strigi-analyzers-15.12.3.tar.xz";
+      sha256 = "0yisyhic3nmbj7a0csjafhl3mjcg3hqa8pwfrkwwm848b67n9qls";
+      name = "kdenetwork-strigi-analyzers-15.12.3.tar.xz";
     };
   };
   kdenlive = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdenlive-15.12.1.tar.xz";
-      sha256 = "1j7mpjwis9n99dsyax7swqmx45g9mw46lcn063m0rsdzsh905yrk";
-      name = "kdenlive-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdenlive-15.12.3.tar.xz";
+      sha256 = "0svw8dms0qha4mbnyldm0cwvy52ikly3x26b9q8psayjd0pbbb5p";
+      name = "kdenlive-15.12.3.tar.xz";
     };
   };
   kdepim = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdepim-15.12.1.tar.xz";
-      sha256 = "0r1l3za5jbdvr4x6hv0d94d8lwa1a5qcg3q83wn1jrb6mlfc1f03";
-      name = "kdepim-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdepim-15.12.3.tar.xz";
+      sha256 = "0niy2wfrarnrphwwi6jp2g0xj5dbvvcmdjgprdrw3zn7ni7kxa9q";
+      name = "kdepim-15.12.3.tar.xz";
     };
   };
   kdepimlibs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdepimlibs-15.12.1.tar.xz";
-      sha256 = "1f5j4alzmpm4scvn6k4mg9ykdsi0b6r28h2bisq39apn0k6fzadl";
-      name = "kdepimlibs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdepimlibs-15.12.3.tar.xz";
+      sha256 = "17dn4yals62657dnx5adm9622z5bmwzl2nqgidcvflamvnvjj2b1";
+      name = "kdepimlibs-15.12.3.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdepim-runtime-15.12.1.tar.xz";
-      sha256 = "0l6la5jds6byg9ibphlbf8yywgfjyin4w02ik16h3mm01rl5d1mn";
-      name = "kdepim-runtime-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdepim-runtime-15.12.3.tar.xz";
+      sha256 = "1ljsn2b5ylzsr8mm48l4k84bgc9d6h9ilv46zgiciisgqs0xd4y3";
+      name = "kdepim-runtime-15.12.3.tar.xz";
     };
   };
   kde-runtime = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kde-runtime-15.12.1.tar.xz";
-      sha256 = "19arkcj95dysxhanbh0armwimxph3s7ljhvgbzdi7r4glm9aq0kn";
-      name = "kde-runtime-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kde-runtime-15.12.3.tar.xz";
+      sha256 = "097h9kjqikr4qxj6swkh2r90havaw6zxs12kkic0qkmvbxxa6qdj";
+      name = "kde-runtime-15.12.3.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdesdk-kioslaves-15.12.1.tar.xz";
-      sha256 = "198i8cfz194smlhj8rafmkjbgzk1wmiw1gki4mb9vvk1gddgxc65";
-      name = "kdesdk-kioslaves-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdesdk-kioslaves-15.12.3.tar.xz";
+      sha256 = "0605aldqng33cd44qap2bargsf99jlrclsw84pv2hh4m33qlxkhi";
+      name = "kdesdk-kioslaves-15.12.3.tar.xz";
     };
   };
   kdesdk-strigi-analyzers = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdesdk-strigi-analyzers-15.12.1.tar.xz";
-      sha256 = "0lcn0b58574kwsg7j5qyf46vjkbvsl7w8y9wi983rd06dhfgql5l";
-      name = "kdesdk-strigi-analyzers-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdesdk-strigi-analyzers-15.12.3.tar.xz";
+      sha256 = "0jc2dvnpmr6hw58nfmnw7lmys74zgl0m5vbmp27vkain95wab17c";
+      name = "kdesdk-strigi-analyzers-15.12.3.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdesdk-thumbnailers-15.12.1.tar.xz";
-      sha256 = "18fbgwb8bil90arbylw4605xk240g21saaw39zlx203q8bmnm7cm";
-      name = "kdesdk-thumbnailers-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdesdk-thumbnailers-15.12.3.tar.xz";
+      sha256 = "0k67zx5c2qsrk3nnnrs5ir0z8c42lp4ig9l82brv35iw3frgfyr9";
+      name = "kdesdk-thumbnailers-15.12.3.tar.xz";
     };
   };
   kdewebdev = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdewebdev-15.12.1.tar.xz";
-      sha256 = "1zmbagi1fqlr2y74hghlbs8y7kbaxx739vjhxxvd8qn4akhgij92";
-      name = "kdewebdev-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdewebdev-15.12.3.tar.xz";
+      sha256 = "1hn0s72695mm7b3lqx45d2rbm639p3la1v95274il8nd6qnxfd1h";
+      name = "kdewebdev-15.12.3.tar.xz";
     };
   };
   kdf = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdf-15.12.1.tar.xz";
-      sha256 = "0g0b2hqsls8nrwrqj78v6m38h4szsr0hs9bwfbrv63ppjm6a8272";
-      name = "kdf-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdf-15.12.3.tar.xz";
+      sha256 = "0h37405qiz5478fdm8k7h5hmpmznzrrb6a55grcc9jnp4qxqhdk7";
+      name = "kdf-15.12.3.tar.xz";
     };
   };
   kdiamond = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kdiamond-15.12.1.tar.xz";
-      sha256 = "12xl2h3hcb4c7sm1v9p9cqcflqi30cfqhjj6vjwwb474pjffxfdw";
-      name = "kdiamond-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kdiamond-15.12.3.tar.xz";
+      sha256 = "1p5a26dw4sasfk0bmf79zwcp60s4wqk65169vn73nn51dkyplr0z";
+      name = "kdiamond-15.12.3.tar.xz";
     };
   };
   kfloppy = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kfloppy-15.12.1.tar.xz";
-      sha256 = "1hrr4rfk63q4r7lbqq6nn96camcm5jq41qnvx6cm4pqqd4a8z6hp";
-      name = "kfloppy-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kfloppy-15.12.3.tar.xz";
+      sha256 = "1dsnv89n48aj1pcx6r64ds9pkafb0d8gpmw8ps0mhiwyhzjik0af";
+      name = "kfloppy-15.12.3.tar.xz";
     };
   };
   kfourinline = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kfourinline-15.12.1.tar.xz";
-      sha256 = "1xj3krs20j3df3mkbav1nmwjaw524kif6g5qp36jipv9f58zw73g";
-      name = "kfourinline-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kfourinline-15.12.3.tar.xz";
+      sha256 = "1j0yhwwsr6kxynhyj8m9bwckz49rp33y8b7br8s4i186byjviw6f";
+      name = "kfourinline-15.12.3.tar.xz";
     };
   };
   kgeography = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kgeography-15.12.1.tar.xz";
-      sha256 = "0rvq9a4l4yjyk2bmlwppjmik3pfkhbxrp9105136n4vskizhrm8h";
-      name = "kgeography-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kgeography-15.12.3.tar.xz";
+      sha256 = "19sqrgj08ilf43za4l1apz5whpnxhy9aafygxnklyl6xwkldfa56";
+      name = "kgeography-15.12.3.tar.xz";
     };
   };
   kget = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kget-15.12.1.tar.xz";
-      sha256 = "1nqiw64yaz7kw58cldjjwdmlilrg9hxrlqwd2r7d0ip3mid5clkj";
-      name = "kget-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kget-15.12.3.tar.xz";
+      sha256 = "0ks210pxs4phrc0k05zaf0ip91yzg5xycfdac1rz4snn3wd5x8x5";
+      name = "kget-15.12.3.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kgoldrunner-15.12.1.tar.xz";
-      sha256 = "0rlhqvksyi0b79z955d3anagk5p5k4b9nikr8fsb64xzq7pjwn42";
-      name = "kgoldrunner-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kgoldrunner-15.12.3.tar.xz";
+      sha256 = "19pvabs8fbzq6j9l8v2bdvz8rbzhmav14hymxf0fndg3b5qi1v46";
+      name = "kgoldrunner-15.12.3.tar.xz";
     };
   };
   kgpg = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kgpg-15.12.1.tar.xz";
-      sha256 = "1ylns50237qr3af9i66n3v31qm6n1dd64j09smbjy6ij010ja4l3";
-      name = "kgpg-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kgpg-15.12.3.tar.xz";
+      sha256 = "1fw74kpd8f2hm82l2sn8nvi4dzrw1i2xgd5dkfhj1c8frnp4akrn";
+      name = "kgpg-15.12.3.tar.xz";
     };
   };
   khangman = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/khangman-15.12.1.tar.xz";
-      sha256 = "12xkqa8i53km3nwi9kzlclr29hg185pcjmsd6grzkyh3brqz40y2";
-      name = "khangman-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/khangman-15.12.3.tar.xz";
+      sha256 = "1a0jbg0xfnjji1y946d8c1dmm8awdf6j4r3w226fmci2q764ap4l";
+      name = "khangman-15.12.3.tar.xz";
     };
   };
   kholidays = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kholidays-15.12.1.tar.xz";
-      sha256 = "01ycl8j4nsc454wkk7ir5q38j4xlqcq05bgapks04s9lws1582dz";
-      name = "kholidays-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kholidays-15.12.3.tar.xz";
+      sha256 = "1hr253vc5r3fq2vkrl175zql8z146h5zpikq6wlxabh86isri07b";
+      name = "kholidays-15.12.3.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kidentitymanagement-15.12.1.tar.xz";
-      sha256 = "12adkn01h5392fqixiap62cql20sijjm23c666kabwdmji98183p";
-      name = "kidentitymanagement-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kidentitymanagement-15.12.3.tar.xz";
+      sha256 = "16v4ykbgiw06xdrd74gnjhwlvdjs926zdfmnn1gzhf2isyz0c4jp";
+      name = "kidentitymanagement-15.12.3.tar.xz";
     };
   };
   kig = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kig-15.12.1.tar.xz";
-      sha256 = "0x3g1ipxrqvd7pxpc2kccv0r4m2qnasarjcxz6ljz3227xzcc5zf";
-      name = "kig-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kig-15.12.3.tar.xz";
+      sha256 = "12wf10d9579jhygrch4avacnxkhrmiyp2ci3kccyvva09cjdahpb";
+      name = "kig-15.12.3.tar.xz";
     };
   };
   kigo = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kigo-15.12.1.tar.xz";
-      sha256 = "0b3ngl9ndgfbbihp1dikii40r8kbpi8yz9s0f4jadp6gqna6xjl5";
-      name = "kigo-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kigo-15.12.3.tar.xz";
+      sha256 = "15n6chq4mjynh5b4g2mbk1qjmgxlfzln5fl19i6qi11xd5yanz50";
+      name = "kigo-15.12.3.tar.xz";
     };
   };
   killbots = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/killbots-15.12.1.tar.xz";
-      sha256 = "1qvy6y4rbapp2y7vd2ammbiqxxqp3dbpyy16fyd7h08639wbrl7f";
-      name = "killbots-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/killbots-15.12.3.tar.xz";
+      sha256 = "14mlmi958sz3nf5l1v2mq5ahfiqnb3m9a32hqfz2d5vzczrvarxv";
+      name = "killbots-15.12.3.tar.xz";
     };
   };
   kimap = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kimap-15.12.1.tar.xz";
-      sha256 = "0q1n8p4h7n5zad0lwaawh5kb5k6z4wzdr8kbpvhlw0dkp8a504ds";
-      name = "kimap-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kimap-15.12.3.tar.xz";
+      sha256 = "1qk68zjw31hfxr577idn2rirmb8pwxxqcwz56jg9kc6mxff6k2sw";
+      name = "kimap-15.12.3.tar.xz";
     };
   };
   kio-extras = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kio-extras-15.12.1.tar.xz";
-      sha256 = "0crl21kq8ya49hhcgfcch4x9xxjakwgs90yv0qp8zj19k12kl8fn";
-      name = "kio-extras-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kio-extras-15.12.3.tar.xz";
+      sha256 = "1lhg5g9fmfsg7yl0kzi779wilgcfdcx0zhzryqz307dhmvbffs87";
+      name = "kio-extras-15.12.3.tar.xz";
     };
   };
   kiriki = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kiriki-15.12.1.tar.xz";
-      sha256 = "04zyq7nmdlnskzlw0hn78hpcf8rwjq53d7imnai7gvbxgcv2qf7a";
-      name = "kiriki-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kiriki-15.12.3.tar.xz";
+      sha256 = "0bff99yxlaqa46d5mgv6qnscyhidbi6kg0zb10b7jl4wr60d1gkm";
+      name = "kiriki-15.12.3.tar.xz";
     };
   };
   kiten = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kiten-15.12.1.tar.xz";
-      sha256 = "0wr3zr26y07m911fy6ar4n53fp8b9jvms49i9cf7qwx4dc4a0wvr";
-      name = "kiten-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kiten-15.12.3.tar.xz";
+      sha256 = "067lcpgp3kc4rl2zz4a8rrm0pdgwsm8fwvrzay4dpghwznkmr7s5";
+      name = "kiten-15.12.3.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kjumpingcube-15.12.1.tar.xz";
-      sha256 = "1xsza01v0c6d1p6ydng1pkqq8g9397x1xbzfzq3fal8l8bf1nnl7";
-      name = "kjumpingcube-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kjumpingcube-15.12.3.tar.xz";
+      sha256 = "1b6bsp7vmnik1119yx7vgsgn55pz250mqd5fmqxi9khllz1alsh1";
+      name = "kjumpingcube-15.12.3.tar.xz";
     };
   };
   kldap = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kldap-15.12.1.tar.xz";
-      sha256 = "1dr8pavgr3hrlk0xxvfnsk9p05bzg9rgwzgqw4xci9cx22jmyaxi";
-      name = "kldap-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kldap-15.12.3.tar.xz";
+      sha256 = "18rdad71x5h4710bq9b0207rsfnlb7jqriv5zp8qmiz3zf04jwvc";
+      name = "kldap-15.12.3.tar.xz";
     };
   };
   klettres = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/klettres-15.12.1.tar.xz";
-      sha256 = "0b1sw7x3miqivryc6bq1qn5gnfm8x8ns5v8qpvq5a2j76ifwkj54";
-      name = "klettres-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/klettres-15.12.3.tar.xz";
+      sha256 = "1a89w5r1in86k101qjg40q32c5rcgp4fbcydysa40knawnryfd1c";
+      name = "klettres-15.12.3.tar.xz";
     };
   };
   klickety = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/klickety-15.12.1.tar.xz";
-      sha256 = "1cfrn7fvrrvn9s22d8ry1nck6h0hg0l8ccdy6405wjiks9wb5jra";
-      name = "klickety-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/klickety-15.12.3.tar.xz";
+      sha256 = "1sa3ilz14y1hd7m2czdqsrc5ih2a9gq8a26xh7wy1g4w32c59qp2";
+      name = "klickety-15.12.3.tar.xz";
     };
   };
   klines = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/klines-15.12.1.tar.xz";
-      sha256 = "1b0plhc79cpxag02ij5zj3ix1hg4rpsnbc272gdy6kzl2862brdd";
-      name = "klines-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/klines-15.12.3.tar.xz";
+      sha256 = "1w8vni5m1j2ac6c72z5g6jdd6qml4jqn140a6i8sb5jkr6b8ccwb";
+      name = "klines-15.12.3.tar.xz";
     };
   };
   kmag = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmag-15.12.1.tar.xz";
-      sha256 = "1j7vgzpl61b2bm4csh6y9m58451nj0d7sxvjhxbimz0vzv9hh90x";
-      name = "kmag-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmag-15.12.3.tar.xz";
+      sha256 = "0ng6rz93hxpzyk9gj91hjlpf7phpcg88wvn00d8f7ddfy0fydnaa";
+      name = "kmag-15.12.3.tar.xz";
     };
   };
   kmahjongg = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmahjongg-15.12.1.tar.xz";
-      sha256 = "1ng2495vrk7czfd1zlmij1qch6ir3vm2dfm63y8vnyf1dj39g1z3";
-      name = "kmahjongg-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmahjongg-15.12.3.tar.xz";
+      sha256 = "0d6zcyf7l98albi7ikpb16wglvbvh4c2x0y4rpzwy6pbskkmvapd";
+      name = "kmahjongg-15.12.3.tar.xz";
     };
   };
   kmailtransport = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmailtransport-15.12.1.tar.xz";
-      sha256 = "04c9pq16aaf1fmyy25jlnq2wcsninbr19j7ygaaiqm2scj2mikk3";
-      name = "kmailtransport-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmailtransport-15.12.3.tar.xz";
+      sha256 = "1p5qkk8qz6072yr6f9gzhzpk05qny8zxaiyaghc9vgh0dq2zpsyq";
+      name = "kmailtransport-15.12.3.tar.xz";
     };
   };
   kmbox = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmbox-15.12.1.tar.xz";
-      sha256 = "17ri9ay28v7f8yar8a33gx2wm99shby8bi9pj0sflxnzvawnlrwq";
-      name = "kmbox-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmbox-15.12.3.tar.xz";
+      sha256 = "0p2zbxd2my1z48i5xr2nb9fnzqjnvgpfc8m7klp2b443lgmnwg3v";
+      name = "kmbox-15.12.3.tar.xz";
     };
   };
   kmime = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmime-15.12.1.tar.xz";
-      sha256 = "0r5scbsq21zhxs6c2lj0ay6sizrkyfczzjrnyv15izxh18jm7h7d";
-      name = "kmime-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmime-15.12.3.tar.xz";
+      sha256 = "1as3pql5gxqf9m36qxl78cfzcjxwf41l57b7w9wy4p5wi1izdmba";
+      name = "kmime-15.12.3.tar.xz";
     };
   };
   kmines = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmines-15.12.1.tar.xz";
-      sha256 = "0za53gh6v74c2rwmm2f084z80w9gqrdx5g6zqdlxwiml8m9ybzq1";
-      name = "kmines-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmines-15.12.3.tar.xz";
+      sha256 = "01090mwigxx5lwrzywnq8qwxqflylrf807rfjqa0s4na9qx2v682";
+      name = "kmines-15.12.3.tar.xz";
     };
   };
   kmix = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmix-15.12.1.tar.xz";
-      sha256 = "10vbb5x9hbd124avs68x39zlp7jrqww0gp2avsgvgv8hr7caxwlv";
-      name = "kmix-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmix-15.12.3.tar.xz";
+      sha256 = "16yrfgg3cvjbypmz6p8zqsvp2qdihlq4d68w46f0m9gnm4dmywf1";
+      name = "kmix-15.12.3.tar.xz";
     };
   };
   kmousetool = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmousetool-15.12.1.tar.xz";
-      sha256 = "16lr93v2jmj0851afiz63p317fbnfdjavi2f2j49dxd51dayxydl";
-      name = "kmousetool-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmousetool-15.12.3.tar.xz";
+      sha256 = "171lcfwrkbfwhvdfi7y2xprv6fb6xn5yd6zi3ifyka1jgl0z3nr8";
+      name = "kmousetool-15.12.3.tar.xz";
     };
   };
   kmouth = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmouth-15.12.1.tar.xz";
-      sha256 = "0hfkmj3gd71fjp3fvqyv2ds42rlrgyzd1g0scrjpaql9d28g5q7f";
-      name = "kmouth-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmouth-15.12.3.tar.xz";
+      sha256 = "1fdgrpv7nqpfcrq5p2d22ysanj3fmwxy1lb2hxy75k1f051jyzvr";
+      name = "kmouth-15.12.3.tar.xz";
     };
   };
   kmplot = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kmplot-15.12.1.tar.xz";
-      sha256 = "1bniv6aahgmdh4kqkcvhi34jpd5i6g4q9s1gyjsfi4b65lhvb908";
-      name = "kmplot-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kmplot-15.12.3.tar.xz";
+      sha256 = "1wxw65chz8ibf0ad6262qpr1761kx8k7mdin5wmiczakwkkpn7r1";
+      name = "kmplot-15.12.3.tar.xz";
     };
   };
   knavalbattle = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/knavalbattle-15.12.1.tar.xz";
-      sha256 = "1ky6wx26l1dk244py2j59rh1yyyhdv00kv698i44w71g21g0zg2h";
-      name = "knavalbattle-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/knavalbattle-15.12.3.tar.xz";
+      sha256 = "1ma4dvrprlb0rdfq2iy56cvgfv6skm32yv6lk5vbqnp3mw7amyjz";
+      name = "knavalbattle-15.12.3.tar.xz";
     };
   };
   knetwalk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/knetwalk-15.12.1.tar.xz";
-      sha256 = "0zxq3rcs62q2q393b5nrf9496h0ahja7rwydgqmim0gywfnq1xk6";
-      name = "knetwalk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/knetwalk-15.12.3.tar.xz";
+      sha256 = "1iqvp9pmiav0w03p0xfri7l0dx0h97283pyz6xhfmffvi5vsr1zn";
+      name = "knetwalk-15.12.3.tar.xz";
     };
   };
   kolf = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kolf-15.12.1.tar.xz";
-      sha256 = "182196bjz721vxll4d1j6kflrpqnzrx2ws369p2wm7sy72md5d9s";
-      name = "kolf-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kolf-15.12.3.tar.xz";
+      sha256 = "0ky9bn8kgirm2shg1vc98q91ab8rx14fm2i4ammx3hjh6qp043hb";
+      name = "kolf-15.12.3.tar.xz";
     };
   };
   kollision = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kollision-15.12.1.tar.xz";
-      sha256 = "09cf6dkq499wlafdlzvgkvs4vbkz4pws1q2x1w8ayl0qg4d85a5g";
-      name = "kollision-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kollision-15.12.3.tar.xz";
+      sha256 = "0y2bmw2h2big65arfhg8vhppglvw8xf5acmgbx37mnds3pxwqaw1";
+      name = "kollision-15.12.3.tar.xz";
     };
   };
   kolourpaint = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kolourpaint-15.12.1.tar.xz";
-      sha256 = "1dnzgyd61n09ia4nvzdc94z2w82akv386kqvla85yrjyr11jcr2j";
-      name = "kolourpaint-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kolourpaint-15.12.3.tar.xz";
+      sha256 = "15ws4hyyq2shygblyp9dvq7dln61dpi3g0frxbxwkk8p3iznwsbw";
+      name = "kolourpaint-15.12.3.tar.xz";
     };
   };
   kompare = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kompare-15.12.1.tar.xz";
-      sha256 = "00mibqn1ca09z3i12ic7vkpdr48sh6ry302jmlcbbmx9pfwlnvdv";
-      name = "kompare-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kompare-15.12.3.tar.xz";
+      sha256 = "0lvrhkmdhb74akby2js1hd6avmc5a5w7h2cbb7yw658zmg2xq0lq";
+      name = "kompare-15.12.3.tar.xz";
     };
   };
   konquest = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/konquest-15.12.1.tar.xz";
-      sha256 = "1lhfv8l2yn49bdbkh41pjdjin7g1xgy6qh5hcixvh5sizhnax3yd";
-      name = "konquest-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/konquest-15.12.3.tar.xz";
+      sha256 = "1vgcqmw84ybly4hv8r33jdj0x8dpnfzdl2n7rqxvmb9ma12lc2wy";
+      name = "konquest-15.12.3.tar.xz";
     };
   };
   konsole = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/konsole-15.12.1.tar.xz";
-      sha256 = "0vpaq3081y8x0sybnnkhq6sz6gdpsl73yvzpgnbmshxr34xnn26z";
-      name = "konsole-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/konsole-15.12.3.tar.xz";
+      sha256 = "1n2zv07hj53yq7msgh2r824c6r9gbvki57njn4c7vpx5fzyiwmjk";
+      name = "konsole-15.12.3.tar.xz";
     };
   };
   kontactinterface = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kontactinterface-15.12.1.tar.xz";
-      sha256 = "1j95qcfiwbij7l2fwls4wmpsad2mzsrzg82cdfy6wddgl86v1i1n";
-      name = "kontactinterface-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kontactinterface-15.12.3.tar.xz";
+      sha256 = "0cgb79nmifajs3088pp5qvcbc970grx2irpfdy2nvh451g53jagf";
+      name = "kontactinterface-15.12.3.tar.xz";
     };
   };
   kopete = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kopete-15.12.1.tar.xz";
-      sha256 = "0cv22hx0xk2yfwbqh7dqhpdsifb63gyjng2k4zbjjgiixhyg82z8";
-      name = "kopete-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kopete-15.12.3.tar.xz";
+      sha256 = "1r8v6l83avyygpw3yjni7bx01jhsnhq41c89c9g800qzl1zy67f8";
+      name = "kopete-15.12.3.tar.xz";
     };
   };
   kpat = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kpat-15.12.1.tar.xz";
-      sha256 = "1qjrs2sblwkhb9avrjsximfshabpc0gqznhq6lwwm41i8kql261m";
-      name = "kpat-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kpat-15.12.3.tar.xz";
+      sha256 = "028vx550fkzqnk4dmkkrmicpr8k8yx9alj6da04p2y8ans70v7q4";
+      name = "kpat-15.12.3.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kpimtextedit-15.12.1.tar.xz";
-      sha256 = "1qgr5bcqmlqngi1g2ylxik80pixa5nijj2ii8qvjh7wkbd7m549y";
-      name = "kpimtextedit-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kpimtextedit-15.12.3.tar.xz";
+      sha256 = "0jyiwjwz62dk746707z9fs3q0bw6xbz6kg2h92m85060db18vkl5";
+      name = "kpimtextedit-15.12.3.tar.xz";
     };
   };
   kppp = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kppp-15.12.1.tar.xz";
-      sha256 = "0v03mp295h184dhx0kps7r1aygmbdyxr7yz2ab8m259pzb6mfv5l";
-      name = "kppp-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kppp-15.12.3.tar.xz";
+      sha256 = "17609g9npn8y3wr6zfq00raifw61qmc6qqn0j6mvn47d4942c1zp";
+      name = "kppp-15.12.3.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kqtquickcharts-15.12.1.tar.xz";
-      sha256 = "1vwx3qb8hrwn4r89a9kb8ycvgv43d94zhfi46l0a5msl94k2kigr";
-      name = "kqtquickcharts-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kqtquickcharts-15.12.3.tar.xz";
+      sha256 = "1lyx8m02xqjc8l65plwm12wdyqbspg5qr9hr1wlj6x711amjp7m4";
+      name = "kqtquickcharts-15.12.3.tar.xz";
     };
   };
   krdc = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/krdc-15.12.1.tar.xz";
-      sha256 = "1vhxl6h4xjqvckl2zxhfcb633wllj1xx5dv4lwpvpqk2zpihkrli";
-      name = "krdc-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/krdc-15.12.3.tar.xz";
+      sha256 = "0j05p5j99bbldcnzwd0dqshry7pgb5v2jp2jqg390vfmqmx438sd";
+      name = "krdc-15.12.3.tar.xz";
     };
   };
   kremotecontrol = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kremotecontrol-15.12.1.tar.xz";
-      sha256 = "0v59y8ilgyyjl327qf25d21z0gr7ii2p9wd985xj9lcdx2gax811";
-      name = "kremotecontrol-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kremotecontrol-15.12.3.tar.xz";
+      sha256 = "1yjjb6agh1i3axj82g4zsaygm2x39x1bnq90aiplxn84gh98cnfd";
+      name = "kremotecontrol-15.12.3.tar.xz";
     };
   };
   kreversi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kreversi-15.12.1.tar.xz";
-      sha256 = "1hlh2ddxg1kcg9pmd0pmw8kwnnvv7jy45sq8dhw1wnfmqxyni5m9";
-      name = "kreversi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kreversi-15.12.3.tar.xz";
+      sha256 = "09h1pi4kccy0k0m0zifdlys89j2ybsa9xwp8aqzyifbqi7s874cs";
+      name = "kreversi-15.12.3.tar.xz";
     };
   };
   krfb = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/krfb-15.12.1.tar.xz";
-      sha256 = "1dw7jwny6qqffykdkv1ic0xb4qbn5kymxv3rpy9g0gzwgyphgg3c";
-      name = "krfb-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/krfb-15.12.3.tar.xz";
+      sha256 = "1a6ddsjr26lwk7d7isna8shnzciyqghad9nhzn5jgqc56v13hg1m";
+      name = "krfb-15.12.3.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kross-interpreters-15.12.1.tar.xz";
-      sha256 = "1lwxk5p5mb4760bwi5b10yqdrbr7vw1g4xq9g8krd9k3nz5gkkqg";
-      name = "kross-interpreters-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kross-interpreters-15.12.3.tar.xz";
+      sha256 = "14g1mp0izqqllr75vlbi9yn6awn77zasb42zppqxq1rl11bwp2li";
+      name = "kross-interpreters-15.12.3.tar.xz";
     };
   };
   kruler = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kruler-15.12.1.tar.xz";
-      sha256 = "0y7cli4k0hhdrsw1c0mldlrw9nh7smsayik108na5wyd10ps2yyl";
-      name = "kruler-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kruler-15.12.3.tar.xz";
+      sha256 = "0i9f2ck55p87npk7xsqgi5zy0a9yiiv4razjdfj7fh8g78xj51yk";
+      name = "kruler-15.12.3.tar.xz";
     };
   };
   ksaneplugin = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksaneplugin-15.12.1.tar.xz";
-      sha256 = "1fs19rs6kkh2vq5kg1i2n1650349qanw03v6wziqnar4ay243grp";
-      name = "ksaneplugin-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksaneplugin-15.12.3.tar.xz";
+      sha256 = "0834p0lfbf7l8lknxr0rz1w8j688dld36nyrz6pfk00h06an59h5";
+      name = "ksaneplugin-15.12.3.tar.xz";
     };
   };
   kscd = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kscd-15.12.1.tar.xz";
-      sha256 = "16hzmxgc73p0n154clnyqz5hc3xliqcra37hrsbx2g0mkbm15p8g";
-      name = "kscd-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kscd-15.12.3.tar.xz";
+      sha256 = "0d82di7sg9mypxk7s24yldjjgwymi2yxwjhai67337wn6ivvw338";
+      name = "kscd-15.12.3.tar.xz";
     };
   };
   kshisen = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kshisen-15.12.1.tar.xz";
-      sha256 = "1kkzpf4dvlfaqs6f5rxabjn0n95nqxadfw1rp6aqxj0v2qb60pcp";
-      name = "kshisen-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kshisen-15.12.3.tar.xz";
+      sha256 = "0aqz8w1rps0g8kvccqpkpmy8g2m5k4bpydz9gdh1nhia5h9558fq";
+      name = "kshisen-15.12.3.tar.xz";
     };
   };
   ksirk = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksirk-15.12.1.tar.xz";
-      sha256 = "1hfq7c77y9wia4534j4cwai3xj4xn4nny9mxx6jwj9hfw6yh3lj6";
-      name = "ksirk-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksirk-15.12.3.tar.xz";
+      sha256 = "1z43v25gfv6gzpsm87s84v34389fjvvgq41maa1yzv0p3lj14v86";
+      name = "ksirk-15.12.3.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksnakeduel-15.12.1.tar.xz";
-      sha256 = "0mdfv4slh2nj50jc27p2hslqxzghyv0mvx270wk2b1n53zg079q9";
-      name = "ksnakeduel-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksnakeduel-15.12.3.tar.xz";
+      sha256 = "1bkbbfvbpihq19z0jvk3ix535y60b7fb943crcflbqyknpnnh038";
+      name = "ksnakeduel-15.12.3.tar.xz";
     };
   };
   kspaceduel = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kspaceduel-15.12.1.tar.xz";
-      sha256 = "0wi6zcmgihw42w4hxrcwc5bq3cksgc71m4a53hqs9j3pq1lz1ykr";
-      name = "kspaceduel-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kspaceduel-15.12.3.tar.xz";
+      sha256 = "0snjlvc56299frj89h41rs6ij85idyzcp8yv6rkc8kqjbdqm8hjj";
+      name = "kspaceduel-15.12.3.tar.xz";
     };
   };
   ksquares = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksquares-15.12.1.tar.xz";
-      sha256 = "0cmls8lpm271m55wflg1cbj88nvqzfawqn27nxfrg313j7n3a04b";
-      name = "ksquares-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksquares-15.12.3.tar.xz";
+      sha256 = "06ij62n2kbjbgijcw3ddkc3fyl27rgyrkbz3cl5f3ydfyrmsnmzv";
+      name = "ksquares-15.12.3.tar.xz";
     };
   };
   kstars = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kstars-15.12.1.tar.xz";
-      sha256 = "1jfha7s54rcs76kzw2v445k4s0qnkfdfipbylhkd0jd50a5j7wvl";
-      name = "kstars-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kstars-15.12.3.tar.xz";
+      sha256 = "1ka31vbzwdxv16p4nh40g6c6yijczv73y3js1scrc195k6byni5r";
+      name = "kstars-15.12.3.tar.xz";
     };
   };
   ksudoku = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksudoku-15.12.1.tar.xz";
-      sha256 = "0pm0a3b59wv30pkl50mcaqn37pmq4yjyviy2l62gbvb229sw9cl2";
-      name = "ksudoku-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksudoku-15.12.3.tar.xz";
+      sha256 = "1132551s0hdabm42jxnbd9q9yiwh40lgfnzm4ccznv02l1g0fp8k";
+      name = "ksudoku-15.12.3.tar.xz";
     };
   };
   ksystemlog = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ksystemlog-15.12.1.tar.xz";
-      sha256 = "0k3bwjmxs0xzxdvmq6s5sm1x84bfglf347f5bxdcfjmv95vp9bq6";
-      name = "ksystemlog-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ksystemlog-15.12.3.tar.xz";
+      sha256 = "0yiq0kajqjbb3s8ljp11kb83xha4n20v17fk8rnjn9dymvlkmw1j";
+      name = "ksystemlog-15.12.3.tar.xz";
     };
   };
   kteatime = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kteatime-15.12.1.tar.xz";
-      sha256 = "12fjqq5n6305203b05q1lkwq7a56jynlkwykjai0yfjg2phxwa1c";
-      name = "kteatime-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kteatime-15.12.3.tar.xz";
+      sha256 = "0chf0cbghmf0aj0l0zxinhfpwpr40af3b4r7axkj77lrkkyl1acq";
+      name = "kteatime-15.12.3.tar.xz";
     };
   };
   ktimer = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktimer-15.12.1.tar.xz";
-      sha256 = "0nwjyd7z6gz45291w50qa356nlbva6mc4qa53z8jl8nqn6c74iwn";
-      name = "ktimer-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktimer-15.12.3.tar.xz";
+      sha256 = "1sghh5983bzn3qlfm7fs74v6f5djmbixppfw09j8nn9rsmsah30a";
+      name = "ktimer-15.12.3.tar.xz";
     };
   };
   ktnef = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktnef-15.12.1.tar.xz";
-      sha256 = "178r4ql1jyfk40l6s3jwabqvx5i25fzq3kv83csvd7p3y2299xbh";
-      name = "ktnef-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktnef-15.12.3.tar.xz";
+      sha256 = "043im3rcw210w90spyxap3pjqfk5dmgk57p2pqkxir6mcsfz9hm8";
+      name = "ktnef-15.12.3.tar.xz";
     };
   };
   ktouch = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktouch-15.12.1.tar.xz";
-      sha256 = "1d7nkq060h5wvjxrgsqdjhmilgaaakk48a6qnx4yv5bc0gpd47rl";
-      name = "ktouch-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktouch-15.12.3.tar.xz";
+      sha256 = "1zmzm52pxi3hs7r12qsfmmqf8x7q1aapss2drlmx3r4lfi3hwzsp";
+      name = "ktouch-15.12.3.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-accounts-kcm-15.12.1.tar.xz";
-      sha256 = "1nfk33cxl278p4a3f3hiwxn25crvc0bvggfsmmkqd5m1iq1y2vid";
-      name = "ktp-accounts-kcm-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-accounts-kcm-15.12.3.tar.xz";
+      sha256 = "1zyprpzwbpvj22wsl6bc75r38bm7rshhl7llyk47rl0v02p8gd7s";
+      name = "ktp-accounts-kcm-15.12.3.tar.xz";
     };
   };
   ktp-approver = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-approver-15.12.1.tar.xz";
-      sha256 = "10h40f8hhxv5a50yby728znfsl8w3jhy4cpp3a15bl21y0javb8p";
-      name = "ktp-approver-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-approver-15.12.3.tar.xz";
+      sha256 = "01ppnmi7fah8yq4yvhsrz6kask9f1fxhzcvjmjr5igv2d9hfsppw";
+      name = "ktp-approver-15.12.3.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-auth-handler-15.12.1.tar.xz";
-      sha256 = "00r0r46vqd4y89djmkdibb566i23nkd0viz7rfp46s35mlwlfylf";
-      name = "ktp-auth-handler-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-auth-handler-15.12.3.tar.xz";
+      sha256 = "1hkc7gkh38vw7l3b8ygywifv60g1chm3xcgklj94dsm3x9j8xbwa";
+      name = "ktp-auth-handler-15.12.3.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-common-internals-15.12.1.tar.xz";
-      sha256 = "0bswmvzr78amwpcrmsvpr49854rcq6c9d1g475bgwwi9h2qjajqg";
-      name = "ktp-common-internals-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-common-internals-15.12.3.tar.xz";
+      sha256 = "13wp73k52nrqml17x9papdi9jymbymrkszag6rmmzmw5rq5kikb6";
+      name = "ktp-common-internals-15.12.3.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-contact-list-15.12.1.tar.xz";
-      sha256 = "1awidixqp12i29bm15vr1c6lf6m5mwqs9yvfczdvhxmq1vkniwxr";
-      name = "ktp-contact-list-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-contact-list-15.12.3.tar.xz";
+      sha256 = "1b9ql2435wq410gfxw5ybvlm68pilx8rp8dxbxrs1cw4wrc88mf3";
+      name = "ktp-contact-list-15.12.3.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-contact-runner-15.12.1.tar.xz";
-      sha256 = "0b7gj3vandgqyd27rc7cdr61l7f7ph0whq9pggfxcbly7xmhyhh1";
-      name = "ktp-contact-runner-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-contact-runner-15.12.3.tar.xz";
+      sha256 = "0hnkrnq2kr3jan0pmy82hndji5jvjxpr9sn90s8swwksdv8f2gc9";
+      name = "ktp-contact-runner-15.12.3.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-desktop-applets-15.12.1.tar.xz";
-      sha256 = "0h6zw79canpwlnngkn9w7qnz4jch0ksqvn2vw4vfqgy3w91dxxkj";
-      name = "ktp-desktop-applets-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-desktop-applets-15.12.3.tar.xz";
+      sha256 = "0pcync77gh55wn9701mviwmnm2ahxqs1rfzw7cxsjvgk4324arzq";
+      name = "ktp-desktop-applets-15.12.3.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-filetransfer-handler-15.12.1.tar.xz";
-      sha256 = "13mzc2brzfxfpsqya35iyf76mllp7bhs6yjfcy4rhvazdf79p3dm";
-      name = "ktp-filetransfer-handler-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-filetransfer-handler-15.12.3.tar.xz";
+      sha256 = "0ykvly1giqn5nn4vwa7xcdz0q6mrni6raay9krvajk97qcdc5af8";
+      name = "ktp-filetransfer-handler-15.12.3.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-kded-module-15.12.1.tar.xz";
-      sha256 = "1bn22k1ai2bsncim1k55nm0k0k34xkxs2cvvf4f8y4za5s0hsyix";
-      name = "ktp-kded-module-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-kded-module-15.12.3.tar.xz";
+      sha256 = "0x42cgjiwy4yawial483ilb0sxncnip40ilma0kxzli0nzlbjfq8";
+      name = "ktp-kded-module-15.12.3.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-send-file-15.12.1.tar.xz";
-      sha256 = "18l6il6b70bqs9ggjah2yrmbw229k8cjr8gf1kvkckwh1rv3z343";
-      name = "ktp-send-file-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-send-file-15.12.3.tar.xz";
+      sha256 = "0bx30sbwbxjgnylx9xzhq5vkisn34xxzqryalvg1lzhqnh338iri";
+      name = "ktp-send-file-15.12.3.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktp-text-ui-15.12.1.tar.xz";
-      sha256 = "0ydk503b8gn84jk5l1v061g9zdi79mb5xjpa7lffgqzjippsb5y1";
-      name = "ktp-text-ui-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktp-text-ui-15.12.3.tar.xz";
+      sha256 = "044pfam4i3qs43xgp2q0lsvrfjvbvbywclw4wx22m0i02580llga";
+      name = "ktp-text-ui-15.12.3.tar.xz";
     };
   };
   ktuberling = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/ktuberling-15.12.1.tar.xz";
-      sha256 = "1rxn6ih2jy36jisaxf8gxs6rnsdbgmbhv0xmczn74vlzfi35izja";
-      name = "ktuberling-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/ktuberling-15.12.3.tar.xz";
+      sha256 = "0x73hppzchi5k4y9xd520qllkhn5mhrrmaapnacybb2pbpv58d17";
+      name = "ktuberling-15.12.3.tar.xz";
     };
   };
   kturtle = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kturtle-15.12.1.tar.xz";
-      sha256 = "1d3vmkjww7zc0blc0i62jbay3mqgcccnkr6wxfabmcsz8cp062f4";
-      name = "kturtle-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kturtle-15.12.3.tar.xz";
+      sha256 = "12x86v658d7by5x1axwchn53fd23yrfavfxn5yy700vbqa6jd8qn";
+      name = "kturtle-15.12.3.tar.xz";
     };
   };
   kubrick = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kubrick-15.12.1.tar.xz";
-      sha256 = "1r2pwrj8hd5vb18m3ad72cfka6kjz9rab0nsk33sp2yg23zwrg2y";
-      name = "kubrick-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kubrick-15.12.3.tar.xz";
+      sha256 = "0az5vcg5a565cmzmavzww5sl7wiz6gi2p0h61xl3di1pc8gk8wkp";
+      name = "kubrick-15.12.3.tar.xz";
     };
   };
   kuser = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kuser-15.12.1.tar.xz";
-      sha256 = "1qg67d6r2ng217r5f36qgqyyvy16bv1pv0xy3i35d1qpq6y7indy";
-      name = "kuser-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kuser-15.12.3.tar.xz";
+      sha256 = "0aggk24z6fmsqimj7c3zi0vaq508m3g1956v0kfxd2k5wipb9cfz";
+      name = "kuser-15.12.3.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kwalletmanager-15.12.1.tar.xz";
-      sha256 = "09801vnq6c2cq10ywg68fddwbmvly6lyaybdffw27h8cl4qkxy9f";
-      name = "kwalletmanager-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kwalletmanager-15.12.3.tar.xz";
+      sha256 = "1qyms04w0xmhxxd4kb9zsdkr50gxbjhs3hjq5vhvbagb05ya8g4m";
+      name = "kwalletmanager-15.12.3.tar.xz";
     };
   };
   kwordquiz = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/kwordquiz-15.12.1.tar.xz";
-      sha256 = "1brihl4a488nmi5s1yk4jy8bb1a5l5576j9vldh2ad9y5mqdq68d";
-      name = "kwordquiz-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/kwordquiz-15.12.3.tar.xz";
+      sha256 = "1vhxdng5i9hzx57mj9jfsdc63wbk9xyjhr6f1hq035z0cz4j59r6";
+      name = "kwordquiz-15.12.3.tar.xz";
     };
   };
   libkcddb = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkcddb-15.12.1.tar.xz";
-      sha256 = "0y5jsimz71a8dilb3gwa8xa2r6bgfh3giwqbg0vl5xsnmq5q282k";
-      name = "libkcddb-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkcddb-15.12.3.tar.xz";
+      sha256 = "1m3r5d4jy4n8l29ncm3wnmmnfilr64qn987brm4y16bcbxidigcz";
+      name = "libkcddb-15.12.3.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkcompactdisc-15.12.1.tar.xz";
-      sha256 = "1cmabgzv1lliqlc0yc3y365g5rdvqpjfs8am4179h2mr1vibvx6b";
-      name = "libkcompactdisc-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkcompactdisc-15.12.3.tar.xz";
+      sha256 = "0cb50346c4jv35125kaz65m8n1bw0rn8wynig6iygp8b2xam9303";
+      name = "libkcompactdisc-15.12.3.tar.xz";
     };
   };
   libkdcraw = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkdcraw-15.12.1.tar.xz";
-      sha256 = "0gl1a5dk63jmdh7ip8b1z8179daz1hx0w0p2pqgyklaxg883r88v";
-      name = "libkdcraw-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkdcraw-15.12.3.tar.xz";
+      sha256 = "1d2l6nk25vj0h0a7slnz6dnlpfr4wyc6rh188vsdm24nz8q89hqf";
+      name = "libkdcraw-15.12.3.tar.xz";
     };
   };
   libkdeedu = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkdeedu-15.12.1.tar.xz";
-      sha256 = "1fp41cx2gsdax8iqx2kw790i8j718q46ss4c5zhxagshnkd3czmz";
-      name = "libkdeedu-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkdeedu-15.12.3.tar.xz";
+      sha256 = "1imk40ygm9jndj95hkz1grjrsh9r0adjz41sarkjyfglxw3xwm0c";
+      name = "libkdeedu-15.12.3.tar.xz";
     };
   };
   libkdegames = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkdegames-15.12.1.tar.xz";
-      sha256 = "003ypjiqi3mk00a6iv9d8nf6d4kq7l6nflgwf0d3sq0y4cbkix0m";
-      name = "libkdegames-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkdegames-15.12.3.tar.xz";
+      sha256 = "1v3zmg8zb9cnfw3inba68c4v6iv1mqinskvsa61rkzzdhjf1cjj4";
+      name = "libkdegames-15.12.3.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkeduvocdocument-15.12.1.tar.xz";
-      sha256 = "0v1ssh4m59kb7b82r06fwgb0cmj9xm5yy9vcrmhs1167l1s8vr6w";
-      name = "libkeduvocdocument-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkeduvocdocument-15.12.3.tar.xz";
+      sha256 = "1i4s3v9pdn0jrgbdidq1rg9zka9m06h1c1yxrs0j0zscwmnalzlc";
+      name = "libkeduvocdocument-15.12.3.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkexiv2-15.12.1.tar.xz";
-      sha256 = "1z4z77psaiqwh62spsvqpkd21agsfjjrpaiiqdaxinsimw5pagb0";
-      name = "libkexiv2-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkexiv2-15.12.3.tar.xz";
+      sha256 = "196sxzhirc1l33jj1zjl6h57w9fyqa0kik0mmwj9w3jbjbsdmazv";
+      name = "libkexiv2-15.12.3.tar.xz";
     };
   };
   libkface = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkface-15.12.1.tar.xz";
-      sha256 = "0x6pz72vxmrsncc0kkwdaci9i9nxkdqkdklwlg7q4wbn8kxxa8n6";
-      name = "libkface-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkface-15.12.3.tar.xz";
+      sha256 = "0rsy3xqfj7mbnhwb8gknv0cz20m2nv1zzs9jl39dna381gjh7sw0";
+      name = "libkface-15.12.3.tar.xz";
     };
   };
   libkgeomap = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkgeomap-15.12.1.tar.xz";
-      sha256 = "127flkwgkmcdkd40ccrvxmyq2nzb1jshpj79pjyhwirh9iqbw773";
-      name = "libkgeomap-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkgeomap-15.12.3.tar.xz";
+      sha256 = "0mm46if7jrf31s9sxn2vpaq6bk4bansbkgjb166anbfb6ywfs30d";
+      name = "libkgeomap-15.12.3.tar.xz";
     };
   };
   libkipi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkipi-15.12.1.tar.xz";
-      sha256 = "0x14adzkla7cpiwbs75n87x5gb8ifcby1zkw2f2i69g6w9x8nnps";
-      name = "libkipi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkipi-15.12.3.tar.xz";
+      sha256 = "0lz8b792gpdgy6nlw50n62jn7fj2bj8znqsln2s2vmibgjscvl55";
+      name = "libkipi-15.12.3.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkmahjongg-15.12.1.tar.xz";
-      sha256 = "1q04c91j78hzk5x7iiwxkn2is3c5cy7wca1wmxlbqbw3q3zc5jlh";
-      name = "libkmahjongg-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkmahjongg-15.12.3.tar.xz";
+      sha256 = "0vjzdicqwgz49vykb698b2vgj1vmsxhn2ad8fjw863dqds9979v7";
+      name = "libkmahjongg-15.12.3.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libkomparediff2-15.12.1.tar.xz";
-      sha256 = "0vkndb5l5lv50id8fik6zbg0ph5mv0kmcxz6ywh2i6mh3nf5h0m2";
-      name = "libkomparediff2-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libkomparediff2-15.12.3.tar.xz";
+      sha256 = "1iw60r4rnijsh22mslrcsgrhqndqndvqsin20g0gx8zl6qs680kn";
+      name = "libkomparediff2-15.12.3.tar.xz";
     };
   };
   libksane = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/libksane-15.12.1.tar.xz";
-      sha256 = "112w0hpnq4rzp40rq68wjdkx0w2p06z1chxribgh032wh09j21by";
-      name = "libksane-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/libksane-15.12.3.tar.xz";
+      sha256 = "0r4v20l6bpv5j0gk0vcm90ag4cd410mllfw03f4v683wsda1phcj";
+      name = "libksane-15.12.3.tar.xz";
     };
   };
   lokalize = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/lokalize-15.12.1.tar.xz";
-      sha256 = "0ldmw4rgli64dq4xllxbrgvc8wz52a5xhmbcb7m31yr7vpsav533";
-      name = "lokalize-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/lokalize-15.12.3.tar.xz";
+      sha256 = "1qnhhvgpigss0ngca7yqwqlwixm2221cynp94nw0csfx72mkbpyl";
+      name = "lokalize-15.12.3.tar.xz";
     };
   };
   lskat = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/lskat-15.12.1.tar.xz";
-      sha256 = "116vfahyh65bhfp8z5ay2xj8gb7s935d3cbd4f9ppidva493lpvp";
-      name = "lskat-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/lskat-15.12.3.tar.xz";
+      sha256 = "05d40mc8bs4f45jy1sh64chp0ffb0631660wwd4p60d7x0j5as98";
+      name = "lskat-15.12.3.tar.xz";
     };
   };
   marble = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/marble-15.12.1.tar.xz";
-      sha256 = "15zybdm28a0q3nanv43y5g3xbl2gpi19fdx1smslypkz33srfwlm";
-      name = "marble-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/marble-15.12.3.tar.xz";
+      sha256 = "1gz7nj0jaqg7pbird2rv3cngfifpm9g1dnmx9rykdripv9m4g9am";
+      name = "marble-15.12.3.tar.xz";
     };
   };
   mplayerthumbs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/mplayerthumbs-15.12.1.tar.xz";
-      sha256 = "16wgsg3s0a0mcn1p3ixy8xw8qci082qq415hcy4vr1ycbxzypcd0";
-      name = "mplayerthumbs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/mplayerthumbs-15.12.3.tar.xz";
+      sha256 = "0r2v4b1kxrc1rpk771xry1swirf66z9lbrg7qs0an5vgp9wmghzw";
+      name = "mplayerthumbs-15.12.3.tar.xz";
     };
   };
   okteta = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/okteta-15.12.1.tar.xz";
-      sha256 = "1fzk1qlsxw5mkvk5sbzaxs902waagf9i8rggis00c6cpgd2il75q";
-      name = "okteta-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/okteta-15.12.3.tar.xz";
+      sha256 = "1qhrddir85z5c91xrqzndnd3n30vsfw6rafsk55zxwyhkws2jks0";
+      name = "okteta-15.12.3.tar.xz";
     };
   };
   okular = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/okular-15.12.1.tar.xz";
-      sha256 = "17d2xhwdlqf2jcx34hh0l7gj3n3lpidv9wha8xp2vww8hibmdmn3";
-      name = "okular-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/okular-15.12.3.tar.xz";
+      sha256 = "1xrw0rvzw2i7289fv2maff3zb7f3vqv50fb88dbx67n9mzib794v";
+      name = "okular-15.12.3.tar.xz";
     };
   };
   palapeli = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/palapeli-15.12.1.tar.xz";
-      sha256 = "1kq06xi6d6f47chzzcknr1v1jd3pajzg7s45zc78sfwvq1lkcwpj";
-      name = "palapeli-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/palapeli-15.12.3.tar.xz";
+      sha256 = "08sj1zjd3smfcdgnmj57q9yz3bsd7k654zyh3sqar29yd4ja1b8l";
+      name = "palapeli-15.12.3.tar.xz";
     };
   };
   parley = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/parley-15.12.1.tar.xz";
-      sha256 = "1imkxanm5nzjkvgyskj3bcnn7rz7hwggspg3iyq75vmrqvmnd17y";
-      name = "parley-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/parley-15.12.3.tar.xz";
+      sha256 = "00h83mpkz52ybav8d3c3gv6y53xcz3d5abq11daa6hc171bm35qy";
+      name = "parley-15.12.3.tar.xz";
     };
   };
   picmi = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/picmi-15.12.1.tar.xz";
-      sha256 = "0ka8ksq2v7j313i0iki07d2rn6d0ga7qi5zmwvz0c7c0yk1ndpd0";
-      name = "picmi-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/picmi-15.12.3.tar.xz";
+      sha256 = "0x952gpdz415pr691bv8x98pnvs1xajgsgk6rm6kx9crm1qm0qfa";
+      name = "picmi-15.12.3.tar.xz";
     };
   };
   poxml = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/poxml-15.12.1.tar.xz";
-      sha256 = "08qyhw1x4lf5lgbi55cdvvlizbfjjrg2xncgnnvcc2xvs0vbsdrx";
-      name = "poxml-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/poxml-15.12.3.tar.xz";
+      sha256 = "1w3mgz5ayryra844pn5jrhnxnhbz8d8kjg74a9xnw98j81qqjz1y";
+      name = "poxml-15.12.3.tar.xz";
     };
   };
   print-manager = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/print-manager-15.12.1.tar.xz";
-      sha256 = "0n11ras6zk68zb901jwg5dkay04cl4qwplh57yvcvkaqzp7dx29h";
-      name = "print-manager-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/print-manager-15.12.3.tar.xz";
+      sha256 = "1xranm7l9bgg9dnpj91d9nmzmbgj52zgzsvvsnp9ygxgcs5bzlhc";
+      name = "print-manager-15.12.3.tar.xz";
     };
   };
   rocs = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/rocs-15.12.1.tar.xz";
-      sha256 = "1car9wdw3jrnczcws8hp15nky6fm04asqh6z64v1x46xpgqq15s8";
-      name = "rocs-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/rocs-15.12.3.tar.xz";
+      sha256 = "0pl3ildg2rgnq7ax28ba5ninv8lw7mm5c4zwj63fwz3ds1d4rysq";
+      name = "rocs-15.12.3.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/signon-kwallet-extension-15.12.1.tar.xz";
-      sha256 = "1s96924sahamdiw6gs42c7f6fmxacccy0x7a7vcm25jrdw2y8rny";
-      name = "signon-kwallet-extension-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/signon-kwallet-extension-15.12.3.tar.xz";
+      sha256 = "05y6c4pd833zwxx6fndidxr39w3qxga6nkcjds8ywxrr0968mfi7";
+      name = "signon-kwallet-extension-15.12.3.tar.xz";
     };
   };
   spectacle = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/spectacle-15.12.1.tar.xz";
-      sha256 = "0ikv29g85fzk4k84a3p56krsabg92na1kc3r1dvg6vmhprr5ar0y";
-      name = "spectacle-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/spectacle-15.12.3.tar.xz";
+      sha256 = "0qyyc30pgybx205a45vj0yqv03csi0dihx012iz3hlnhgr2g586n";
+      name = "spectacle-15.12.3.tar.xz";
     };
   };
   step = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/step-15.12.1.tar.xz";
-      sha256 = "0g85cwr4ixh254i75af0pvqs6rp9zmzifnn8757dmqb0z0l31l9r";
-      name = "step-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/step-15.12.3.tar.xz";
+      sha256 = "0473n43wqiwsrajy06mr024qnfr2nhhjxwsv1arg2gv7xvzhbgq1";
+      name = "step-15.12.3.tar.xz";
     };
   };
   svgpart = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/svgpart-15.12.1.tar.xz";
-      sha256 = "1l86kvgrjbhyqaldw3cdm483lc1j9lrf8rif059qnq20r35llfp0";
-      name = "svgpart-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/svgpart-15.12.3.tar.xz";
+      sha256 = "1lhhjmf2ay9v6p64693kf5rk3jywyyyd18xq9lgqlng0b27acsac";
+      name = "svgpart-15.12.3.tar.xz";
     };
   };
   sweeper = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/sweeper-15.12.1.tar.xz";
-      sha256 = "1ykk3msicf71p3p9y6135hdrv3szjfv9khb0bl2nzqg2i28psdad";
-      name = "sweeper-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/sweeper-15.12.3.tar.xz";
+      sha256 = "0wnk6zmf24mpnacsp6wi8c617jl4znk1pbm9jl38ckmg5z56ghz0";
+      name = "sweeper-15.12.3.tar.xz";
     };
   };
   syndication = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/syndication-15.12.1.tar.xz";
-      sha256 = "1kq97rid82dv70ii4imh6aq1bwc2i0x7yzw95g855khxbd485a1m";
-      name = "syndication-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/syndication-15.12.3.tar.xz";
+      sha256 = "07xnjxjdf11k0fkpf9xdfvfh176pimx3v4h5y6f7bswsgnld7h38";
+      name = "syndication-15.12.3.tar.xz";
     };
   };
   umbrello = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/umbrello-15.12.1.tar.xz";
-      sha256 = "1qxqkqvkp19vj8zkl39cwn077sncl3wqkgv0a1a16cdxhhvfbf23";
-      name = "umbrello-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/umbrello-15.12.3.tar.xz";
+      sha256 = "072nqqjq2cfxwi098kh7m24cvs6f6nss62wxdskvzdkbcd7gfh26";
+      name = "umbrello-15.12.3.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "15.12.1";
+    version = "15.12.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/15.12.1/src/zeroconf-ioslave-15.12.1.tar.xz";
-      sha256 = "0q9q1vj62h3lw0451csg4sa2cgm9h5r9jxbgn8yg4xa31vx1cw03";
-      name = "zeroconf-ioslave-15.12.1.tar.xz";
+      url = "${mirror}/stable/applications/15.12.3/src/zeroconf-ioslave-15.12.3.tar.xz";
+      sha256 = "1iv4l58v7wg4kjmp7723za84rpns4dm6av6b6cybmj8dzw3jixxf";
+      name = "zeroconf-ioslave-15.12.3.tar.xz";
     };
   };
 }
