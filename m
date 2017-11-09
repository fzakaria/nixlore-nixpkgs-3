From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-applications: 17.08.2 -> 17.08.3
Date: Thu, 09 Nov 2017 18:38:58 +0000
Message-ID: <31448.patch.f052c4b36fc3@nixpkgs.nixlore.dev>
In-Reply-To: <31448@nixpkgs.nixlore.dev>
References: <31448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31448/commits/f052c4b36fc3dac02dd284001890d3568cb07178
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 2232 ++++++++++++++++----------------
 2 files changed, 1117 insertions(+), 1117 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index b4f190de136c..1542b9c25190 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/applications/17.08.2/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/applications/17.08.3/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 5e3c5b18b77d..2edfb0d79bb3 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,2235 +3,2235 @@
 
 {
   akonadi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-17.08.2.tar.xz";
-      sha256 = "1cd9ca3vifg6xsqsm8s9mzdkiavx7divwwjxk2vhb7pj8zxrnl45";
-      name = "akonadi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-17.08.3.tar.xz";
+      sha256 = "01sn0c5b679v76djpd7rx3cgzn3idpsjc3m3wgrvjzfyqs18f2al";
+      name = "akonadi-17.08.3.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-calendar-17.08.2.tar.xz";
-      sha256 = "0a26li0m4swvr74vw10vwqg6m33wb74zsrjxym5g8j16y87sw660";
-      name = "akonadi-calendar-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-calendar-17.08.3.tar.xz";
+      sha256 = "1w14a27k0hw4i9vnv2bkh12jpvb6jh31i6jd4hxaxvvmmjwl68b6";
+      name = "akonadi-calendar-17.08.3.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-calendar-tools-17.08.2.tar.xz";
-      sha256 = "1y9iidqh1ssxp6mjzd4zjzsma3rvm2z1hfqjbs6sm2r1r3x3560q";
-      name = "akonadi-calendar-tools-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-calendar-tools-17.08.3.tar.xz";
+      sha256 = "19b5my6svq32nwagkq5p0al7mzf844d4pp0764irgdcfk6ciakkw";
+      name = "akonadi-calendar-tools-17.08.3.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadiconsole-17.08.2.tar.xz";
-      sha256 = "19bxs8ds9klyqv7xhvnh3wy5ndll6qlhfvnw5cv10yf03ahf1lhb";
-      name = "akonadiconsole-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadiconsole-17.08.3.tar.xz";
+      sha256 = "1ccmdarzb60f22ypnfmr1gzrc7byw08c2h3zhni9g1jab327i2vk";
+      name = "akonadiconsole-17.08.3.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-contacts-17.08.2.tar.xz";
-      sha256 = "0b2zm7a1zbsxgb23cz78alhs2x364jaz8qcq8nl49qp7ydp44wn1";
-      name = "akonadi-contacts-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-contacts-17.08.3.tar.xz";
+      sha256 = "0fh9rja4dlvambx6ig4gszgr26rrxfhmgdn0541fsg5hpkpifsx9";
+      name = "akonadi-contacts-17.08.3.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-import-wizard-17.08.2.tar.xz";
-      sha256 = "1ynyjmzw8zg72hkxls0rw3p7hsvgm7y41mii28fc18qdx8qcj8vw";
-      name = "akonadi-import-wizard-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-import-wizard-17.08.3.tar.xz";
+      sha256 = "1hza7bl6anzxp32dpw79v73lgqssmdw32qhkinnacws7x9kcvpag";
+      name = "akonadi-import-wizard-17.08.3.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-mime-17.08.2.tar.xz";
-      sha256 = "1pnxmljgsmdkv2rhg7ml6qy1q2j2gx4cswkakbga8fr2cds5fmjc";
-      name = "akonadi-mime-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-mime-17.08.3.tar.xz";
+      sha256 = "1374wvyh29ba5s60m8przch5rmxvxzc2kjfw1gxhkrl7k8hfi4k8";
+      name = "akonadi-mime-17.08.3.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-notes-17.08.2.tar.xz";
-      sha256 = "1n9rrlczsgax0hddsqx4x8h9w49ki56lpa72y2fi2hd0hqv7bdf1";
-      name = "akonadi-notes-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-notes-17.08.3.tar.xz";
+      sha256 = "0bnr6j8pqqx6hg8hq51yzaky5hyym5lxyj9rwcsmm75x2c29wxb7";
+      name = "akonadi-notes-17.08.3.tar.xz";
     };
   };
   akonadi-search = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akonadi-search-17.08.2.tar.xz";
-      sha256 = "0h8pcwv4svywf8sh698g6f3x15prcmz4nyxr92ab3x14k5na26v2";
-      name = "akonadi-search-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akonadi-search-17.08.3.tar.xz";
+      sha256 = "16d6v2d1irh02kd4dcvjhv17sqkps4xq4dpa4x1wb3q5qzxhmqcr";
+      name = "akonadi-search-17.08.3.tar.xz";
     };
   };
   akregator = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/akregator-17.08.2.tar.xz";
-      sha256 = "0ij4zxkwiai01cyzdai68c56j86r7b6nkijhmzhgvhv2mj9gi5bg";
-      name = "akregator-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/akregator-17.08.3.tar.xz";
+      sha256 = "1jd48yj9sl4z46qfk3qkm98q33f1qblsyjdr7ff8znxkg2pw5xg6";
+      name = "akregator-17.08.3.tar.xz";
     };
   };
   analitza = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/analitza-17.08.2.tar.xz";
-      sha256 = "02rmgyl9sh4d3kf4412p1zgcmcmcb66drqf73fxf6cdb5addbzk3";
-      name = "analitza-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/analitza-17.08.3.tar.xz";
+      sha256 = "1j0z63sfah2ypjb3szcr7dqndw18lcy8l9440q8kzq0gyl83cn3v";
+      name = "analitza-17.08.3.tar.xz";
     };
   };
   ark = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ark-17.08.2.tar.xz";
-      sha256 = "1my3y6zsfw54c4kcbsl93ixig9b07cprgq47712v47niyqnihk92";
-      name = "ark-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ark-17.08.3.tar.xz";
+      sha256 = "1qz333nd23x4ldx675cxs7ka2vz45xmkfsakdg8m3x26i7jnl86x";
+      name = "ark-17.08.3.tar.xz";
     };
   };
   artikulate = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/artikulate-17.08.2.tar.xz";
-      sha256 = "0hw10djgnx8wsrs307j9hsh9famaaljdpr20dmf2ng3594hppxw1";
-      name = "artikulate-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/artikulate-17.08.3.tar.xz";
+      sha256 = "13hg9cjdwhfya57xan96ma55msani0lx7v55zh0hv0jab9fxgv1n";
+      name = "artikulate-17.08.3.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/audiocd-kio-17.08.2.tar.xz";
-      sha256 = "0ivnl5aq553whgwnw6282vvj065hms34v1q1hl8l12k08rb8l2jl";
-      name = "audiocd-kio-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/audiocd-kio-17.08.3.tar.xz";
+      sha256 = "0n1xfypn2m56iw65p52yfbbqn17c6kc1x8syh35ifg9c1147y8ar";
+      name = "audiocd-kio-17.08.3.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/baloo-widgets-17.08.2.tar.xz";
-      sha256 = "1qw0clwkcki6hg1hxxzb6h4nh6db7zw3ncl4hyf5550q973i2gl1";
-      name = "baloo-widgets-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/baloo-widgets-17.08.3.tar.xz";
+      sha256 = "031yhv8ivqzr63maylsin60hfv45awry6xigfy0kfqj06q63944g";
+      name = "baloo-widgets-17.08.3.tar.xz";
     };
   };
   blinken = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/blinken-17.08.2.tar.xz";
-      sha256 = "1qs6nbxqrp0lmwf0z30i0r8h32r1a6a18k6sk78ja52vqkr7872h";
-      name = "blinken-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/blinken-17.08.3.tar.xz";
+      sha256 = "15nnsyqy73inqqys1r8khh1vvl24ljmgjpxlqg8vlfb6d8dsc8yx";
+      name = "blinken-17.08.3.tar.xz";
     };
   };
   blogilo = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/blogilo-17.08.2.tar.xz";
-      sha256 = "0ai91d5ydmw3yfv997hlrvky88v4aqcg7hacd3mizl23clqij4c9";
-      name = "blogilo-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/blogilo-17.08.3.tar.xz";
+      sha256 = "18vbvs5cih9vcxfqsia35q8bzc4ldzaajvnv9iqmisg060fxfwi9";
+      name = "blogilo-17.08.3.tar.xz";
     };
   };
   bomber = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/bomber-17.08.2.tar.xz";
-      sha256 = "1z6w6hh2f1k8skx87j11i6p34lcnh2c99gv2lvpd37z9gxbf0sjw";
-      name = "bomber-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/bomber-17.08.3.tar.xz";
+      sha256 = "1rmjlhyc46jxjsc303zl56c3k15q1qvp4yfl78v5l2pwmk8vdxzn";
+      name = "bomber-17.08.3.tar.xz";
     };
   };
   bovo = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/bovo-17.08.2.tar.xz";
-      sha256 = "0vz9pfslj9f2g51yvdw8hasn92n0rn0gy4rd2f0xcfk2ifq2bwd1";
-      name = "bovo-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/bovo-17.08.3.tar.xz";
+      sha256 = "1npzzjgzhgbv7pnz3j9if2c5qa5b9ghzj7llp8yndf6dz31qibps";
+      name = "bovo-17.08.3.tar.xz";
     };
   };
   calendarsupport = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/calendarsupport-17.08.2.tar.xz";
-      sha256 = "0zrazkcdm2m9rxdbgwcmidlxwnj1v4lnchf0d21i267dnck87m8x";
-      name = "calendarsupport-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/calendarsupport-17.08.3.tar.xz";
+      sha256 = "1ii3h42jkskrizg29ii17jkdxgsqs3lwzsd7ypgw1k8gk9fyyqxh";
+      name = "calendarsupport-17.08.3.tar.xz";
     };
   };
   cantor = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/cantor-17.08.2.tar.xz";
-      sha256 = "14hn1980z8wsr446r94scd3wdy83myy4wklxl24bynxpwiwxzv99";
-      name = "cantor-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/cantor-17.08.3.tar.xz";
+      sha256 = "0yz71lxwzl5r9k2fzs4iyhyx811rc77m6n1lqagd2c29hnnchn9w";
+      name = "cantor-17.08.3.tar.xz";
     };
   };
   cervisia = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/cervisia-17.08.2.tar.xz";
-      sha256 = "0h56dfy27nf14dqz20f7chjzyhsdricxdrxxkw839r593k25fipd";
-      name = "cervisia-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/cervisia-17.08.3.tar.xz";
+      sha256 = "0272zf51rn1a9k796fspp456zq6j21bddfn7r350pd6ra19ay7j8";
+      name = "cervisia-17.08.3.tar.xz";
     };
   };
   dolphin = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/dolphin-17.08.2.tar.xz";
-      sha256 = "1m3v7z0k47r3fzl4w4nsldslw0z6sy1zn3mn3ssc03jhgqnj3grs";
-      name = "dolphin-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/dolphin-17.08.3.tar.xz";
+      sha256 = "02bb66411jy03s4wicalnsl6sxmslhdb3wxsqh7sdyh63llna5b5";
+      name = "dolphin-17.08.3.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/dolphin-plugins-17.08.2.tar.xz";
-      sha256 = "12mp7qf8aharyk8hqr8igwqnxraxy3nmad99mxkyny6wlkha459l";
-      name = "dolphin-plugins-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/dolphin-plugins-17.08.3.tar.xz";
+      sha256 = "1s2rjrvfs5i87gx3fsz0mqdr7106ds5747wq6n2sfzjkvippygay";
+      name = "dolphin-plugins-17.08.3.tar.xz";
     };
   };
   dragon = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/dragon-17.08.2.tar.xz";
-      sha256 = "0h9h2axwjqqvqla6mfml3bvk7gp36kij7swl96gsn7sy4ch0ydbz";
-      name = "dragon-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/dragon-17.08.3.tar.xz";
+      sha256 = "0fxzwfg0l7lnsswb51h8gmh4wngmng9sgm5nhn6wmwhfbhbzgagq";
+      name = "dragon-17.08.3.tar.xz";
     };
   };
   eventviews = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/eventviews-17.08.2.tar.xz";
-      sha256 = "0gd7jmwidh9fngjbn8m6jhymzxv8qdxv3ksnawcamjxxd2k951c1";
-      name = "eventviews-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/eventviews-17.08.3.tar.xz";
+      sha256 = "0j1r833kzf9sparvqnfn8r7klf4j0z8jwrgclf87rggmx0dn2v4y";
+      name = "eventviews-17.08.3.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ffmpegthumbs-17.08.2.tar.xz";
-      sha256 = "0bycdr60jnr0a121fr9alvma5zbkqm6wj45h81jvggdvmnrg7inh";
-      name = "ffmpegthumbs-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ffmpegthumbs-17.08.3.tar.xz";
+      sha256 = "19bkpc316wlhswgrbszpj65lrzsdp443c1174hqknm0srvp6fbvv";
+      name = "ffmpegthumbs-17.08.3.tar.xz";
     };
   };
   filelight = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/filelight-17.08.2.tar.xz";
-      sha256 = "0q7cn7hbmwg6km96yc3m1yd64nsnav8q9yjiri2k3p6v6if1042h";
-      name = "filelight-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/filelight-17.08.3.tar.xz";
+      sha256 = "06j6api909shraflfpn0cyvxaa57s2dq178kshkfv5yppxjpfpja";
+      name = "filelight-17.08.3.tar.xz";
     };
   };
   granatier = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/granatier-17.08.2.tar.xz";
-      sha256 = "17ymbyzkgkwcinf65hzy3ny1zzg6p88bcg6kix1pbdmhmw4nhhj0";
-      name = "granatier-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/granatier-17.08.3.tar.xz";
+      sha256 = "1z2gs73k8ymz09x72hvyylwqs6pxbnivz86hbb9pb1mlb7x5fgvs";
+      name = "granatier-17.08.3.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/grantlee-editor-17.08.2.tar.xz";
-      sha256 = "1385wcf2y3jjj9csp6p7iqyrlv0wxq32dkhdf33y80j29xnrckzp";
-      name = "grantlee-editor-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/grantlee-editor-17.08.3.tar.xz";
+      sha256 = "1cb77qmzzk64mkbzvywksvpfqw88mwmg7sqrni4apsasvg9mvygx";
+      name = "grantlee-editor-17.08.3.tar.xz";
     };
   };
   grantleetheme = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/grantleetheme-17.08.2.tar.xz";
-      sha256 = "1i1x8d7hkhzqbn4c1q0snni8x2dw1hlxkc0zw8hfyfppc9a1x5ha";
-      name = "grantleetheme-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/grantleetheme-17.08.3.tar.xz";
+      sha256 = "0zag5gmaqi068hw8s71ascj7s8clg1sickrfpzjf3nhcf6y669rp";
+      name = "grantleetheme-17.08.3.tar.xz";
     };
   };
   gwenview = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/gwenview-17.08.2.tar.xz";
-      sha256 = "0kw48xwinvyix23m1h4ark91w6nygr0a9kisdj3ighw29dqbqryx";
-      name = "gwenview-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/gwenview-17.08.3.tar.xz";
+      sha256 = "05c96y5yrdgh7228bw3agn344g02hylnb2fw8crjcdapsiya4v1w";
+      name = "gwenview-17.08.3.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/incidenceeditor-17.08.2.tar.xz";
-      sha256 = "1jdwk67pxk9dwraq187wg58y0sgxwr5d18506fykrs7gv68p8dsl";
-      name = "incidenceeditor-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/incidenceeditor-17.08.3.tar.xz";
+      sha256 = "0qfcycivlgzjx8j4b2bd4qjp3x8wbiax477bmz56sfv7q0vp1dgm";
+      name = "incidenceeditor-17.08.3.tar.xz";
     };
   };
   jovie = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/jovie-17.08.2.tar.xz";
-      sha256 = "0wh0wk653fzlaxkxjbsm305wqmvdy88vw7qr81mh9ziyfj4qpm7p";
-      name = "jovie-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/jovie-17.08.3.tar.xz";
+      sha256 = "1a4v97p3yfwr5zn5qkfkw1ln7liz47f3bnhdb6yzzi03s5xfrk1z";
+      name = "jovie-17.08.3.tar.xz";
     };
   };
   juk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/juk-17.08.2.tar.xz";
-      sha256 = "0i1zh8asbzjg7s6qq26fwc1g5g9ivnppba0xnhz5c3y0nmz0g3i1";
-      name = "juk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/juk-17.08.3.tar.xz";
+      sha256 = "0735rdrn80akfb8viq8y77kxa28y1rg5infp26q7cy5cd4r6fvsi";
+      name = "juk-17.08.3.tar.xz";
     };
   };
   k3b = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/k3b-17.08.2.tar.xz";
-      sha256 = "1n7fw4zhsjc5bxxva420m8k0lmbx4whq8ay1ckianarjc8jm5dwx";
-      name = "k3b-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/k3b-17.08.3.tar.xz";
+      sha256 = "0kshb3j4djb9npkia0m0ffyrwja3drsyxw7hpgyxxswik6kwbvgk";
+      name = "k3b-17.08.3.tar.xz";
     };
   };
   kaccessible = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kaccessible-17.08.2.tar.xz";
-      sha256 = "1phfz8n6gs9g216qhwmjhcrr0qpfk2q7bxxx68f86zzfv6b4fhjd";
-      name = "kaccessible-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kaccessible-17.08.3.tar.xz";
+      sha256 = "0sfrs57npp4y1yyw16chgrvyp6bnf4jymffblj5h7pb4bv0xlsmk";
+      name = "kaccessible-17.08.3.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kaccounts-integration-17.08.2.tar.xz";
-      sha256 = "0v4ikcapq0vdfhj0v5c202yfbg1b82jbl74rpcw7lap7xjdxshgi";
-      name = "kaccounts-integration-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kaccounts-integration-17.08.3.tar.xz";
+      sha256 = "0cir87m7f8sf70vvr8sxfhklgxigvv6npijphbbim7fnzc4z37m0";
+      name = "kaccounts-integration-17.08.3.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kaccounts-providers-17.08.2.tar.xz";
-      sha256 = "1ir4s03ccf8mw56z2f293q4pb2rnh8rp0bs05nq93jjsxap3ssxn";
-      name = "kaccounts-providers-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kaccounts-providers-17.08.3.tar.xz";
+      sha256 = "1y3ykj4q6m14q2lskliv0qy0ml0j9i9svhq06g2j25zd5wwlhbp5";
+      name = "kaccounts-providers-17.08.3.tar.xz";
     };
   };
   kaddressbook = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kaddressbook-17.08.2.tar.xz";
-      sha256 = "0smihkmhi10c0khid3ziiwvbrlk3ihw7f1a2mf1pc62gmagf6iva";
-      name = "kaddressbook-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kaddressbook-17.08.3.tar.xz";
+      sha256 = "1dq3lgrvg7s65mc2x2sgkwpz623ygb0by0y571dqjaz219j03955";
+      name = "kaddressbook-17.08.3.tar.xz";
     };
   };
   kajongg = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kajongg-17.08.2.tar.xz";
-      sha256 = "0607606yisch8s0ffv67fhpn8b5chi0y9h4giasc2s8m67zzjsvz";
-      name = "kajongg-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kajongg-17.08.3.tar.xz";
+      sha256 = "00xb764nxzihz9kh7a82cm7slrj78zjl3s5qb90s03y375q4bha6";
+      name = "kajongg-17.08.3.tar.xz";
     };
   };
   kalarm = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kalarm-17.08.2.tar.xz";
-      sha256 = "17sh27h6c1p0h1r6rfpqmh1pfd7clnwslhnj4rfxhvh95svdqgam";
-      name = "kalarm-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kalarm-17.08.3.tar.xz";
+      sha256 = "0rmdxx59iykn6f746dw9p0dyk96wds4kqr6w2y8fscp889i05g2a";
+      name = "kalarm-17.08.3.tar.xz";
     };
   };
   kalarmcal = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kalarmcal-17.08.2.tar.xz";
-      sha256 = "00bfr9xsyg3r8nmvsana2n9m8ynhw1wcvx7dw3pazxf3f1sn5qvc";
-      name = "kalarmcal-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kalarmcal-17.08.3.tar.xz";
+      sha256 = "0g4vxkjkc38p2aigmfr2q2qd6x8pr4fj53jkvjq314vqg9sbak9c";
+      name = "kalarmcal-17.08.3.tar.xz";
     };
   };
   kalgebra = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kalgebra-17.08.2.tar.xz";
-      sha256 = "0f7zz9xxqckrkzmfga4ap117wix2ib4lpjq75blk43951qpnwwcw";
-      name = "kalgebra-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kalgebra-17.08.3.tar.xz";
+      sha256 = "0hcrl205z2m5108g1kgxnmkrrg6x2m2p59cmdkbsd0ly0jnfc9w2";
+      name = "kalgebra-17.08.3.tar.xz";
     };
   };
   kalzium = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kalzium-17.08.2.tar.xz";
-      sha256 = "1b27rx0ws6bikqa9gdr8d4mfqwsgcin5nl2m7svzdz27mb463iwc";
-      name = "kalzium-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kalzium-17.08.3.tar.xz";
+      sha256 = "142lcm1d7v8xknmqg00cgdz3iaydr6c9wblpij3wykffd53x7ind";
+      name = "kalzium-17.08.3.tar.xz";
     };
   };
   kamera = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kamera-17.08.2.tar.xz";
-      sha256 = "19id26637w39b6dlsvhllnnpvcphh20mvva1394pw386s2irdrca";
-      name = "kamera-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kamera-17.08.3.tar.xz";
+      sha256 = "0zrny1f27z0drsna2lpw9sr4y7z479lys3vzcysgf1fv8b8jdjdh";
+      name = "kamera-17.08.3.tar.xz";
     };
   };
   kanagram = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kanagram-17.08.2.tar.xz";
-      sha256 = "1zs1ww5w9sd9qzapl2shmfarhxsqpm8cifpw17vknwcp1w4qjwpj";
-      name = "kanagram-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kanagram-17.08.3.tar.xz";
+      sha256 = "1v5k67dw47i3n8635w1sc63n7f63hd9wvb44yxaw88clk46acn0k";
+      name = "kanagram-17.08.3.tar.xz";
     };
   };
   kapman = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kapman-17.08.2.tar.xz";
-      sha256 = "0wl6zhm7cyb4ii475nh7pjz1pprccimpvdx5yxph4n99wri4xjd9";
-      name = "kapman-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kapman-17.08.3.tar.xz";
+      sha256 = "0gici0v3ya16nk0b33cm5n95gdfhjqpy8wjg5y8bj12dby1d0n2w";
+      name = "kapman-17.08.3.tar.xz";
     };
   };
   kapptemplate = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kapptemplate-17.08.2.tar.xz";
-      sha256 = "0b92kamyvw81bxvxly16kd1kcyn8l48cvk4hp0kqfxv5drr0y2sp";
-      name = "kapptemplate-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kapptemplate-17.08.3.tar.xz";
+      sha256 = "16j1lx6rp0lqmcd8fyaishc0i2670v0map270z9575101338cyvm";
+      name = "kapptemplate-17.08.3.tar.xz";
     };
   };
   kate = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kate-17.08.2.tar.xz";
-      sha256 = "1m4dh9v1y8a3398wd3qv2qcz1lqjnji62cswnw8ch4hxmns6lib2";
-      name = "kate-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kate-17.08.3.tar.xz";
+      sha256 = "1yjzhf0a1skxz6iipac3z1p2wswn8bfjfr3k8qb6lhwlhbapc33x";
+      name = "kate-17.08.3.tar.xz";
     };
   };
   katomic = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/katomic-17.08.2.tar.xz";
-      sha256 = "1l8nvsm6mfsb1bvwhj77qicq010vmif8y046d2mc5sgw6xhg6xw5";
-      name = "katomic-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/katomic-17.08.3.tar.xz";
+      sha256 = "0y00la43lc1352fipzglyvaf1cqalf0vkygg8r9vizm8vycp7hp9";
+      name = "katomic-17.08.3.tar.xz";
     };
   };
   kblackbox = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kblackbox-17.08.2.tar.xz";
-      sha256 = "0i5zy6zm8w4i5hljmv1qyhrr5iv7m5qr854f6j0iyvam33f68gdh";
-      name = "kblackbox-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kblackbox-17.08.3.tar.xz";
+      sha256 = "18lz0nb8zp95higssscgcr2cj1ni71bckk1wazyryxkmmmqk2rdn";
+      name = "kblackbox-17.08.3.tar.xz";
     };
   };
   kblocks = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kblocks-17.08.2.tar.xz";
-      sha256 = "1qh2lcg9293icya06jwa01vri8y1m99jir7d0zxpwlm6rndrkca5";
-      name = "kblocks-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kblocks-17.08.3.tar.xz";
+      sha256 = "1nf3ws0dzzwqc87v6jqi1x5zm7w56cgfingr5plpp3cj8wv8jnvw";
+      name = "kblocks-17.08.3.tar.xz";
     };
   };
   kblog = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kblog-17.08.2.tar.xz";
-      sha256 = "1095qs877zjip4899fisgyssp1n3j8rxpxkd7dc6ms4b82xnrz19";
-      name = "kblog-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kblog-17.08.3.tar.xz";
+      sha256 = "0cnbn0wmva8xm2i05w5pdikw5mbx3z6mim3k98v2r954qml7xqdk";
+      name = "kblog-17.08.3.tar.xz";
     };
   };
   kbounce = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kbounce-17.08.2.tar.xz";
-      sha256 = "0bkmk26spmlq607ycmyc5sfzi7rknim0d39fdvmn915xy7dps2l1";
-      name = "kbounce-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kbounce-17.08.3.tar.xz";
+      sha256 = "12yj5jmpvhj5cxr4i818lp9cbcrdrvq9r7s202nzx5znxs11bbf6";
+      name = "kbounce-17.08.3.tar.xz";
     };
   };
   kbreakout = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kbreakout-17.08.2.tar.xz";
-      sha256 = "02c4ldyxd6hcffivp1n8k5q42dibwpcf4xdp856zkaf9hk40ssjz";
-      name = "kbreakout-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kbreakout-17.08.3.tar.xz";
+      sha256 = "14d4cx91vv8bvvpjwbrwcvjczzs8j58yzazsfgqwhrj47cwhya43";
+      name = "kbreakout-17.08.3.tar.xz";
     };
   };
   kbruch = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kbruch-17.08.2.tar.xz";
-      sha256 = "0v8c63mxpd10nnbxiyfghbbjm97q37w9z08dzlys996nychmw0ba";
-      name = "kbruch-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kbruch-17.08.3.tar.xz";
+      sha256 = "0jxlybkmzs24482fmy7hhk2apyq26fpdblpnpdbqnydz95707475";
+      name = "kbruch-17.08.3.tar.xz";
     };
   };
   kcachegrind = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcachegrind-17.08.2.tar.xz";
-      sha256 = "04dh0a33z7i1nf07bhc05gm1jr4wvv4a86l9avk6dgja0pag6j30";
-      name = "kcachegrind-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcachegrind-17.08.3.tar.xz";
+      sha256 = "0xmnpbli7ndlv0532hpnqgvbkpw8y176jydhs6hy73ywwm416mvs";
+      name = "kcachegrind-17.08.3.tar.xz";
     };
   };
   kcalc = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcalc-17.08.2.tar.xz";
-      sha256 = "1k1l3qj4mdm8b0qbjp09hk4zd0y9qwzp062a0r428mvvcmrvpylw";
-      name = "kcalc-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcalc-17.08.3.tar.xz";
+      sha256 = "0ck1hjv1v9fj7ckl4blpmfxzjx61ihc6av71m710nk7iv6gncsfm";
+      name = "kcalc-17.08.3.tar.xz";
     };
   };
   kcalcore = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcalcore-17.08.2.tar.xz";
-      sha256 = "1j3vr2ycwsgahngwhvkv747b5rr062sx6xi35bj9anmkhpbs9kwi";
-      name = "kcalcore-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcalcore-17.08.3.tar.xz";
+      sha256 = "0iy6dwzrcwzhjcz8yajp4mvbxr6vkxp4bnbnh9k2zvxgmg4y63h5";
+      name = "kcalcore-17.08.3.tar.xz";
     };
   };
   kcalutils = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcalutils-17.08.2.tar.xz";
-      sha256 = "02f5vr0l41kv6g92jj9g8yz5y422qvlgd3jbx3gmsagxxyvl5gss";
-      name = "kcalutils-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcalutils-17.08.3.tar.xz";
+      sha256 = "1vs6qnv31s01i7wb7kz86v17z0wrymcclmwx2hj7vl4jqr532zdq";
+      name = "kcalutils-17.08.3.tar.xz";
     };
   };
   kcharselect = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcharselect-17.08.2.tar.xz";
-      sha256 = "1nmsn0kibd318dnka96lisplcggrvcgsivrqk322mw9wg6xhg5i9";
-      name = "kcharselect-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcharselect-17.08.3.tar.xz";
+      sha256 = "1ib3rqd43yprnp07vvmg029a44dimisycv030j3qd87r3yw06phs";
+      name = "kcharselect-17.08.3.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcolorchooser-17.08.2.tar.xz";
-      sha256 = "0v8x3y2gxp8cm3m1dh8rjpxjnypfvrxm41vrqsz9p8lcs616zg6w";
-      name = "kcolorchooser-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcolorchooser-17.08.3.tar.xz";
+      sha256 = "17aa2k8z7i7ds2s3ampkci4n0003rsbx4fj3l773ylb11fyl3b2f";
+      name = "kcolorchooser-17.08.3.tar.xz";
     };
   };
   kcontacts = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcontacts-17.08.2.tar.xz";
-      sha256 = "1agwvi3lnmdz9fhqg6i029jpcwys4zsk2k5rpzjdqaf7bvccb9cl";
-      name = "kcontacts-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcontacts-17.08.3.tar.xz";
+      sha256 = "0dsx0bgf6rcqrl31xcklh368lr93pn2ylipw81svpnqya1ry31dk";
+      name = "kcontacts-17.08.3.tar.xz";
     };
   };
   kcron = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kcron-17.08.2.tar.xz";
-      sha256 = "1diqgcnlbq9x6w3sj4lk1i3kbi4g5w4j1knkc4qqjz3a6kfaqk60";
-      name = "kcron-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kcron-17.08.3.tar.xz";
+      sha256 = "0xmd25dfhpkaa6zzmc7xdfn4fv0awfqjv2r166hmqd32gnx70bry";
+      name = "kcron-17.08.3.tar.xz";
     };
   };
   kdav = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdav-17.08.2.tar.xz";
-      sha256 = "0cyh8qnzcnb7qnyjbyy73bj78kqjq853aaz7fskg2f3bk2bq5fkf";
-      name = "kdav-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdav-17.08.3.tar.xz";
+      sha256 = "1v7xclq8qz4pmvp1asavammlfwi2pg1y0fabapqpnglx194rbwic";
+      name = "kdav-17.08.3.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdebugsettings-17.08.2.tar.xz";
-      sha256 = "0i62w45flirca09bkwxkyyr4zhvzi4rxq7l6xh4liinl1n9kdf7w";
-      name = "kdebugsettings-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdebugsettings-17.08.3.tar.xz";
+      sha256 = "1gfcnwpmx6dd12d9kycf0khi5s85932b1wvyw1mr5dhlqyyqf1s4";
+      name = "kdebugsettings-17.08.3.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-dev-scripts-17.08.2.tar.xz";
-      sha256 = "1prk2j5y8rcz3xkhw2fnfhsky9jnk25akdg2whvz4zpvfvxn5jcw";
-      name = "kde-dev-scripts-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-dev-scripts-17.08.3.tar.xz";
+      sha256 = "1dydd198jfcjm58m5qk071kx18gbgnbwf9mcx20ibanq17cdh3px";
+      name = "kde-dev-scripts-17.08.3.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-dev-utils-17.08.2.tar.xz";
-      sha256 = "0zzf1w6avjwzyr8p73jqidzzfgx7gpiksmgnfqm4nf91snfg7pp4";
-      name = "kde-dev-utils-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-dev-utils-17.08.3.tar.xz";
+      sha256 = "184sx4i5k8rnx5572460v2jnd0abdr2i5gp74khbjlgagkdvcj07";
+      name = "kde-dev-utils-17.08.3.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdeedu-data-17.08.2.tar.xz";
-      sha256 = "17jh5m5h64z6gkwblpq7jdsa4653bakz1mgy6qlyjlh8nljlf6wk";
-      name = "kdeedu-data-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdeedu-data-17.08.3.tar.xz";
+      sha256 = "12vy656ng14gq93cw30bwdg15jvwr6qvlsjk0vfmljvcbc9171ww";
+      name = "kdeedu-data-17.08.3.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdegraphics-mobipocket-17.08.2.tar.xz";
-      sha256 = "008qp18m720759wj1bjm1z2nig1vafjcz8wifjgqdn3drn35qqvg";
-      name = "kdegraphics-mobipocket-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdegraphics-mobipocket-17.08.3.tar.xz";
+      sha256 = "1rfi44lh25knc0jf02fazh6s4wy1h8m76i9njcjxbjrz7x518cfj";
+      name = "kdegraphics-mobipocket-17.08.3.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdegraphics-thumbnailers-17.08.2.tar.xz";
-      sha256 = "11qf9dnqzw634iilmbfi9sy20w228y72w2aasjw7kg1l7y4y3y07";
-      name = "kdegraphics-thumbnailers-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdegraphics-thumbnailers-17.08.3.tar.xz";
+      sha256 = "0irsa4x6pi5jq36yz1kgkdv8946w05mr19afydpz1jpa2knhkc6i";
+      name = "kdegraphics-thumbnailers-17.08.3.tar.xz";
     };
   };
   kde-l10n-ar = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ar-17.08.2.tar.xz";
-      sha256 = "1m5qi2qw4ndqzshg7bbi3mkvxpk0dj453bngm7qzmp9bgwpbgk3b";
-      name = "kde-l10n-ar-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ar-17.08.3.tar.xz";
+      sha256 = "0j06r39gam92bxm25vc8x7bxm6143pww42d9ala13akh3gh56wmy";
+      name = "kde-l10n-ar-17.08.3.tar.xz";
     };
   };
   kde-l10n-ast = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ast-17.08.2.tar.xz";
-      sha256 = "1y2qahv1d40k16s9xjckc51szzm8n2nhdy5bjqpakxv3iqy2yqvz";
-      name = "kde-l10n-ast-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ast-17.08.3.tar.xz";
+      sha256 = "1kmv0ajbd9dws1al4qx9k2hnsqf2dwkj2ww12xn3flrqg71kgnpb";
+      name = "kde-l10n-ast-17.08.3.tar.xz";
     };
   };
   kde-l10n-bg = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-bg-17.08.2.tar.xz";
-      sha256 = "0h0ls4k1jyj8w2qh688nv43p6xxad3amh4gslg4xxk30scl58pay";
-      name = "kde-l10n-bg-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-bg-17.08.3.tar.xz";
+      sha256 = "0dv2hdki9mbc6kq6b1gzpqijgq31ffz4la9aprzj57mk4l14vkp1";
+      name = "kde-l10n-bg-17.08.3.tar.xz";
     };
   };
   kde-l10n-bs = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-bs-17.08.2.tar.xz";
-      sha256 = "1n2hw8835hf87d4sihnbryh702h6vh2z65s15lsrk5l760jdvyg7";
-      name = "kde-l10n-bs-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-bs-17.08.3.tar.xz";
+      sha256 = "0makcag2kjns6528ldrjr52r412yi1y947lqq5db8ya6i8bxlsl2";
+      name = "kde-l10n-bs-17.08.3.tar.xz";
     };
   };
   kde-l10n-ca = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ca-17.08.2.tar.xz";
-      sha256 = "18g4vs2r63p25a0i8ggyv3gi7df54z1hv140lg44k5g4pffbzv0z";
-      name = "kde-l10n-ca-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ca-17.08.3.tar.xz";
+      sha256 = "13n0y9rmcnaka5hnmjp6x99pdvx19bb5f7m0wmnkkq0v8xs0cr53";
+      name = "kde-l10n-ca-17.08.3.tar.xz";
     };
   };
   kde-l10n-ca_valencia = {
-    version = "ca_valencia-17.08.2";
+    version = "ca_valencia-17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ca@valencia-17.08.2.tar.xz";
-      sha256 = "0p7ykdkfxkqm6fa8y95j3jsmqlnkxfsigi457h8yhvikjvlym9an";
-      name = "kde-l10n-ca_valencia-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ca@valencia-17.08.3.tar.xz";
+      sha256 = "0h4iznjvzy4lvb91vpb4f7jlrvi3a9z56i7j3xm0ihf1qmgxxzmj";
+      name = "kde-l10n-ca_valencia-17.08.3.tar.xz";
     };
   };
   kde-l10n-cs = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-cs-17.08.2.tar.xz";
-      sha256 = "13qxxh1rxv25i53r6744hyr7n7nhvhnxwb425caq0z8cl0y727xi";
-      name = "kde-l10n-cs-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-cs-17.08.3.tar.xz";
+      sha256 = "0dadsgmg7pvagpq0nj4hs889zvk2lw085wlv2mw6jfminjav4c2d";
+      name = "kde-l10n-cs-17.08.3.tar.xz";
     };
   };
   kde-l10n-da = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-da-17.08.2.tar.xz";
-      sha256 = "1nqfmq3scmka10fqvd4q62klrsly0zxk5maqp914r2kq9a4761sr";
-      name = "kde-l10n-da-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-da-17.08.3.tar.xz";
+      sha256 = "04w1clqk3p0zkv01406iwkwp572vwfpn94x8g7hxraaz2rzs2qnf";
+      name = "kde-l10n-da-17.08.3.tar.xz";
     };
   };
   kde-l10n-de = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-de-17.08.2.tar.xz";
-      sha256 = "0q0sqzsd9qig05qapa6psizcayfcr68jkz07wv1z0lsij6hbv81w";
-      name = "kde-l10n-de-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-de-17.08.3.tar.xz";
+      sha256 = "1cxpdwvpymf1yqgs54v6f8hgxwyblv0i0zpm5w5wrimmg8lnbrc8";
+      name = "kde-l10n-de-17.08.3.tar.xz";
     };
   };
   kde-l10n-el = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-el-17.08.2.tar.xz";
-      sha256 = "1g07qwgc5mm3x6diab934cfl9acl0baa5x1d1139c84x65d5iisx";
-      name = "kde-l10n-el-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-el-17.08.3.tar.xz";
+      sha256 = "1csskz68dsrlvkr5iri8w0wx2g5h7db18dpnlcmbl076l9ds9nmv";
+      name = "kde-l10n-el-17.08.3.tar.xz";
     };
   };
   kde-l10n-en_GB = {
-    version = "en_GB-17.08.2";
+    version = "en_GB-17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-en_GB-17.08.2.tar.xz";
-      sha256 = "03v7q53ng095rsc5h13d7ysakcr3ansvq259xw8ksqwnp3yzgivf";
-      name = "kde-l10n-en_GB-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-en_GB-17.08.3.tar.xz";
+      sha256 = "1vf6h68biiqr9vzqlig34z47clkdk6ncr3mhan7rajsk1dlp6qwy";
+      name = "kde-l10n-en_GB-17.08.3.tar.xz";
     };
   };
   kde-l10n-eo = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-eo-17.08.2.tar.xz";
-      sha256 = "1w79dmbja6aga6z8wz5pisd9r6g5gdcbqyzf8nlj2yjvijdv19h5";
-      name = "kde-l10n-eo-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-eo-17.08.3.tar.xz";
+      sha256 = "0a7wk6xfhq7zj02zjadnp7ml97r5vvgjvlm5yajz6l4q5l0vsdnn";
+      name = "kde-l10n-eo-17.08.3.tar.xz";
     };
   };
   kde-l10n-es = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-es-17.08.2.tar.xz";
-      sha256 = "0j2y55iql56wwzfmfm5c0c3f64lqr74hqzqf5bcckhh6svjiwb9m";
-      name = "kde-l10n-es-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-es-17.08.3.tar.xz";
+      sha256 = "1b7jzccicb58s3v796x0k2fwyfq8qmqyb5b26y5x9xknk7mv3fkz";
+      name = "kde-l10n-es-17.08.3.tar.xz";
     };
   };
   kde-l10n-et = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-et-17.08.2.tar.xz";
-      sha256 = "0d7c3ij74iskf9hbfjjl48jfpgihlg8fjabcak34bklcf1h8qrl9";
-      name = "kde-l10n-et-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-et-17.08.3.tar.xz";
+      sha256 = "1d10yq8d5fjhgc0zvz3izl1c15i9g8vw5kgs2mvciwhaj6sqgk78";
+      name = "kde-l10n-et-17.08.3.tar.xz";
     };
   };
   kde-l10n-eu = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-eu-17.08.2.tar.xz";
-      sha256 = "164851achb1p4yaw4x6sq83ibl6gj4iqh4771nc847rywgmq48dh";
-      name = "kde-l10n-eu-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-eu-17.08.3.tar.xz";
+      sha256 = "1r6nyjibagqfk4s1c2sylxlsq3jv7vhc01bbwpdl314rhcv67lkq";
+      name = "kde-l10n-eu-17.08.3.tar.xz";
     };
   };
   kde-l10n-fa = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-fa-17.08.2.tar.xz";
-      sha256 = "030wwv8527yhn6k6jmjb790d05gz493dnhr759zv1yg0r1r14lsi";
-      name = "kde-l10n-fa-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fa-17.08.3.tar.xz";
+      sha256 = "0slrrsp8wgh33zv779mqdf3km4h88mzqfzdds08g8hr3mimp8ibj";
+      name = "kde-l10n-fa-17.08.3.tar.xz";
     };
   };
   kde-l10n-fi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-fi-17.08.2.tar.xz";
-      sha256 = "1rvpkdssy346aijdb183j6fnpg7wqac2svg19rjnz40rg1sbqs5g";
-      name = "kde-l10n-fi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fi-17.08.3.tar.xz";
+      sha256 = "10axj320my3bgfqn1rpwpn4nii3bh39afsvqkbz6xh01sci4z47w";
+      name = "kde-l10n-fi-17.08.3.tar.xz";
     };
   };
   kde-l10n-fr = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-fr-17.08.2.tar.xz";
-      sha256 = "0i9525dvns41gvgdi3q760fivhjq8c81hsx6rmnp5gxwj2bp8nb9";
-      name = "kde-l10n-fr-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-fr-17.08.3.tar.xz";
+      sha256 = "0gqmq0hwxmj2awjyhhy81nwrks4mlqdnbfinxsrsj1kmklsx8pdg";
+      name = "kde-l10n-fr-17.08.3.tar.xz";
     };
   };
   kde-l10n-ga = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ga-17.08.2.tar.xz";
-      sha256 = "0a7ym789nqjngx0sjirxb19q0wzbh250kwsrjad5nw810syk2k8d";
-      name = "kde-l10n-ga-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ga-17.08.3.tar.xz";
+      sha256 = "0p7jy5sh2x1fc6mfacs1f5brq86hw6xk7bccc30k5c8b0kfbvdf4";
+      name = "kde-l10n-ga-17.08.3.tar.xz";
     };
   };
   kde-l10n-gl = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-gl-17.08.2.tar.xz";
-      sha256 = "1n0f4hs3qkraxc05ga2z4mzr425n5386f5wrd9crsw0pmsm24nm6";
-      name = "kde-l10n-gl-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-gl-17.08.3.tar.xz";
+      sha256 = "185yw84i04llag4kpi3lmmy9niis2z3rd5ch2x7y4jyq3kdpwhi4";
+      name = "kde-l10n-gl-17.08.3.tar.xz";
     };
   };
   kde-l10n-he = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-he-17.08.2.tar.xz";
-      sha256 = "1bk8ms9jspyphxki8fl2i8fy4b2xsx3bi55fhpah9r10fb3prccx";
-      name = "kde-l10n-he-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-he-17.08.3.tar.xz";
+      sha256 = "0dx0mvl4vapkyir8a0a1dgv2h1hjsr5n2ykjihk21ykf7axvqqd4";
+      name = "kde-l10n-he-17.08.3.tar.xz";
     };
   };
   kde-l10n-hi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-hi-17.08.2.tar.xz";
-      sha256 = "1wfjj9xdnyq94h5g3054mvwn7vd9v1n1myxclxfqszbym1lp9f6h";
-      name = "kde-l10n-hi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hi-17.08.3.tar.xz";
+      sha256 = "0f6p7bwvvqj7jdaqsn4nxjsb5cdna9q4cp59wfy05ppi685qqp4v";
+      name = "kde-l10n-hi-17.08.3.tar.xz";
     };
   };
   kde-l10n-hr = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-hr-17.08.2.tar.xz";
-      sha256 = "070cbkpvvpxhi2kvmf97wazxn2x7jvrzwadfxwp8r6h1bxgpiq5f";
-      name = "kde-l10n-hr-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hr-17.08.3.tar.xz";
+      sha256 = "0yd4sqfa59ca57ig55x46fp59pjxby6ha5bhkzhcd1d2baa4a672";
+      name = "kde-l10n-hr-17.08.3.tar.xz";
     };
   };
   kde-l10n-hu = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-hu-17.08.2.tar.xz";
-      sha256 = "1g77mh1av10h24hkqim86ik23nqxj6an4r4swzxl3ncibdx1x02f";
-      name = "kde-l10n-hu-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-hu-17.08.3.tar.xz";
+      sha256 = "1s3vgjslnffxivrx69dnz4c2iyjf2awv51k8bbbfjw271422wvfg";
+      name = "kde-l10n-hu-17.08.3.tar.xz";
     };
   };
   kde-l10n-ia = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ia-17.08.2.tar.xz";
-      sha256 = "1d83558mvki39sffhrha6z3dgs1giwpbk27yi759fbc4k07w28pv";
-      name = "kde-l10n-ia-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ia-17.08.3.tar.xz";
+      sha256 = "1jpvla8h5ji9lcdhk7rinixkyr6wax30wp9wvqqqd8p9dp18i0cp";
+      name = "kde-l10n-ia-17.08.3.tar.xz";
     };
   };
   kde-l10n-id = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-id-17.08.2.tar.xz";
-      sha256 = "0c1pfxc25izgrikbmp2afmi1j5i9gp9g3hkxn8c1znmwi4a0jp9n";
-      name = "kde-l10n-id-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-id-17.08.3.tar.xz";
+      sha256 = "191x45jv4bzkglyng7fp3fblcbirp9k94h9r54sk32idwqkiwngx";
+      name = "kde-l10n-id-17.08.3.tar.xz";
     };
   };
   kde-l10n-is = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-is-17.08.2.tar.xz";
-      sha256 = "1jdh25rs37438acxkpb6bmwwyl4z310jv2k4dxcb3f7ml4szkg4k";
-      name = "kde-l10n-is-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-is-17.08.3.tar.xz";
+      sha256 = "1h3pw9rnssf6wh1n5r01gqnz7riqz6hismndd67xw4pnq7vqpjkm";
+      name = "kde-l10n-is-17.08.3.tar.xz";
     };
   };
   kde-l10n-it = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-it-17.08.2.tar.xz";
-      sha256 = "015wj5xhi3mni6mcc2xv16vn18rmimfzi971jgg8xjd9z7z53fd7";
-      name = "kde-l10n-it-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-it-17.08.3.tar.xz";
+      sha256 = "0n4ivcyjcb47h3455wnzhnlkf26h29r2f9j1dgw9rw32aczb8l68";
+      name = "kde-l10n-it-17.08.3.tar.xz";
     };
   };
   kde-l10n-ja = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ja-17.08.2.tar.xz";
-      sha256 = "0vvvq1zfhj3c5xidrvfh372x4azxic3c8lhy43rn4wjalcmhyzi0";
-      name = "kde-l10n-ja-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ja-17.08.3.tar.xz";
+      sha256 = "0qxf7c8l61xwkhn81phyw4849frzrc032fnbphlgq1nc9kqygara";
+      name = "kde-l10n-ja-17.08.3.tar.xz";
     };
   };
   kde-l10n-kk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-kk-17.08.2.tar.xz";
-      sha256 = "14vhxnchnlmz8ljh21vdrdirygkgkhmqpnnlmrz9pmqay7r8bzpk";
-      name = "kde-l10n-kk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-kk-17.08.3.tar.xz";
+      sha256 = "0wlzv9kgpa2ah2j8dd4vn5gr9jkbmzl6ph3lm5mr7rf0pl14qws2";
+      name = "kde-l10n-kk-17.08.3.tar.xz";
     };
   };
   kde-l10n-km = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-km-17.08.2.tar.xz";
-      sha256 = "0q82bvy359szsfa423rb3b65wbgnmvyk839blr9pzjp3gvhxiza2";
-      name = "kde-l10n-km-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-km-17.08.3.tar.xz";
+      sha256 = "07arvlwxq59xjlgmf348rdrm1gfbzx9yds6qj667mrbk7h1n5ibr";
+      name = "kde-l10n-km-17.08.3.tar.xz";
     };
   };
   kde-l10n-ko = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ko-17.08.2.tar.xz";
-      sha256 = "1v4bjws17mz022n3r49z7rz1pdmqa4dsffj7pm60ixi6p5y3gvk2";
-      name = "kde-l10n-ko-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ko-17.08.3.tar.xz";
+      sha256 = "0cw6v0iqq79hc4llw37s630gf36npc7ngsihqlia4y3pn4mzabwf";
+      name = "kde-l10n-ko-17.08.3.tar.xz";
     };
   };
   kde-l10n-lt = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-lt-17.08.2.tar.xz";
-      sha256 = "0f09kkaghydq4b0fs59vz4h8q8j84qnqaqqaljc3vq05ih3849n5";
-      name = "kde-l10n-lt-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-lt-17.08.3.tar.xz";
+      sha256 = "0mv31nqdxp9wcnwch0sqrgz5pp1y3gmv25p8jvbrfrivpbkmhwv3";
+      name = "kde-l10n-lt-17.08.3.tar.xz";
     };
   };
   kde-l10n-lv = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-lv-17.08.2.tar.xz";
-      sha256 = "0aw8lpdh6y126gbwkfm408lz84kwd44wi3ryi5ascxadklmgcydw";
-      name = "kde-l10n-lv-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-lv-17.08.3.tar.xz";
+      sha256 = "0lyh2lj1h5ihhy22hh0is3s3qd8x88wgbwrqkq9802vksy7f587l";
+      name = "kde-l10n-lv-17.08.3.tar.xz";
     };
   };
   kde-l10n-mr = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-mr-17.08.2.tar.xz";
-      sha256 = "10670r4fmvd1030rnlyl1s1ixiy380jg84h3ayv3m270rydpwn4c";
-      name = "kde-l10n-mr-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-mr-17.08.3.tar.xz";
+      sha256 = "1zpciw63xk0s6jpkw4fpw0d17fcc4h1fdl6v1d3w3c1rs7dmmw9y";
+      name = "kde-l10n-mr-17.08.3.tar.xz";
     };
   };
   kde-l10n-nb = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-nb-17.08.2.tar.xz";
-      sha256 = "0cajcnk3clz175y2vhihpj33lcq5qmd0mgcl0srz5n28978v85wk";
-      name = "kde-l10n-nb-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nb-17.08.3.tar.xz";
+      sha256 = "024ii25iz8lf2g6k1nrr1lmian3wzq4ljx3y8ss1vz244m047xss";
+      name = "kde-l10n-nb-17.08.3.tar.xz";
     };
   };
   kde-l10n-nds = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-nds-17.08.2.tar.xz";
-      sha256 = "0r5zpc48sywkqb227kf963p01w1x7r828pr0dsy711h5wwwbnj93";
-      name = "kde-l10n-nds-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nds-17.08.3.tar.xz";
+      sha256 = "0bp9ap276z86mxldasq6cdskrwkh48z9yfrblgffhh94941i0gcn";
+      name = "kde-l10n-nds-17.08.3.tar.xz";
     };
   };
   kde-l10n-nl = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-nl-17.08.2.tar.xz";
-      sha256 = "02hz160xsacsbimwqva7f5fp2zk7nnngj349v0vhyx85fk2s5hd7";
-      name = "kde-l10n-nl-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nl-17.08.3.tar.xz";
+      sha256 = "00mzrk682r30i8x3navpad3b9jm15h5mp81v92q5cmcmblvvaw0l";
+      name = "kde-l10n-nl-17.08.3.tar.xz";
     };
   };
   kde-l10n-nn = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-nn-17.08.2.tar.xz";
-      sha256 = "005779r53bfzxrir56nxly5c38bzcjs20y690m3g7y4kfvlyas0d";
-      name = "kde-l10n-nn-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-nn-17.08.3.tar.xz";
+      sha256 = "0d45g2n7hvk7p2n84674fqdnsz26hk0scczr6w3kzb2zk95x5734";
+      name = "kde-l10n-nn-17.08.3.tar.xz";
     };
   };
   kde-l10n-pa = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-pa-17.08.2.tar.xz";
-      sha256 = "0475yxyzs6m35hbhk6y68s86sfvwb838ji4ycjwg5164ml6p9x7f";
-      name = "kde-l10n-pa-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pa-17.08.3.tar.xz";
+      sha256 = "0sg35fmw0rs3nzyrhkfvh8b5nm86w5qkjgic4ymrib0grjxbdjcj";
+      name = "kde-l10n-pa-17.08.3.tar.xz";
     };
   };
   kde-l10n-pl = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-pl-17.08.2.tar.xz";
-      sha256 = "13v729a2cpp1spk8zlvynf41naifks5skacgdxx7pnz3z5nq34ih";
-      name = "kde-l10n-pl-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pl-17.08.3.tar.xz";
+      sha256 = "0sk19zh9ykldm66d51k8pkmyql5cfxvgpzp8q3c3n9g60cdx510x";
+      name = "kde-l10n-pl-17.08.3.tar.xz";
     };
   };
   kde-l10n-pt = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-pt-17.08.2.tar.xz";
-      sha256 = "13v7ahpp9yz197qggq6lwgyln2z4cszk4g46jc9c4qg1wq954cch";
-      name = "kde-l10n-pt-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pt-17.08.3.tar.xz";
+      sha256 = "135g0wq2cfkgvwv1y1w9wnnz2bsdf5sdijqnvazkb6j3is4fz2pw";
+      name = "kde-l10n-pt-17.08.3.tar.xz";
     };
   };
   kde-l10n-pt_BR = {
-    version = "pt_BR-17.08.2";
+    version = "pt_BR-17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-pt_BR-17.08.2.tar.xz";
-      sha256 = "19qd7cm96hjbh4bwgy9r00i7fdzrsivjss00vd502s2620wxj8mh";
-      name = "kde-l10n-pt_BR-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-pt_BR-17.08.3.tar.xz";
+      sha256 = "0ww3rhijqs1h9ihszkqvxdi0d4185zpm336837741nwqg601dik0";
+      name = "kde-l10n-pt_BR-17.08.3.tar.xz";
     };
   };
   kde-l10n-ro = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ro-17.08.2.tar.xz";
-      sha256 = "15jyjdvksqvhr7hkkfkb2mp7rkkidq7r15iibphi04d7nf5rgh7h";
-      name = "kde-l10n-ro-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ro-17.08.3.tar.xz";
+      sha256 = "1d45j7xx1mzzgjwqw5svhkcb5v0hqbbzcwg1x1j7xqcggdlx4075";
+      name = "kde-l10n-ro-17.08.3.tar.xz";
     };
   };
   kde-l10n-ru = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ru-17.08.2.tar.xz";
-      sha256 = "1vk54wih1bv85ixl4zv229hi7yvfnljndlfaslzfq2ff0r3j5iyf";
-      name = "kde-l10n-ru-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ru-17.08.3.tar.xz";
+      sha256 = "10py3cz4mpgcaskrsbbr26arg01c3im26zqmjcdwjnkgp8s780pj";
+      name = "kde-l10n-ru-17.08.3.tar.xz";
     };
   };
   kde-l10n-sk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-sk-17.08.2.tar.xz";
-      sha256 = "0n4j3cp9zh2r2jyy2mksm5qx1xxkb847q8vlx896q26cbzc2sl5k";
-      name = "kde-l10n-sk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sk-17.08.3.tar.xz";
+      sha256 = "01607982ms2smr05nslp79x6fjqhvlpjdkkv8fs4vwxvii9wd77w";
+      name = "kde-l10n-sk-17.08.3.tar.xz";
     };
   };
   kde-l10n-sl = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-sl-17.08.2.tar.xz";
-      sha256 = "05dpfmqcdclkkdk58q3dz9h4m5gyfdp0a47pj3wlp8gagn6lrll1";
-      name = "kde-l10n-sl-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sl-17.08.3.tar.xz";
+      sha256 = "10ljgz3jrgbgb06ijq1sp46qc3d7dbyz8dql56zcgz1pbv6pyxqz";
+      name = "kde-l10n-sl-17.08.3.tar.xz";
     };
   };
   kde-l10n-sr = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-sr-17.08.2.tar.xz";
-      sha256 = "1yavz6rfymg9ggb8xa7wrhr774482i7l7f110mbxb0hpp0rb37l4";
-      name = "kde-l10n-sr-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sr-17.08.3.tar.xz";
+      sha256 = "1m12x7w0m4n97crmy9ad6szx92z3cqsvm6fbh99naaaf033962jn";
+      name = "kde-l10n-sr-17.08.3.tar.xz";
     };
   };
   kde-l10n-sv = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-sv-17.08.2.tar.xz";
-      sha256 = "1hznlqyr93zbhp11s4q6x8ad0rscikqdxmgaw9i8h1wjiy926psy";
-      name = "kde-l10n-sv-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-sv-17.08.3.tar.xz";
+      sha256 = "1qqry4xakc4qp140jr5306xfp58d33rxp44mrvmdngzh30bqs6g2";
+      name = "kde-l10n-sv-17.08.3.tar.xz";
     };
   };
   kde-l10n-tr = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-tr-17.08.2.tar.xz";
-      sha256 = "1mmi73sfrzqhwwj2pb7p1bklm0cgprs8mg73k7v1nvzxfj5mm3xl";
-      name = "kde-l10n-tr-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-tr-17.08.3.tar.xz";
+      sha256 = "1as31vjsig32s31qxnx6ykfgpyya3s362ml576ndiyrj84znzby0";
+      name = "kde-l10n-tr-17.08.3.tar.xz";
     };
   };
   kde-l10n-ug = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-ug-17.08.2.tar.xz";
-      sha256 = "0b4qzcp08y6hv7184sxl305rl92y38h68ljs7kbmszggy33fw0xq";
-      name = "kde-l10n-ug-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-ug-17.08.3.tar.xz";
+      sha256 = "1jx2g5xczybfz9915py30g9rqds0191bsaywnj241nzqizy20csz";
+      name = "kde-l10n-ug-17.08.3.tar.xz";
     };
   };
   kde-l10n-uk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-uk-17.08.2.tar.xz";
-      sha256 = "1jvrkc765s0dmbbh6yrfwp0nq3zr8kirp88ddnxv1jn4xk1wj60c";
-      name = "kde-l10n-uk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-uk-17.08.3.tar.xz";
+      sha256 = "14c30x7j8inswccjfb3yslwxjp0ispp1wzq6j4nl5zzj24lkicf8";
+      name = "kde-l10n-uk-17.08.3.tar.xz";
     };
   };
   kde-l10n-wa = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-wa-17.08.2.tar.xz";
-      sha256 = "1jnca594pbvhm6bpqkpaibpn3bh1ady1px1cjqljm3v2173gqgsh";
-      name = "kde-l10n-wa-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-wa-17.08.3.tar.xz";
+      sha256 = "0mz0g6hf4z59vb4i0zkvmyx85mxz7fpwi6yyng03iqzlbpdq0qj7";
+      name = "kde-l10n-wa-17.08.3.tar.xz";
     };
   };
   kde-l10n-zh_CN = {
-    version = "zh_CN-17.08.2";
+    version = "zh_CN-17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-zh_CN-17.08.2.tar.xz";
-      sha256 = "1szwwhd5jsafbnma968crz7x3l6r56qyx253119c0v7hribh2lh0";
-      name = "kde-l10n-zh_CN-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-zh_CN-17.08.3.tar.xz";
+      sha256 = "1l60z9wicf5ka9ik5b85qh0z3n7g9msjv3ckwzm2kj41q9r30559";
+      name = "kde-l10n-zh_CN-17.08.3.tar.xz";
     };
   };
   kde-l10n-zh_TW = {
-    version = "zh_TW-17.08.2";
+    version = "zh_TW-17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-l10n/kde-l10n-zh_TW-17.08.2.tar.xz";
-      sha256 = "1v4qlh63l02689mjbxq3q6ljpij1ryr0z51lmymab65bk7vxh2mw";
-      name = "kde-l10n-zh_TW-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-l10n/kde-l10n-zh_TW-17.08.3.tar.xz";
+      sha256 = "1br778qbxnbsrdpvd34g2m3xc1v725ib4689kw5g36pm1jlf55h0";
+      name = "kde-l10n-zh_TW-17.08.3.tar.xz";
     };
   };
   kdelibs = {
-    version = "4.14.37";
+    version = "4.14.38";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdelibs-4.14.37.tar.xz";
-      sha256 = "0c74yg01r802j5jwl270w9sfkkhsn2fz26xhk5w44a1gycdlm7jf";
-      name = "kdelibs-4.14.37.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdelibs-4.14.38.tar.xz";
+      sha256 = "1zn3yb09sd22bm54is0rn98amj0398zybl550dp406419sil7z9p";
+      name = "kdelibs-4.14.38.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdenetwork-filesharing-17.08.2.tar.xz";
-      sha256 = "0pz2zblg8hly141xkcrqs6hnv76zq5isbvyzdad6sjngjn4spcyc";
-      name = "kdenetwork-filesharing-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdenetwork-filesharing-17.08.3.tar.xz";
+      sha256 = "0vy2cyd9ifxrqw9zk4hyidiprd7730q7hm1gc44l6b4siimxyb4x";
+      name = "kdenetwork-filesharing-17.08.3.tar.xz";
     };
   };
   kdenlive = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdenlive-17.08.2.tar.xz";
-      sha256 = "0a0qadvxy9b2drpj2k163wfg73020qfclkl47krqgrn2mdvibr92";
-      name = "kdenlive-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdenlive-17.08.3.tar.xz";
+      sha256 = "1nh6cmxkr47zlpvcrjm8dfylsdmncb5qhyvb86rypr1qqmbifg5x";
+      name = "kdenlive-17.08.3.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdepim-addons-17.08.2.tar.xz";
-      sha256 = "036zs71aqr749n2cjv61y1xhgg16lsh07lx1kdqcqwyi8qgk7c1m";
-      name = "kdepim-addons-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdepim-addons-17.08.3.tar.xz";
+      sha256 = "1r0qgrliw2g82vgj63l00x0visjclxh2fafngl8ga4dk411nfg4x";
+      name = "kdepim-addons-17.08.3.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdepim-apps-libs-17.08.2.tar.xz";
-      sha256 = "14m7qxvpfdq53amigysqj4y26j8y8c45j7k4j9gv90amlh716ss1";
-      name = "kdepim-apps-libs-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdepim-apps-libs-17.08.3.tar.xz";
+      sha256 = "0706ndzw315szab2qg30x7a6f50iv439rrpdpy321q7ay5fm0f2p";
+      name = "kdepim-apps-libs-17.08.3.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdepim-runtime-17.08.2.tar.xz";
-      sha256 = "0yvrgi8rgwpvzkhzc5zdqyhqxs0czfqqc4dsgprg27a06lb7i3lz";
-      name = "kdepim-runtime-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdepim-runtime-17.08.3.tar.xz";
+      sha256 = "0qc6kkc5rsg9l5plciass6p1ym7arlp6yk7x5ycy53k7fbsh4ak7";
+      name = "kdepim-runtime-17.08.3.tar.xz";
     };
   };
   kde-runtime = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kde-runtime-17.08.2.tar.xz";
-      sha256 = "00bjnbpx2lbjl7nz9z118yanwqmgjmy0nvq4bgxz7i4b68aw17xb";
-      name = "kde-runtime-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kde-runtime-17.08.3.tar.xz";
+      sha256 = "15nfkfz2wwlr1rp93sl1kmxl35wpnlf86225ihl43nhwn6pihb38";
+      name = "kde-runtime-17.08.3.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdesdk-kioslaves-17.08.2.tar.xz";
-      sha256 = "0h1bv0dbi3a8b1q5dj999k28llckgxsf8055fw5fsbx6q2h0rq23";
-      name = "kdesdk-kioslaves-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdesdk-kioslaves-17.08.3.tar.xz";
+      sha256 = "11akksc09mzxnjiqcsxwgwcxzcjpw50cr277lp7p6rx1hdbwlk7a";
+      name = "kdesdk-kioslaves-17.08.3.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdesdk-thumbnailers-17.08.2.tar.xz";
-      sha256 = "0z20hc8ssw439sdc8w2fzkaihzcag8sflymizwgf6x8c7awi4y2v";
-      name = "kdesdk-thumbnailers-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdesdk-thumbnailers-17.08.3.tar.xz";
+      sha256 = "1hhsskrhkq3z6phjkvc43gzsmx0apcpr4sjr9zqqfy847zqsvfm2";
+      name = "kdesdk-thumbnailers-17.08.3.tar.xz";
     };
   };
   kdf = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdf-17.08.2.tar.xz";
-      sha256 = "0pfw8br46475h2v34nc0pnz94icrlivc3xcaxrf3w6x0wypmnhxs";
-      name = "kdf-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdf-17.08.3.tar.xz";
+      sha256 = "1s291c4g51y92wplrqkl528py83xfviyvv1qjyp3c7nyf6g2jvwq";
+      name = "kdf-17.08.3.tar.xz";
     };
   };
   kdialog = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdialog-17.08.2.tar.xz";
-      sha256 = "03lb5h8lbravayx5fddbzb6xgi9dabcyqpld3h32ykw4v26wlb1v";
-      name = "kdialog-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdialog-17.08.3.tar.xz";
+      sha256 = "1n6n06sqgq1s2781pnsbfyczc68l5xx6l0idymj3pmniz3q4svp8";
+      name = "kdialog-17.08.3.tar.xz";
     };
   };
   kdiamond = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kdiamond-17.08.2.tar.xz";
-      sha256 = "1fkldch162m4awk6j7xx61lh8h9i5cb9x38gndz4imvwmyvfqijn";
-      name = "kdiamond-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kdiamond-17.08.3.tar.xz";
+      sha256 = "1czhmxs3k7mx82r1k88h8riwn9jxlz6w60mi4jx8b29qcm532f53";
+      name = "kdiamond-17.08.3.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/keditbookmarks-17.08.2.tar.xz";
-      sha256 = "0dfyp8macmqhczk7b60dc15wqw8wzpbp6wlm6cdibdw7hlia9hfl";
-      name = "keditbookmarks-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/keditbookmarks-17.08.3.tar.xz";
+      sha256 = "115ys7703m611dw6ap2kqv4rgzxp15dsscg1y2gx09afc8fg2i62";
+      name = "keditbookmarks-17.08.3.tar.xz";
     };
   };
   kfilereplace = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kfilereplace-17.08.2.tar.xz";
-      sha256 = "02iwzcn5lm1riv1pg9d5s20q60f569qpx1wdbz1181r6806fsi37";
-      name = "kfilereplace-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kfilereplace-17.08.3.tar.xz";
+      sha256 = "1ksv9igzq65wgsam6ynbbzzyriacbk7y48dzh190p8k2bdf6gij6";
+      name = "kfilereplace-17.08.3.tar.xz";
     };
   };
   kfind = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kfind-17.08.2.tar.xz";
-      sha256 = "06c3ba95h6lzfwlj4svwlrijbv0d8c5siljiradiam65zai2bfpd";
-      name = "kfind-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kfind-17.08.3.tar.xz";
+      sha256 = "16f27ykh52vphq6wjyi1vy6vrzshj0cawmc8fy7y1j5yzzdkx1hk";
+      name = "kfind-17.08.3.tar.xz";
     };
   };
   kfloppy = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kfloppy-17.08.2.tar.xz";
-      sha256 = "0icvsbxcxxg8lyzvzbga34an968gzwpd23zssbfy8flym95ci890";
-      name = "kfloppy-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kfloppy-17.08.3.tar.xz";
+      sha256 = "1d5xn0rxc92k60hc1860mji8dzq932gg4by42gylwldcvgdija14";
+      name = "kfloppy-17.08.3.tar.xz";
     };
   };
   kfourinline = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kfourinline-17.08.2.tar.xz";
-      sha256 = "1d4bfl81v4v512ixi1vbfbvz8vbmn1acfxjazlhk8xjjj0ky3yb2";
-      name = "kfourinline-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kfourinline-17.08.3.tar.xz";
+      sha256 = "1bxzlx55i6vbk8cmpx38g1xdx0swqwd73lw5z584affw464ps1n9";
+      name = "kfourinline-17.08.3.tar.xz";
     };
   };
   kgeography = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kgeography-17.08.2.tar.xz";
-      sha256 = "16fgkp16bhpcibf8q0ivp9zsw8ws44icg34c3r8p5fbggfnkzqk6";
-      name = "kgeography-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kgeography-17.08.3.tar.xz";
+      sha256 = "19k39rjm9lwbv3p6iifam80li5bhw4xf2g4i4hj0h7gyrj9gb1mp";
+      name = "kgeography-17.08.3.tar.xz";
     };
   };
   kget = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kget-17.08.2.tar.xz";
-      sha256 = "1n6ky1bvr24hj3d6s1lfmyybr73q9p59w80fpzbx5v8c8l2g40w0";
-      name = "kget-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kget-17.08.3.tar.xz";
+      sha256 = "01z3ij4iv3kgwy0fcnrf4qpfgapflx1pgv2hiaykgsj6ij24fx6a";
+      name = "kget-17.08.3.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kgoldrunner-17.08.2.tar.xz";
-      sha256 = "085ydmcmaiahzq32gasc5ihbxg25glpc9alqzhd4flzvqf646xmx";
-      name = "kgoldrunner-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kgoldrunner-17.08.3.tar.xz";
+      sha256 = "1k09pw7lm17702p0lliyl767zwk4n3gkkzj441cq3fqjnwm93lx4";
+      name = "kgoldrunner-17.08.3.tar.xz";
     };
   };
   kgpg = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kgpg-17.08.2.tar.xz";
-      sha256 = "1nrz2p6h13wi4vk4mrpcjkksrr6brj1aap4mf1rpj0g1mhrhwqly";
-      name = "kgpg-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kgpg-17.08.3.tar.xz";
+      sha256 = "1g06n6i9qqvalmpg2zan7qg7j7dp4rn152pashs3jxij29n1bw7h";
+      name = "kgpg-17.08.3.tar.xz";
     };
   };
   khangman = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/khangman-17.08.2.tar.xz";
-      sha256 = "17qmsixr4ic86imdrw0z9lyjhnw00ycnxyyrzb736cw7s4jnnick";
-      name = "khangman-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/khangman-17.08.3.tar.xz";
+      sha256 = "1fny78d3vaaz67css4i14pnvkm5p586ib8mwrs2rglc931c89dqq";
+      name = "khangman-17.08.3.tar.xz";
     };
   };
   khelpcenter = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/khelpcenter-17.08.2.tar.xz";
-      sha256 = "0n4rdw606rhc3fs7kqg28dh8ay7q3ihiaraay8by3bk5dqby8r8k";
-      name = "khelpcenter-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/khelpcenter-17.08.3.tar.xz";
+      sha256 = "089aahdr1yibff4y0l78m0wzz7m0mc090g4fp4aj4gp56wz6i5jn";
+      name = "khelpcenter-17.08.3.tar.xz";
     };
   };
   kholidays = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kholidays-17.08.2.tar.xz";
-      sha256 = "03acmrw577lbs5h8az4wiw0dlmxmjiqak8pvm7w0ssmd2mrkggl2";
-      name = "kholidays-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kholidays-17.08.3.tar.xz";
+      sha256 = "17razwvskf6i5hidlfp98bmfrijp8hn5gxrqcjxc49wpkhlj70jm";
+      name = "kholidays-17.08.3.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kidentitymanagement-17.08.2.tar.xz";
-      sha256 = "1ylv4qcsry9m8zjddgpxb93yfmzbf0aikvf4m7j040272z2as6q9";
-      name = "kidentitymanagement-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kidentitymanagement-17.08.3.tar.xz";
+      sha256 = "0k926vwdhrk4ilpn0zhkcn26j1h7nqlzzi9mimybz1sp4fzxa83v";
+      name = "kidentitymanagement-17.08.3.tar.xz";
     };
   };
   kig = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kig-17.08.2.tar.xz";
-      sha256 = "19jm98rlfvzsqip8vdi8gf1hynfkizjn61j4p1srgaciffx5l8zb";
-      name = "kig-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kig-17.08.3.tar.xz";
+      sha256 = "0wf03fm7fpph52ilxckz02ikn6mq486ps8p8byq2vvfwh6z0w6wg";
+      name = "kig-17.08.3.tar.xz";
     };
   };
   kigo = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kigo-17.08.2.tar.xz";
-      sha256 = "04qlqghgnnyqcvc1f3s4l9as4pma1g09jdgy48jwxlbg1h60m48z";
-      name = "kigo-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kigo-17.08.3.tar.xz";
+      sha256 = "1k850vmsifvab14aaqkivgrw8794yhvn7d10c5ib2zf6447cl8m5";
+      name = "kigo-17.08.3.tar.xz";
     };
   };
   killbots = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/killbots-17.08.2.tar.xz";
-      sha256 = "1xpigas92xn911jm0zrq47hpnxxr4lb9bvv9f5b6i7k9z8p9m8zl";
-      name = "killbots-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/killbots-17.08.3.tar.xz";
+      sha256 = "0ds391xx2d792069kl998f84qym26964ph5bja6bwkhgvws84r9g";
+      name = "killbots-17.08.3.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kimagemapeditor-17.08.2.tar.xz";
-      sha256 = "13z3z4pjgky4bh5js79rnsbzcxj0ksh4wdqx3fgmjs5mzbaka5gg";
-      name = "kimagemapeditor-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kimagemapeditor-17.08.3.tar.xz";
+      sha256 = "0clzk2d63hy1vvkdpxa1j5pp7y28x467wd9zfvv6k2vw703ghqlx";
+      name = "kimagemapeditor-17.08.3.tar.xz";
     };
   };
   kimap = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kimap-17.08.2.tar.xz";
-      sha256 = "0klpqy092hfqrvmm4nx3blwjnkybhg9zji500ckid90kv547ffmb";
-      name = "kimap-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kimap-17.08.3.tar.xz";
+      sha256 = "0c5inldmlwc5x2q1vhvj0wv61h6986m068a2k4xrrbirpb4pcwls";
+      name = "kimap-17.08.3.tar.xz";
     };
   };
   kio-extras = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kio-extras-17.08.2.tar.xz";
-      sha256 = "1pblk8vi2gcvyjw71pwihpd9n4qlhcksfs3py8mcll1pz2ijbz6n";
-      name = "kio-extras-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kio-extras-17.08.3.tar.xz";
+      sha256 = "0gq187435yd0251znqicpcn0r89aar7a64bjpf6x0zhdlli8n9jc";
+      name = "kio-extras-17.08.3.tar.xz";
     };
   };
   kiriki = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kiriki-17.08.2.tar.xz";
-      sha256 = "1w83ggi02ibhgsmyw5s9cnjjqgx0zwbakf42l1dif9882svg38h7";
-      name = "kiriki-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kiriki-17.08.3.tar.xz";
+      sha256 = "1cbijn0358gpr21yfab84gybf5vqxwilwbhfl6nj8qmppp2bpjqd";
+      name = "kiriki-17.08.3.tar.xz";
     };
   };
   kiten = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kiten-17.08.2.tar.xz";
-      sha256 = "0rdkwv4njdpv1air697gwlzx843ddqwa7kl15i012307jfgkbkj4";
-      name = "kiten-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kiten-17.08.3.tar.xz";
+      sha256 = "0v00q9hs94p5r6x7s7i12814pfydd5y1bzp6sm5x0vx1ixdnkx89";
+      name = "kiten-17.08.3.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kjumpingcube-17.08.2.tar.xz";
-      sha256 = "0q4y35ffq48yc2h843vv970rg4h8miy5pbsxkkrflwljcarwxv65";
-      name = "kjumpingcube-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kjumpingcube-17.08.3.tar.xz";
+      sha256 = "13ifm6drw4m1dzssfalazmnsr5f8z9gla3aypb9ny1xm9ahlgfwh";
+      name = "kjumpingcube-17.08.3.tar.xz";
     };
   };
   kldap = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kldap-17.08.2.tar.xz";
-      sha256 = "1p0ydrhji8cb4fmciyazy44d2nz6mhcl1brqn4ridv98hqa2ybpc";
-      name = "kldap-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kldap-17.08.3.tar.xz";
+      sha256 = "0bnx5fc48ppsykpqwjgsqjd7s4azgzk82k9xgaw566nxqqvgpzsv";
+      name = "kldap-17.08.3.tar.xz";
     };
   };
   kleopatra = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kleopatra-17.08.2.tar.xz";
-      sha256 = "0g5qg0kg1d0cza3689ppvj4hdhqdsxjcn8hc9cfpsapz28is8yk4";
-      name = "kleopatra-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kleopatra-17.08.3.tar.xz";
+      sha256 = "0vglphfxq37pxdrrchgzkdlzlzr18qlfwy9g64njyddnsv48pfx8";
+      name = "kleopatra-17.08.3.tar.xz";
     };
   };
   klettres = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/klettres-17.08.2.tar.xz";
-      sha256 = "1n1z4nj3rqiyqz0ysr6fvhygayvxfyljg3z6f0y6f70n9r5n999m";
-      name = "klettres-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/klettres-17.08.3.tar.xz";
+      sha256 = "14jxbvil45hc2kqky7yhxrgzpv4094lk9ri0j05i1av6784s9555";
+      name = "klettres-17.08.3.tar.xz";
     };
   };
   klickety = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/klickety-17.08.2.tar.xz";
-      sha256 = "1haqc96jivnb93vhzmd9kp446p32gmkpf5zys5ix20r6lbsywgd9";
-      name = "klickety-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/klickety-17.08.3.tar.xz";
+      sha256 = "01hqf41m8pviziq1x562rd85357kkfgd0x0ba1vasimjddg6v6qa";
+      name = "klickety-17.08.3.tar.xz";
     };
   };
   klines = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/klines-17.08.2.tar.xz";
-      sha256 = "1v5gqyyc6vl3s44w9v34q0g27fxf85kkk9i188j48q0kiblbxq8d";
-      name = "klines-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/klines-17.08.3.tar.xz";
+      sha256 = "1s0krcqbqii9fqrymm4bb9ssznzyv8bijk5lcngwgxs24igl0g4d";
+      name = "klines-17.08.3.tar.xz";
     };
   };
   klinkstatus = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/klinkstatus-17.08.2.tar.xz";
-      sha256 = "1nfflb850mr1cd065lwryx6rd47w5bamg7sznvrhzjzqzrq6sm0x";
-      name = "klinkstatus-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/klinkstatus-17.08.3.tar.xz";
+      sha256 = "0bv5ahcnss6ziccx9mmvf5bdsff9drjqpmq9ln51524bjn4x58ic";
+      name = "klinkstatus-17.08.3.tar.xz";
     };
   };
   kmag = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmag-17.08.2.tar.xz";
-      sha256 = "16i4cysa77dmxvkhpvhja4v315nnj1i5m9pd8a62j32gkrq54cpr";
-      name = "kmag-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmag-17.08.3.tar.xz";
+      sha256 = "0dadzzrmd982y7apjk783wm5q302y03ydai74pzyqy0awnjdm09d";
+      name = "kmag-17.08.3.tar.xz";
     };
   };
   kmahjongg = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmahjongg-17.08.2.tar.xz";
-      sha256 = "06f0wrjnlqgsh4n5kf7by5calrg2p0chm0c5b6wf4k311wb1cy65";
-      name = "kmahjongg-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmahjongg-17.08.3.tar.xz";
+      sha256 = "09j2pmqc66zi851fsl4ijrcgq3y35arx9272p6z07bg0z9ja5vgb";
+      name = "kmahjongg-17.08.3.tar.xz";
     };
   };
   kmail = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmail-17.08.2.tar.xz";
-      sha256 = "0fxxys8fxal6f4grbnl5niwf80kg62zymlbsp3hk7iihis6zqq59";
-      name = "kmail-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmail-17.08.3.tar.xz";
+      sha256 = "1ibpq0alnk70ha1smfyw8gc91k5q4x1gw7zddwgzw1pjr4v1bqdc";
+      name = "kmail-17.08.3.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmail-account-wizard-17.08.2.tar.xz";
-      sha256 = "1qf78p18pfyl7axm447q8zcrji53h6mvahampkqgmsybp35c7fd7";
-      name = "kmail-account-wizard-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmail-account-wizard-17.08.3.tar.xz";
+      sha256 = "0mkw6skpf9kc2h34ww85g18cljln77n5dsg5cyfyqc3i52m1halk";
+      name = "kmail-account-wizard-17.08.3.tar.xz";
     };
   };
   kmailtransport = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmailtransport-17.08.2.tar.xz";
-      sha256 = "0gzvvszwaqpckig8293m734gbyzx5v8sl9k9n1hi1cnwblsnn7aj";
-      name = "kmailtransport-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmailtransport-17.08.3.tar.xz";
+      sha256 = "0cfyzvsn5x03i6kprqm7y6j6qsfys4yz2s3f4wb5igpdm25nclq1";
+      name = "kmailtransport-17.08.3.tar.xz";
     };
   };
   kmbox = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmbox-17.08.2.tar.xz";
-      sha256 = "01ip8j5yj09gzzgynjqnxxxyv5d69rnnvq8mgwnpm6cxyh7lc8pv";
-      name = "kmbox-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmbox-17.08.3.tar.xz";
+      sha256 = "0mf0005fs15vgmmikdsa44ig4hxrnysl13mrn168crk96h3sk8qi";
+      name = "kmbox-17.08.3.tar.xz";
     };
   };
   kmime = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmime-17.08.2.tar.xz";
-      sha256 = "1ai3czsl60rf0sqqbmvr34nz5q2dz7i5y818rrar52r7fdn93wba";
-      name = "kmime-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmime-17.08.3.tar.xz";
+      sha256 = "17ziw8g1wdys4iy2yqavqy7wj4kw617m80fg77zlf1cscswhg23d";
+      name = "kmime-17.08.3.tar.xz";
     };
   };
   kmines = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmines-17.08.2.tar.xz";
-      sha256 = "0k563bsd0yczcm4h5wvq2f5i029ah9wwv2f0qjwyrbzqxcl50xi0";
-      name = "kmines-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmines-17.08.3.tar.xz";
+      sha256 = "14b0klnlbxkvln3q9fliw6cijc2xmsfmvm6sfikdzzgj59jcylzp";
+      name = "kmines-17.08.3.tar.xz";
     };
   };
   kmix = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmix-17.08.2.tar.xz";
-      sha256 = "06rqnlrl2l91inllzn8jksg74sldjyghjg06vv49ly6jqyc04aqh";
-      name = "kmix-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmix-17.08.3.tar.xz";
+      sha256 = "0fd38banrbgpp8g5gz09w6wny8mdi9szvddl1rv7yx67zf112g67";
+      name = "kmix-17.08.3.tar.xz";
     };
   };
   kmousetool = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmousetool-17.08.2.tar.xz";
-      sha256 = "1y568g0s88h0i67j9x083nqj7nyfsn4vyb149j97fm7d4iifbm2s";
-      name = "kmousetool-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmousetool-17.08.3.tar.xz";
+      sha256 = "0y2zavs442wpz438p1kyzrqlv9qgvxd4l5gw1pmmx8lkvjjdi91v";
+      name = "kmousetool-17.08.3.tar.xz";
     };
   };
   kmouth = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmouth-17.08.2.tar.xz";
-      sha256 = "0qbbqb0wb3pzz7xv6jvghm2fmgxkvwmyiyjc9m1yzbmrdzqj1rig";
-      name = "kmouth-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmouth-17.08.3.tar.xz";
+      sha256 = "0gzc6apskfpvih7aap5mfv45q3pg70nfis1vh5ywidia36wbf26i";
+      name = "kmouth-17.08.3.tar.xz";
     };
   };
   kmplot = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kmplot-17.08.2.tar.xz";
-      sha256 = "1ccnlbgzvx2b1sdzrvzpmnnk4g8r7rvpczm1xjyk62r7mdbffp97";
-      name = "kmplot-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kmplot-17.08.3.tar.xz";
+      sha256 = "1ann38zzzd5pds889mc5vw8xw80qlpm9l9nmkczkqyhkfvwxd605";
+      name = "kmplot-17.08.3.tar.xz";
     };
   };
   knavalbattle = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/knavalbattle-17.08.2.tar.xz";
-      sha256 = "1b0s28ybl1p62issc3rvl41zhn94y0y9aflpqkjfg6592zjc304g";
-      name = "knavalbattle-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/knavalbattle-17.08.3.tar.xz";
+      sha256 = "1zj6pki0v3p4xg25ivl45mb877p5xh47d066442pahkf8l3wnsh5";
+      name = "knavalbattle-17.08.3.tar.xz";
     };
   };
   knetwalk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/knetwalk-17.08.2.tar.xz";
-      sha256 = "0b9zqa3xgwkcfrnyxd026vd47hpf9i7j5xmx1b756rqm9yr531r5";
-      name = "knetwalk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/knetwalk-17.08.3.tar.xz";
+      sha256 = "0i32f54z5hinafy1v5s1j8ahnbw30721lxa2mvh5qcbr21fan3mc";
+      name = "knetwalk-17.08.3.tar.xz";
     };
   };
   knotes = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/knotes-17.08.2.tar.xz";
-      sha256 = "02i25f43dwmlwx1yhhws0zvrvqf92zhw8868hbfxz0y1lq04navx";
-      name = "knotes-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/knotes-17.08.3.tar.xz";
+      sha256 = "0ly9gpji3nl3i53nzqd5z27li8qnc1asfv1d1kawchz077da02xy";
+      name = "knotes-17.08.3.tar.xz";
     };
   };
   kolf = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kolf-17.08.2.tar.xz";
-      sha256 = "1m0dn1v68y7vsranlv690hx3dyffzkjmnqzbvyaad72kldq0qw0l";
-      name = "kolf-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kolf-17.08.3.tar.xz";
+      sha256 = "1wc6x1hgkniwzb53bcph3alk0fxlb91s6j39blhync6713x8b4g0";
+      name = "kolf-17.08.3.tar.xz";
     };
   };
   kollision = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kollision-17.08.2.tar.xz";
-      sha256 = "01z6yfr882hh00bga3iwcyiwxzyigxc2ddd6r8a3s6h7cpi4ik1x";
-      name = "kollision-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kollision-17.08.3.tar.xz";
+      sha256 = "14ama8cfi4d7whgck0gywm7869gpargq1lrkq8ik4k914pharkzi";
+      name = "kollision-17.08.3.tar.xz";
     };
   };
   kolourpaint = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kolourpaint-17.08.2.tar.xz";
-      sha256 = "15bfzw03dh40m51fh1zwbrzqb5g2qjryznaaymjmzamgx08ldm4n";
-      name = "kolourpaint-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kolourpaint-17.08.3.tar.xz";
+      sha256 = "1y44q14f6brdmccnmf8143kjjqais8ps15z31dpx2935qzjxw8sc";
+      name = "kolourpaint-17.08.3.tar.xz";
     };
   };
   kompare = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kompare-17.08.2.tar.xz";
-      sha256 = "1l2rdv8sddhf2z0vnn591aarzq5nqbhi58cnnpdwb5px99kasnyv";
-      name = "kompare-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kompare-17.08.3.tar.xz";
+      sha256 = "0fi3s02rsaa3xl7j69lq2qvg9jn9hxdp44ns89q94s06rqkbjyr1";
+      name = "kompare-17.08.3.tar.xz";
     };
   };
   konqueror = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/konqueror-17.08.2.tar.xz";
-      sha256 = "1c0fpbjba9bq515v3vbzj80jclx8kcy9khzvgaxasdmd9d01yvid";
-      name = "konqueror-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/konqueror-17.08.3.tar.xz";
+      sha256 = "1b2hs0fp0a51y87dl8rnv47b8kzjylsps9nczgi8zsipg03z9ja7";
+      name = "konqueror-17.08.3.tar.xz";
     };
   };
   konquest = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/konquest-17.08.2.tar.xz";
-      sha256 = "15mmavbkndzzfa3zzsqxh53wi2489dqr8iw25iaj3pcbjzkn75rd";
-      name = "konquest-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/konquest-17.08.3.tar.xz";
+      sha256 = "1k5s9cvlsx3j2774i6p6xx2sfg75aafj9a4imvm7mzvn3gvmkm3q";
+      name = "konquest-17.08.3.tar.xz";
     };
   };
   konsole = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/konsole-17.08.2.tar.xz";
-      sha256 = "0a7ks2an76jwkapy9rjhf29q9h4z212yf9bvx5757lj5qn5pwxq2";
-      name = "konsole-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/konsole-17.08.3.tar.xz";
+      sha256 = "07v9nbikzpanpggglp07slkbn6h0cl2anz7735f9b0lg55fydv42";
+      name = "konsole-17.08.3.tar.xz";
     };
   };
   kontact = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kontact-17.08.2.tar.xz";
-      sha256 = "19hkppf2jwky73v73j4c2ppah7va4yrsv40ivw50k51s68s60b4a";
-      name = "kontact-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kontact-17.08.3.tar.xz";
+      sha256 = "1hj6vgvn73bzf43ckk4cm24m1n0a4c9c6p14q95hbfbcp5bdra1i";
+      name = "kontact-17.08.3.tar.xz";
     };
   };
   kontactinterface = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kontactinterface-17.08.2.tar.xz";
-      sha256 = "1gws8vl7s8jyqqbb37yw6gn85sqpfra8jzmin53j4wj4s8rdir5y";
-      name = "kontactinterface-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kontactinterface-17.08.3.tar.xz";
+      sha256 = "1ncy0fz0jyklckimm9jjfv2j88aibk49ismz5z6xlasn44vn7l9c";
+      name = "kontactinterface-17.08.3.tar.xz";
     };
   };
   kopete = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kopete-17.08.2.tar.xz";
-      sha256 = "01km2qsf12z8sbsbg8d4ng9izaphlsfqhr29dqryf1kqrwcv6amb";
-      name = "kopete-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kopete-17.08.3.tar.xz";
+      sha256 = "1v5gmh521si3zbxgcm9m4rcp0csqy52xgvpjpb8j7iq9m0fcqv7q";
+      name = "kopete-17.08.3.tar.xz";
     };
   };
   korganizer = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/korganizer-17.08.2.tar.xz";
-      sha256 = "1anmc4bfd8pdf22vprw3x82fi2f19wh7xy5xwf144kqhwbyqk7ch";
-      name = "korganizer-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/korganizer-17.08.3.tar.xz";
+      sha256 = "1nsj03h1r5mnz2dvdmydvqz2fspgw2ybs5z05gg0f903sq1gz80l";
+      name = "korganizer-17.08.3.tar.xz";
     };
   };
   kpat = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kpat-17.08.2.tar.xz";
-      sha256 = "09ck09ywhl2ywlv90ipgxs45xiwcc3sxvfmgviqxvky513kkx7mn";
-      name = "kpat-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kpat-17.08.3.tar.xz";
+      sha256 = "0l5s5rrn67lbf8hjqyyxvxij935pb1fd9x9dlskxyc2w7n6acmn2";
+      name = "kpat-17.08.3.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kpimtextedit-17.08.2.tar.xz";
-      sha256 = "15w338kwdrkag08zyg8dzkwfg25zh67bbwsfxa6ra40hdj1azz8p";
-      name = "kpimtextedit-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kpimtextedit-17.08.3.tar.xz";
+      sha256 = "1xyfzvmsfikx2xnhgwx9wkdhvfq72f3mz67hlw2jsbm3ir889ysb";
+      name = "kpimtextedit-17.08.3.tar.xz";
     };
   };
   kppp = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kppp-17.08.2.tar.xz";
-      sha256 = "016rgayrxccmvn7pw40x12dv3qi781m2rbcbz8lkprdglzzavfrz";
-      name = "kppp-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kppp-17.08.3.tar.xz";
+      sha256 = "00y19x306r3pnax1b2cv8bndd6vq1qp30r1hrgw8npy5mm4mn8jw";
+      name = "kppp-17.08.3.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kqtquickcharts-17.08.2.tar.xz";
-      sha256 = "186rqlwjpa43z9qi8m2xkyc739plq7cmvn6jkzgl4k21pkfbgx9f";
-      name = "kqtquickcharts-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kqtquickcharts-17.08.3.tar.xz";
+      sha256 = "0w8hlnhdgqrmad4ii07f9hsyx6vlaqnvlc54prnah1bqzymvc2ms";
+      name = "kqtquickcharts-17.08.3.tar.xz";
     };
   };
   krdc = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/krdc-17.08.2.tar.xz";
-      sha256 = "1yv8z3hhhwrcy58lkaifnqkq38p9gs9sc6dhd3i6fpn1bci1j72a";
-      name = "krdc-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/krdc-17.08.3.tar.xz";
+      sha256 = "13rmn1p495dzx49d1y22na25vrpzk9mcc2axg412pv038iphf8id";
+      name = "krdc-17.08.3.tar.xz";
     };
   };
   kremotecontrol = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kremotecontrol-17.08.2.tar.xz";
-      sha256 = "0f31zbf7yc59jvdm7ivb0g7wwh5mmdk26kyjqw8dg46hg29k1p79";
-      name = "kremotecontrol-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kremotecontrol-17.08.3.tar.xz";
+      sha256 = "1p23q7bvppv8fabvpwi793zplb4kry8njczma7c4nya4mkdk9370";
+      name = "kremotecontrol-17.08.3.tar.xz";
     };
   };
   kreversi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kreversi-17.08.2.tar.xz";
-      sha256 = "1zrhaxnkjirkwjmbqjpagx6jijqdvb8khfhv7pwxij2q5ia9k7d8";
-      name = "kreversi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kreversi-17.08.3.tar.xz";
+      sha256 = "0ma0y1n38hw5rawzazlaqfa4vsawgvaq8j2pa5n7z23nwckh19wd";
+      name = "kreversi-17.08.3.tar.xz";
     };
   };
   krfb = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/krfb-17.08.2.tar.xz";
-      sha256 = "1554ziphhwck62cyfq60nwiivxb9vvc7l03iz5ncwj1apgmrj9m8";
-      name = "krfb-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/krfb-17.08.3.tar.xz";
+      sha256 = "1k7rziw0l0bdjxi5i92w1zsjbakzbklc95dyn2jsnm36jljjqpv1";
+      name = "krfb-17.08.3.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kross-interpreters-17.08.2.tar.xz";
-      sha256 = "0g5p25s1r1i60dlgsh9kwpq851cxhmprj6z00b91z6hj46v2zzx8";
-      name = "kross-interpreters-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kross-interpreters-17.08.3.tar.xz";
+      sha256 = "1pqlm14xr9p18dfh8pczg8fjskpvzxh5s5n7nxj9q31yz6kbxzrb";
+      name = "kross-interpreters-17.08.3.tar.xz";
     };
   };
   kruler = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kruler-17.08.2.tar.xz";
-      sha256 = "0c1sdb3nihpi3p82s49g9k86ivnr499b3jdzrqh6hfcr6dbhi8x6";
-      name = "kruler-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kruler-17.08.3.tar.xz";
+      sha256 = "1qizjvysfnh5x3fa8hav3y9pyaiq8hpwi1grw9dd921cbb16cww4";
+      name = "kruler-17.08.3.tar.xz";
     };
   };
   ksaneplugin = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksaneplugin-17.08.2.tar.xz";
-      sha256 = "0zp898jb1vc5zliidhn5v4lqlqmmpn33fxarm5br9ks4zpqzam0y";
-      name = "ksaneplugin-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksaneplugin-17.08.3.tar.xz";
+      sha256 = "0y7f269wv0alcvx906nill92nzlld5b1sg6q3xki89b6b9fgliig";
+      name = "ksaneplugin-17.08.3.tar.xz";
     };
   };
   kscd = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kscd-17.08.2.tar.xz";
-      sha256 = "1p79dwp0gwdffhz5dhdpcyc8hrzs0ks8kxzhrrxksazc25wh3l8y";
-      name = "kscd-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kscd-17.08.3.tar.xz";
+      sha256 = "08r9zhp7d7xf8iyi56hvlm5vyjqrjpj9dc8ynda0n7hyngxrbvm0";
+      name = "kscd-17.08.3.tar.xz";
     };
   };
   kshisen = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kshisen-17.08.2.tar.xz";
-      sha256 = "1kbyhxc5kp7s3if6lb39wjx1yxrwzkavf5vrlm0xynwzr560n6ar";
-      name = "kshisen-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kshisen-17.08.3.tar.xz";
+      sha256 = "18nwnxn7i0p2b78cxv8ppsl4lrzdm4ck6hqqdf738npli271shq0";
+      name = "kshisen-17.08.3.tar.xz";
     };
   };
   ksirk = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksirk-17.08.2.tar.xz";
-      sha256 = "0q19yvghp6fgdpjgs9qc3rxqm4ahf5h2dbnw32v3c1hv095dfvi0";
-      name = "ksirk-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksirk-17.08.3.tar.xz";
+      sha256 = "1601fh93jcy7x622hpvdrb9ddb262n9ivakxli054cz2bq3dbpim";
+      name = "ksirk-17.08.3.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksnakeduel-17.08.2.tar.xz";
-      sha256 = "1gbsf3fmkpl438wq7xpvmyanm6p7knnyxvbvbd0my288xb4l3xf5";
-      name = "ksnakeduel-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksnakeduel-17.08.3.tar.xz";
+      sha256 = "1a7xki783799ala0zx1jngvhsky994sk32xyza2lfir5ym1w0pkm";
+      name = "ksnakeduel-17.08.3.tar.xz";
     };
   };
   kspaceduel = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kspaceduel-17.08.2.tar.xz";
-      sha256 = "13pbg1pwl25qlyb9kha08gnpbx6njclld8zlasvpym2c4db5cxx2";
-      name = "kspaceduel-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kspaceduel-17.08.3.tar.xz";
+      sha256 = "1wskg788mc51dh3hv0d7hrqyy14gnzzw2sqhc0pd65jj8hra7kh2";
+      name = "kspaceduel-17.08.3.tar.xz";
     };
   };
   ksquares = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksquares-17.08.2.tar.xz";
-      sha256 = "1l2pgm3rj3cl7jgc1q7rjbv3kmi6zm4jh29r1q7zhfsiwin0sfz5";
-      name = "ksquares-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksquares-17.08.3.tar.xz";
+      sha256 = "04bc3ppiai39v8dq02r7nzr4nvpzjj90glg6qssxqyxwrz18kk20";
+      name = "ksquares-17.08.3.tar.xz";
     };
   };
   kstars = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kstars-17.08.2.tar.xz";
-      sha256 = "1l1bjqwhvzw5czlfjg4zqk48bva9xlrn53grlbl2yywzvmn5jhgy";
-      name = "kstars-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kstars-17.08.3.tar.xz";
+      sha256 = "0i165snb4wnw2kzbhcawgwwqppgq5fmw23rqa4q2k3alaz9smcdn";
+      name = "kstars-17.08.3.tar.xz";
     };
   };
   ksudoku = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksudoku-17.08.2.tar.xz";
-      sha256 = "0hb4901gx81ra8mcrcsqbdhjqxfd1s5sxal4xhg72yd80qsg1da1";
-      name = "ksudoku-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksudoku-17.08.3.tar.xz";
+      sha256 = "1dmqss272z7s7vbh71zg7s5drn66a2yyrv53f34yk3d93mhk8dq2";
+      name = "ksudoku-17.08.3.tar.xz";
     };
   };
   ksystemlog = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ksystemlog-17.08.2.tar.xz";
-      sha256 = "16fiprkbkpnnc17qkgsd4w8givk6ny3kflb8pc87f2zs2vw6dfad";
-      name = "ksystemlog-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ksystemlog-17.08.3.tar.xz";
+      sha256 = "0smhbdpj2xf9q8l8cjhk4x80qq6apn6mmf7dna9hznp6nd6jrsgv";
+      name = "ksystemlog-17.08.3.tar.xz";
     };
   };
   kteatime = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kteatime-17.08.2.tar.xz";
-      sha256 = "1cxxcaqzpjp6n8afrg1rw61grvmmla36r979761p3w0hwpgdrln3";
-      name = "kteatime-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kteatime-17.08.3.tar.xz";
+      sha256 = "0pp08b2rjz329kdaqq5a490r353n346ah0ag6wfxmpchqy11lr3r";
+      name = "kteatime-17.08.3.tar.xz";
     };
   };
   ktimer = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktimer-17.08.2.tar.xz";
-      sha256 = "0vi9lrjazw8vq811qgcd7wyfkd2n60drszii8gx7w9jq8f0hkvfp";
-      name = "ktimer-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktimer-17.08.3.tar.xz";
+      sha256 = "15k1rfih9k7zpcsdyiwl60jmp1w1svwb8c6cykjzqpc9acyfpba5";
+      name = "ktimer-17.08.3.tar.xz";
     };
   };
   ktnef = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktnef-17.08.2.tar.xz";
-      sha256 = "012c1xsqj1ilq7w0shh22nmvkh1l56sn3ycg6xsigchk203im17d";
-      name = "ktnef-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktnef-17.08.3.tar.xz";
+      sha256 = "0fh0ybb3nijhxhkwcmcygw413blkmra83az1jhkmlpp6q5459jin";
+      name = "ktnef-17.08.3.tar.xz";
     };
   };
   ktouch = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktouch-17.08.2.tar.xz";
-      sha256 = "0zrqmhag522ri8d56hlrrdmgfh6ywswahs7mss61dbyig5bpfy4g";
-      name = "ktouch-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktouch-17.08.3.tar.xz";
+      sha256 = "0z21wb82m3sds4sjkkadb48zxcfj1qbab07i3cs3g3a730zdj5ld";
+      name = "ktouch-17.08.3.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-accounts-kcm-17.08.2.tar.xz";
-      sha256 = "0nkji06d23y7qa505r3971r83w8pnf1jrz5l3k9di1s0x93cd2lm";
-      name = "ktp-accounts-kcm-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-accounts-kcm-17.08.3.tar.xz";
+      sha256 = "17h75xkavyl2920j57nm6zp81l70ksyjndrrrqxv8clig1bqfc89";
+      name = "ktp-accounts-kcm-17.08.3.tar.xz";
     };
   };
   ktp-approver = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-approver-17.08.2.tar.xz";
-      sha256 = "07mismz8srzwy7bkfh1gqzrxbj40xavnahhf8dhbskqn4sw8j50q";
-      name = "ktp-approver-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-approver-17.08.3.tar.xz";
+      sha256 = "0dvwwpy50ixylacrxnfh4aqpsbc4nfsqkwr358917w5mambfji42";
+      name = "ktp-approver-17.08.3.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-auth-handler-17.08.2.tar.xz";
-      sha256 = "0ncbmvld2v6wz9zknrj699pixxjlk7kk22xj9q0q6ay3cdiivcf2";
-      name = "ktp-auth-handler-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-auth-handler-17.08.3.tar.xz";
+      sha256 = "0pm0bvivwlaq083sql74qq5wrlm7wix1k9i4cr3fck73am9h526b";
+      name = "ktp-auth-handler-17.08.3.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-call-ui-17.08.2.tar.xz";
-      sha256 = "12k5qar1v0faqqsmzvqb8932hndk8kzhc5dkib1kccq7g068br2v";
-      name = "ktp-call-ui-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-call-ui-17.08.3.tar.xz";
+      sha256 = "1kwprh9g97hraywjcv2ppddaxh7cw6gsy4zs8mjvh0zpnn3cy7xm";
+      name = "ktp-call-ui-17.08.3.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-common-internals-17.08.2.tar.xz";
-      sha256 = "1423sd43xyjzs0fbpvs6nsd1rgfd8ffgmpzbyal1s2f3rb4hfk8h";
-      name = "ktp-common-internals-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-common-internals-17.08.3.tar.xz";
+      sha256 = "10r5flyy4vph1x39dp2mskqksnf5h0qvskl31ln65vz9m8zrhq3w";
+      name = "ktp-common-internals-17.08.3.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-contact-list-17.08.2.tar.xz";
-      sha256 = "1g07v4am7m3qyq2b8bidxdgz2iwilzsq5nigzxag44nx3kc5n269";
-      name = "ktp-contact-list-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-contact-list-17.08.3.tar.xz";
+      sha256 = "04j2swlqwzppxsbqnwyrz60lgi9l8d7x8hf4xmmhrv1al6vzmb5q";
+      name = "ktp-contact-list-17.08.3.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-contact-runner-17.08.2.tar.xz";
-      sha256 = "145mbfpbzsrpqpk260jq44yiawj02fw27rr70b8j8az6jffjd1i2";
-      name = "ktp-contact-runner-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-contact-runner-17.08.3.tar.xz";
+      sha256 = "1sh0arsy3z413ng0b89sc6a4rh2rnh50k2mhkrdzcvfbwlf74bhw";
+      name = "ktp-contact-runner-17.08.3.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-desktop-applets-17.08.2.tar.xz";
-      sha256 = "0kj2k78pcyswykqlh0clvh475f1c62910bxhnk03533fxrgdib3v";
-      name = "ktp-desktop-applets-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-desktop-applets-17.08.3.tar.xz";
+      sha256 = "03m834rh9v6ash8vm1cs2jpyxma6jaag61h5a51s3ykp0rgv984c";
+      name = "ktp-desktop-applets-17.08.3.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-filetransfer-handler-17.08.2.tar.xz";
-      sha256 = "10v0j46fdbmgciznwrxvb6wn037535w4sinvhn7r2myhf7vsvpah";
-      name = "ktp-filetransfer-handler-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-filetransfer-handler-17.08.3.tar.xz";
+      sha256 = "0vpl977p9lv58p04v6f9v0g4fda7xkhdggf3n4sjnwhis3n0nnx6";
+      name = "ktp-filetransfer-handler-17.08.3.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-kded-module-17.08.2.tar.xz";
-      sha256 = "03p75jdh0q3709rcc5m2iv75rjphjsbgr40kaphakv57xk5wdhqv";
-      name = "ktp-kded-module-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-kded-module-17.08.3.tar.xz";
+      sha256 = "0mzzbi50ad2z11wi77957fhmwmqnqhfwjll4s7bj4fq6i3kpncmb";
+      name = "ktp-kded-module-17.08.3.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-send-file-17.08.2.tar.xz";
-      sha256 = "15pyjxhcg7hl0p3bq11w3mrn10i3q0man6rqp7w6vqlq19bjndl3";
-      name = "ktp-send-file-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-send-file-17.08.3.tar.xz";
+      sha256 = "1al9w5n0w6i3x0izylx2jviakj3j19izlys9j7phc2gnm99g8mfa";
+      name = "ktp-send-file-17.08.3.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktp-text-ui-17.08.2.tar.xz";
-      sha256 = "1my2k34adf95alppq4n69apin72bnl8n84mj7b61pndjiixh4q7b";
-      name = "ktp-text-ui-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktp-text-ui-17.08.3.tar.xz";
+      sha256 = "1ib9hskw3qdrpnb0caj12wqkzg0vh2i9wlx582zchn4k4hqkwsxw";
+      name = "ktp-text-ui-17.08.3.tar.xz";
     };
   };
   ktuberling = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/ktuberling-17.08.2.tar.xz";
-      sha256 = "02vwy4zbzj80a9233107xgqa52r3pi4hgnvi6cpbdq9cmvcxw7fq";
-      name = "ktuberling-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/ktuberling-17.08.3.tar.xz";
+      sha256 = "1jvyg09c5458m066sd0x6p2z41rpgbdvkgmw1f6wiybqwxg82h43";
+      name = "ktuberling-17.08.3.tar.xz";
     };
   };
   kturtle = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kturtle-17.08.2.tar.xz";
-      sha256 = "0vx7im20yk1172cb5g7z7mkhbsbx78ad9azs5d23rsv9fpzwikc2";
-      name = "kturtle-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kturtle-17.08.3.tar.xz";
+      sha256 = "1ral1y1s2jsc8zm1bwiliblywlpsb7q79cjqafz31r6cb72rkcs4";
+      name = "kturtle-17.08.3.tar.xz";
     };
   };
   kubrick = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kubrick-17.08.2.tar.xz";
-      sha256 = "0f9smvasgnjswx6jvhw4b7q58k47y1mv48vzygdx61zz1jyxjr8n";
-      name = "kubrick-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kubrick-17.08.3.tar.xz";
+      sha256 = "02hzlkqrb55dc45zgqx3r58r7syb3kr2dfwws3s96j5i4q1bp5p8";
+      name = "kubrick-17.08.3.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kwalletmanager-17.08.2.tar.xz";
-      sha256 = "1a2q58wjb816fb0wfr4d7i790jxxwbfw9fpk1g8lkfk3kbvdgsnj";
-      name = "kwalletmanager-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kwalletmanager-17.08.3.tar.xz";
+      sha256 = "1ggrswys6ip3lxj6qjy32i36rlmzn2cxddjildlb2b2hk6c3k36r";
+      name = "kwalletmanager-17.08.3.tar.xz";
     };
   };
   kwave = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kwave-17.08.2.tar.xz";
-      sha256 = "1szn09swm8072x2mhy9q1szjm32pgg8agga1r2chf3jxc5iah2h3";
-      name = "kwave-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kwave-17.08.3.tar.xz";
+      sha256 = "0gxmmz5ry6gjfrxwksrxvqyff8f3p807q5s4rcpfh975f10ixqqi";
+      name = "kwave-17.08.3.tar.xz";
     };
   };
   kwordquiz = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/kwordquiz-17.08.2.tar.xz";
-      sha256 = "0i7jl7rb4bxkifvpf6dsscbvwsay9a5jvvbkkajcwfr1v5r2w969";
-      name = "kwordquiz-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/kwordquiz-17.08.3.tar.xz";
+      sha256 = "0bzfil8pml6jmc0zgszxybyxvkdgzzq37l97z2qvhmjw8pfk0zsr";
+      name = "kwordquiz-17.08.3.tar.xz";
     };
   };
   libgravatar = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libgravatar-17.08.2.tar.xz";
-      sha256 = "0zsxijykxxa4lg939wzv0vxh8jr6smmdd0zip8bimvdc4x2k6dv1";
-      name = "libgravatar-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libgravatar-17.08.3.tar.xz";
+      sha256 = "0xx9xik5xcg9gs2hjf0z24v7bqqf5qk8x0743qlspyc35i8jq7hx";
+      name = "libgravatar-17.08.3.tar.xz";
     };
   };
   libkcddb = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkcddb-17.08.2.tar.xz";
-      sha256 = "0hlk2302cnpk896fmaq7p5ph7baxi3dz673qpy8f9hlcbj5k4j35";
-      name = "libkcddb-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkcddb-17.08.3.tar.xz";
+      sha256 = "0yhs9acv87i8635dw79hpsiywgxcbnaa4vx0l95v50r3v2pknx7h";
+      name = "libkcddb-17.08.3.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkcompactdisc-17.08.2.tar.xz";
-      sha256 = "0fimkf94xd7v2cv2ixs38x4bpsrrfk4n36i7qbpakrvnw60q0rk4";
-      name = "libkcompactdisc-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkcompactdisc-17.08.3.tar.xz";
+      sha256 = "0r0w7qwi1pqcs9fv5rnpf7d2zjvaqd3yj2x12z2vc81qz4vrdr19";
+      name = "libkcompactdisc-17.08.3.tar.xz";
     };
   };
   libkdcraw = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkdcraw-17.08.2.tar.xz";
-      sha256 = "140wq3h13gz3sv4d67i1pnrlzghy22zxf7ads0wia0iq85s7247m";
-      name = "libkdcraw-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkdcraw-17.08.3.tar.xz";
+      sha256 = "0hnbphkdmz3yd0callcwk2bqnkr2i9ljck63rz6yn4adnfdclkad";
+      name = "libkdcraw-17.08.3.tar.xz";
     };
   };
   libkdegames = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkdegames-17.08.2.tar.xz";
-      sha256 = "1131q3i7a4xz5rmcp820hjqp9bmv2wdbq6afp01572lbn9dryvir";
-      name = "libkdegames-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkdegames-17.08.3.tar.xz";
+      sha256 = "1sc6y01z0alxdgrm3rlki6n5a3gblrim7cbxj9xbsghy6s8s3pn0";
+      name = "libkdegames-17.08.3.tar.xz";
     };
   };
   libkdepim = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkdepim-17.08.2.tar.xz";
-      sha256 = "04n4gj2rfafkb1k2c9yq9zshmy70ag415gmc24y7js82s20jh7y8";
-      name = "libkdepim-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkdepim-17.08.3.tar.xz";
+      sha256 = "19njszdhca7lk6cmkj4nnvj8zk7nakb9gq8bg34dqhhiq3nc6si5";
+      name = "libkdepim-17.08.3.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkeduvocdocument-17.08.2.tar.xz";
-      sha256 = "0scj7l554zqxax4i2lg8qbw11ansrl2hp422b8348lzmcdcndsyp";
-      name = "libkeduvocdocument-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkeduvocdocument-17.08.3.tar.xz";
+      sha256 = "0q978wn4brcszlf47iqnc93fqgcsvfcw2292n2hapf0cv8j8vzbm";
+      name = "libkeduvocdocument-17.08.3.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkexiv2-17.08.2.tar.xz";
-      sha256 = "0251w8y36d7k9wnm52ycbz4yr0310bkr7msnfs6828npfzynmy6i";
-      name = "libkexiv2-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkexiv2-17.08.3.tar.xz";
+      sha256 = "0j906k63j30sajb70kqglhz9lhai98bh9x2bcwma711b2f30q2r2";
+      name = "libkexiv2-17.08.3.tar.xz";
     };
   };
   libkface = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkface-17.08.2.tar.xz";
-      sha256 = "1x9vg4dadgcxawprqxzv6glnl9b2b5qxvq7rvnr2vi4a5p0j3kkf";
-      name = "libkface-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkface-17.08.3.tar.xz";
+      sha256 = "0im9k72rxpk17m8ckl06rvylsxwjhgh3yxji1visvxljwkdscbmx";
+      name = "libkface-17.08.3.tar.xz";
     };
   };
   libkgapi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkgapi-17.08.2.tar.xz";
-      sha256 = "1rpixzydg9421gblywyj8798d786yw9qfm7dnkn7dkzbm44pfrl4";
-      name = "libkgapi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkgapi-17.08.3.tar.xz";
+      sha256 = "1yw00c16g2h59x5wzaaicv8b9dvdhbp0mqv49m8krnw07awh7isz";
+      name = "libkgapi-17.08.3.tar.xz";
     };
   };
   libkgeomap = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkgeomap-17.08.2.tar.xz";
-      sha256 = "1s0bhv4f97241k98ss1laki04z7gcx47apps06gl0px3xgmzfyk7";
-      name = "libkgeomap-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkgeomap-17.08.3.tar.xz";
+      sha256 = "0k0ndgwwm78z8hybyi0clfpkvmrpaj9b3xyda57c410m73fbdr0m";
+      name = "libkgeomap-17.08.3.tar.xz";
     };
   };
   libkipi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkipi-17.08.2.tar.xz";
-      sha256 = "1hgmiazsy80hxfgc0y01wg1nzz33q8l0iw6g1sl8cxkgb06hkw93";
-      name = "libkipi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkipi-17.08.3.tar.xz";
+      sha256 = "0c0bhw0wpm6y21wj15cs73150dh0vxddl4lypj3xjpknxspiv32x";
+      name = "libkipi-17.08.3.tar.xz";
     };
   };
   libkleo = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkleo-17.08.2.tar.xz";
-      sha256 = "0qk4mf2sgji2pc3jjd0bxan7d40f7qkg9c3sgbrxvcy3jg3vdly5";
-      name = "libkleo-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkleo-17.08.3.tar.xz";
+      sha256 = "1nyf7c1q7dngk28852lkhz3h1cvi5xy4ydshkm376h32ps905yb7";
+      name = "libkleo-17.08.3.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkmahjongg-17.08.2.tar.xz";
-      sha256 = "1jibrvwy0147lwx09n19k1nj2vnssqwyc3slx6b0z3l23apa7vdw";
-      name = "libkmahjongg-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkmahjongg-17.08.3.tar.xz";
+      sha256 = "1w7fzvp44dl74m5pl206mrwxpj3fh4fd0fwfinxps616jx1q76fd";
+      name = "libkmahjongg-17.08.3.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libkomparediff2-17.08.2.tar.xz";
-      sha256 = "0xc00yh2v7dhnsr70ndiql6rid8yjqdh968qbmpc5jlhhk00ws80";
-      name = "libkomparediff2-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libkomparediff2-17.08.3.tar.xz";
+      sha256 = "01bd04av3jnsc2kxirfi4d8k2baaskdk2kasmbih1gml2mw9sbff";
+      name = "libkomparediff2-17.08.3.tar.xz";
     };
   };
   libksane = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libksane-17.08.2.tar.xz";
-      sha256 = "0ilysa21wadnv4kcyi4g268l8mzyab7m31wq8plc1hxbi1wjb72l";
-      name = "libksane-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libksane-17.08.3.tar.xz";
+      sha256 = "1skmqiw3j8jsdaj2haridslkx27wf55swjkzgjk4cxsk96j7y4ib";
+      name = "libksane-17.08.3.tar.xz";
     };
   };
   libksieve = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/libksieve-17.08.2.tar.xz";
-      sha256 = "0ypa7inmndq9k08gbcliwvx5x2q7z9dwx236wvq0zww0sjgnbdyx";
-      name = "libksieve-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/libksieve-17.08.3.tar.xz";
+      sha256 = "1nphwghis0mmmb92nr4f5d364nd5jyi1has9dc1hx6qz8p0wphwg";
+      name = "libksieve-17.08.3.tar.xz";
     };
   };
   lokalize = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/lokalize-17.08.2.tar.xz";
-      sha256 = "024awg6xhncgzvg88n57waxcw9i5k1cmp3f16l4ic93wrk8ga8c9";
-      name = "lokalize-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/lokalize-17.08.3.tar.xz";
+      sha256 = "0d4ym1vif1ggdlbs2k3ralc6lsm81xnlfp3z3mlkvg0vv77sfbra";
+      name = "lokalize-17.08.3.tar.xz";
     };
   };
   lskat = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/lskat-17.08.2.tar.xz";
-      sha256 = "1lc99vik1bi474wwjr9pkfd9xhxs2rw6rcb72a3bq4ks83m3kmf0";
-      name = "lskat-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/lskat-17.08.3.tar.xz";
+      sha256 = "07vhmk03z2jw6mlfv5mdhzafcqa06skzm6ssk70y3whkwkck385b";
+      name = "lskat-17.08.3.tar.xz";
     };
   };
   mailcommon = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/mailcommon-17.08.2.tar.xz";
-      sha256 = "1g9dr7ilw65zpjvr12hkambk691zynv9xgg9kcya1krmh50hdi53";
-      name = "mailcommon-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/mailcommon-17.08.3.tar.xz";
+      sha256 = "1zgy8sjng40w8m0b8fdy62p9sng7nld84py1k8zjw8mzhqqzqxs5";
+      name = "mailcommon-17.08.3.tar.xz";
     };
   };
   mailimporter = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/mailimporter-17.08.2.tar.xz";
-      sha256 = "1xy07wlvvg5rs9534llsd6amaxk2sylx8lfzr22s17fcpr0rl71s";
-      name = "mailimporter-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/mailimporter-17.08.3.tar.xz";
+      sha256 = "0h3wsbca2lhw1zjv2l1q6fhdwnx9kznyiykcn7jgzsh6f7grzqa8";
+      name = "mailimporter-17.08.3.tar.xz";
     };
   };
   marble = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/marble-17.08.2.tar.xz";
-      sha256 = "1yvhmmfgflsknlx0ffpj82clkd4py6kalf9dcf04f3lfw0k559fm";
-      name = "marble-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/marble-17.08.3.tar.xz";
+      sha256 = "0qmzy9b1gd40xzw4i978315dxf1ay1937wplb9nc670gmlrqnzy2";
+      name = "marble-17.08.3.tar.xz";
     };
   };
   mbox-importer = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/mbox-importer-17.08.2.tar.xz";
-      sha256 = "1g8zvg4xxpnic1qf020zcyy6bijz4a094xzdxyx64lq7wp1bi269";
-      name = "mbox-importer-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/mbox-importer-17.08.3.tar.xz";
+      sha256 = "1nlzjvzwp4jalqbql39q9lszfxg9cba5bcbi4wgiv580pyq38h28";
+      name = "mbox-importer-17.08.3.tar.xz";
     };
   };
   messagelib = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/messagelib-17.08.2.tar.xz";
-      sha256 = "0wb371cb7glwvwhmk76r5ziq821b87d8cq9fy4pgxlj1wvsny2km";
-      name = "messagelib-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/messagelib-17.08.3.tar.xz";
+      sha256 = "1nxi79dyavjvgn83bjjrdwg0ry298ib126dxyl7inx7qgc4nhddn";
+      name = "messagelib-17.08.3.tar.xz";
     };
   };
   minuet = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/minuet-17.08.2.tar.xz";
-      sha256 = "1x9h3k8dpn40119s1vxpnkj78glx0hajfg9wh7jnm70phasn1jci";
-      name = "minuet-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/minuet-17.08.3.tar.xz";
+      sha256 = "1jg47mb5wnpw60is5zmdrqhjwsq6bnd5vw0pfiiw1arws50rv2h6";
+      name = "minuet-17.08.3.tar.xz";
     };
   };
   okteta = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/okteta-17.08.2.tar.xz";
-      sha256 = "1f1gpyyd1xcdii34hjhflqaxfnk3clnin2ihb6fpkbz5fz2020bq";
-      name = "okteta-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/okteta-17.08.3.tar.xz";
+      sha256 = "1zs0g5mnlj2fd0wipxgajnvbl5s24a37v6zdkixck5fmvlj6g14v";
+      name = "okteta-17.08.3.tar.xz";
     };
   };
   okular = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/okular-17.08.2.tar.xz";
-      sha256 = "0mkyqg5n870zc2ryxgwyrf9n57gn5jfj9wvlwc405h5q8zf5fvy5";
-      name = "okular-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/okular-17.08.3.tar.xz";
+      sha256 = "1zalj2v9fgxc50b339i3j4n3gpf87pjnnqbgvkmd041apsv6jbnk";
+      name = "okular-17.08.3.tar.xz";
     };
   };
   palapeli = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/palapeli-17.08.2.tar.xz";
-      sha256 = "1smp7an5b059hp5d8bjwq65d11zkfbfcr1kkapbljamg1ydd4y21";
-      name = "palapeli-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/palapeli-17.08.3.tar.xz";
+      sha256 = "1i689gycqlpi83wfy9l2dqzdypaizdx7cx069fbm4akv8r4xfjfz";
+      name = "palapeli-17.08.3.tar.xz";
     };
   };
   parley = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/parley-17.08.2.tar.xz";
-      sha256 = "15m4vsmk9s4dh5rv7x2vdcy8kbi334nms79aj8yvx01nlipv7m79";
-      name = "parley-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/parley-17.08.3.tar.xz";
+      sha256 = "0crrf7k8p9rz72q4zfbyxxfza5dm0z4nhhc4jqafra8vvbjyja2j";
+      name = "parley-17.08.3.tar.xz";
     };
   };
   picmi = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/picmi-17.08.2.tar.xz";
-      sha256 = "01fqrd9za748m6gxbq3i3yvvmz2qkf3kln14wwl69hc29b6ikk0k";
-      name = "picmi-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/picmi-17.08.3.tar.xz";
+      sha256 = "0zj3ang96rwzpjr3y8lig1dhqxd2ipcs3q873plra0lxmlhnzq6b";
+      name = "picmi-17.08.3.tar.xz";
     };
   };
   pimcommon = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/pimcommon-17.08.2.tar.xz";
-      sha256 = "01jh4c55yk4wmi3i7f81hgs0bgqxpm8fccvg51z2k05swdm7x10b";
-      name = "pimcommon-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/pimcommon-17.08.3.tar.xz";
+      sha256 = "0d1avdhm78kfjvl8sybjqsmp7k1wl961bqlzgbxk9wq6411p9r8r";
+      name = "pimcommon-17.08.3.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/pim-data-exporter-17.08.2.tar.xz";
-      sha256 = "1xnv07lvhbb12qp0jcrd39l54gsgnifdn1ibzxh7fnbdrv3iqxqv";
-      name = "pim-data-exporter-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/pim-data-exporter-17.08.3.tar.xz";
+      sha256 = "0afn6rjz7vmz9q16a487ssns6nj7sbqbz4ydbhh1i3c8xhlnxg1m";
+      name = "pim-data-exporter-17.08.3.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/pim-sieve-editor-17.08.2.tar.xz";
-      sha256 = "0fnm055sx18ripf5vhpiqi628vkvvgyhaw4xw7hz6hbmv8f3qsma";
-      name = "pim-sieve-editor-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/pim-sieve-editor-17.08.3.tar.xz";
+      sha256 = "0fw976hdrvw68025bs1bff47d4cs95ws7p4viacmz4na9m0cag7n";
+      name = "pim-sieve-editor-17.08.3.tar.xz";
     };
   };
   poxml = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/poxml-17.08.2.tar.xz";
-      sha256 = "1hkw1m3w5v12c8vm9wdksrb9q92lki3m97949h91zmdr7lc3s3sd";
-      name = "poxml-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/poxml-17.08.3.tar.xz";
+      sha256 = "0vgh77rdqp8pq5k20794fl8m12azx6r2pkl0rijmwar2ln5k0k25";
+      name = "poxml-17.08.3.tar.xz";
     };
   };
   print-manager = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/print-manager-17.08.2.tar.xz";
-      sha256 = "1gcr265bzj3knhqflyj12zza3cd94vgny8bxqqk7xbs2mii0pjsd";
-      name = "print-manager-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/print-manager-17.08.3.tar.xz";
+      sha256 = "0ncda47pk225hn45rv1wwibn0s974mm4s5fpi54hyanba6ganll5";
+      name = "print-manager-17.08.3.tar.xz";
     };
   };
   rocs = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/rocs-17.08.2.tar.xz";
-      sha256 = "0y0d64fdy22kx0bpbh9wkpxg8zqg24y02ww32h3p52zxyxcx7zf1";
-      name = "rocs-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/rocs-17.08.3.tar.xz";
+      sha256 = "1nvwjxsfqccrig25m9qkivrjn302g6blb6h2p3q1qnlszcw8b9wd";
+      name = "rocs-17.08.3.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/signon-kwallet-extension-17.08.2.tar.xz";
-      sha256 = "1fnhzbd5akvr9cmwfpxv7dy9bd8z7lcqzpyh9m84gdw1ppgzqypp";
-      name = "signon-kwallet-extension-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/signon-kwallet-extension-17.08.3.tar.xz";
+      sha256 = "0hpalgz4xfd9qh5mxgrs638v0as4x0a5133caci6lwaydrhgwrxg";
+      name = "signon-kwallet-extension-17.08.3.tar.xz";
     };
   };
   spectacle = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/spectacle-17.08.2.tar.xz";
-      sha256 = "1wv8ld3s69v00gvlk6r49v86z5l2xy243ily917v8c1imzvz6xhj";
-      name = "spectacle-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/spectacle-17.08.3.tar.xz";
+      sha256 = "18z0sqd38146nc73kmwvshjxl0wgm1fh4zzxai1hcp7yiipndzm6";
+      name = "spectacle-17.08.3.tar.xz";
     };
   };
   step = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/step-17.08.2.tar.xz";
-      sha256 = "0llag76b39vf20rbm8zgvs4hh3pynb85a2gbbgxb3v4kvg9nj9zk";
-      name = "step-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/step-17.08.3.tar.xz";
+      sha256 = "1gnsfn2iz2lax30pdyqvm6s5b8zjsn4gs031dlr1xgsd98c1xq87";
+      name = "step-17.08.3.tar.xz";
     };
   };
   svgpart = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/svgpart-17.08.2.tar.xz";
-      sha256 = "10xmbck1kwp0hhg5k8v9ay2bh36xvvpz1mnixydmsyrc0x9n2zh4";
-      name = "svgpart-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/svgpart-17.08.3.tar.xz";
+      sha256 = "07i3ny0bl1fjfia2rbrb7n4qycdpz4gjpvx6v540ghq58dy7nfgw";
+      name = "svgpart-17.08.3.tar.xz";
     };
   };
   sweeper = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/sweeper-17.08.2.tar.xz";
-      sha256 = "1sr1fw4ny09ch0hmgn4npd6hfvgc52xfwmys1kid7hi8lwrsn7g5";
-      name = "sweeper-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/sweeper-17.08.3.tar.xz";
+      sha256 = "0jymkz024ywss8y2xpyndpr7pk89v7bbgr5anpnywfkgx3lv06xn";
+      name = "sweeper-17.08.3.tar.xz";
     };
   };
   syndication = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/syndication-17.08.2.tar.xz";
-      sha256 = "165fcw486qxlq5lmab7qa9bc7pkc3jfc4xqx1m5k4rgwapfk0sv9";
-      name = "syndication-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/syndication-17.08.3.tar.xz";
+      sha256 = "0yakzq927prd9pd1g7gld90pz1cxjwzic2c2cw9bw17x19yr748h";
+      name = "syndication-17.08.3.tar.xz";
     };
   };
   umbrello = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/umbrello-17.08.2.tar.xz";
-      sha256 = "0prwsw8qwcgia98kjvh9xbv3cdnh24fqk2zl59diighw11q2dnsk";
-      name = "umbrello-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/umbrello-17.08.3.tar.xz";
+      sha256 = "1g149nkp02b1sgsq83r0p3vfii8jsc4kx79znglcjlf20dg89j70";
+      name = "umbrello-17.08.3.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "17.08.2";
+    version = "17.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.08.2/src/zeroconf-ioslave-17.08.2.tar.xz";
-      sha256 = "0bki5dz2n8psja4mfj65hshaz7qdniyx7r72kv8xn8xk0vj292x3";
-      name = "zeroconf-ioslave-17.08.2.tar.xz";
+      url = "${mirror}/stable/applications/17.08.3/src/zeroconf-ioslave-17.08.3.tar.xz";
+      sha256 = "14prm7qjqh4xrgdxzbs8z8a8p2jjf2amcx7r1qx62fkhfbh6gw01";
+      name = "zeroconf-ioslave-17.08.3.tar.xz";
     };
   };
 }
