From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-frameworks: 5.51 -> 5.52
Date: Sun, 11 Nov 2018 20:33:15 +0000
Message-ID: <50248.patch.e3d35363828d@nixpkgs.nixlore.dev>
In-Reply-To: <50248@nixpkgs.nixlore.dev>
References: <50248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50248/commits/e3d35363828d9d6ee6290c02711033daf071e1b3
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 632 +++++++++---------
 2 files changed, 317 insertions(+), 317 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 43ead0391e46..0a87918f2108 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.51/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.52/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 34d0317ea994..56cab6f2e81b 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -3,635 +3,635 @@
 
 {
   attica = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/attica-5.51.0.tar.xz";
-      sha256 = "1lxfrqw6b162sq9254y4hm3gd3w0ck0l4hbi7cgy32rdk0n16sy4";
-      name = "attica-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/attica-5.52.0.tar.xz";
+      sha256 = "0770wq0ijkxyi6mcxh1xlkf2xmxpdphqg0dii6kwn2b9dnblswxn";
+      name = "attica-5.52.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/baloo-5.51.0.tar.xz";
-      sha256 = "1y10ccji9rlazj4h3zpzzcilf777907kizxlbynqya79h20nzjkq";
-      name = "baloo-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/baloo-5.52.0.tar.xz";
+      sha256 = "1a2ypz3xy6zh4smrfny7y243hxddzn02nmkvydlcinklmv38bpwd";
+      name = "baloo-5.52.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/bluez-qt-5.51.0.tar.xz";
-      sha256 = "1pjkngd9wx0355lv76y5cb7zhmwabinm2pxfz3mf708azml1gsxg";
-      name = "bluez-qt-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/bluez-qt-5.52.0.tar.xz";
+      sha256 = "1z2ckwc7h66a7fa194gawq0q95fxv4w081v7qds5yv10rbwm8n7n";
+      name = "bluez-qt-5.52.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/breeze-icons-5.51.0.tar.xz";
-      sha256 = "16wcmjaz25j0jqfcbfww5h873wxb19v36b8dvryhbv38ybx30v6i";
-      name = "breeze-icons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/breeze-icons-5.52.0.tar.xz";
+      sha256 = "0nnwl5dijf0dhfg4gi7lycdy5ss0cj7rhcy1ranzfzlc1l2b17cp";
+      name = "breeze-icons-5.52.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/extra-cmake-modules-5.51.0.tar.xz";
-      sha256 = "151m4pw97sxwarlx67irrikpmy7183dx0dgg1vrmayssyzidvr4n";
-      name = "extra-cmake-modules-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/extra-cmake-modules-5.52.0.tar.xz";
+      sha256 = "0jcv87xagilkxvy0p0bl8fbfvy2npajvp9bnskggmqqi4sn8mh38";
+      name = "extra-cmake-modules-5.52.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/frameworkintegration-5.51.0.tar.xz";
-      sha256 = "0bg4avnwxq06xyjxs1fqqb7scx7qpm2rbvcphz1n9mgg4lqwmgbl";
-      name = "frameworkintegration-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/frameworkintegration-5.52.0.tar.xz";
+      sha256 = "1sbs14cbf0gxhx09dby606cff5mycvpblx20pr7n2wy7xxxs2zh1";
+      name = "frameworkintegration-5.52.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kactivities-5.51.0.tar.xz";
-      sha256 = "0nfmfb1j56lc8ys99cslaz9d10l09mmky5gxvgchmsbm5lqg3abm";
-      name = "kactivities-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kactivities-5.52.0.tar.xz";
+      sha256 = "0pckbkvf4l4c88sr01qkmzpqbjqiy4qsk98khg5858nl65ilrldd";
+      name = "kactivities-5.52.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kactivities-stats-5.51.0.tar.xz";
-      sha256 = "057lxj8i5rdnh0lr8gnb4b3k0bg3dm2xam3fmrfllm81pvq8bq7l";
-      name = "kactivities-stats-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kactivities-stats-5.52.0.tar.xz";
+      sha256 = "0pnnpqw4q556yh95040rv9yby2ac1rb1vfbw26q8igs8z6lwqkms";
+      name = "kactivities-stats-5.52.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kapidox-5.51.0.tar.xz";
-      sha256 = "0k7zlyr9gwq45vkzs3pvny5hgqkfd399fw7kwvi01lfkwha0d82n";
-      name = "kapidox-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kapidox-5.52.0.tar.xz";
+      sha256 = "1xhyc4j2fhrmcr4z12623x3jqv4kl8cxkskxkv6f9ag97g5ccgm8";
+      name = "kapidox-5.52.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/karchive-5.51.0.tar.xz";
-      sha256 = "1cr80dyxs0zq568x6ll30zr6dzym8pk27q1facw0nlyha4246rvn";
-      name = "karchive-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/karchive-5.52.0.tar.xz";
+      sha256 = "0l49chdbn5mpd72ldyfgy83dvsnphq0w59kv8rg9k7afy6wfm8ix";
+      name = "karchive-5.52.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kauth-5.51.0.tar.xz";
-      sha256 = "0pgrn9lkhgn9fifywlqqlrx4h295s8wnvjjn6a1saiib2pjaiyhm";
-      name = "kauth-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kauth-5.52.0.tar.xz";
+      sha256 = "0y90yxqvqadkbd53vr823rfkikr08hsqfzkns02bkz1xw72aixxm";
+      name = "kauth-5.52.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kbookmarks-5.51.0.tar.xz";
-      sha256 = "1xsy1n4di28aj53gmvks9ajqh96xnbjcg8rlmkxsyrs9facfm24l";
-      name = "kbookmarks-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kbookmarks-5.52.0.tar.xz";
+      sha256 = "0j4bflbgwkb6dyia92rllbmz0w2j5j5aklaaahpb5awxjnlng0v0";
+      name = "kbookmarks-5.52.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kcmutils-5.51.0.tar.xz";
-      sha256 = "018kc5ynz0554bwmpzb0npn3hznrccv2vik2vablhcc73rkx8f68";
-      name = "kcmutils-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kcmutils-5.52.0.tar.xz";
+      sha256 = "1cs2667gk1y1sa1728gy7wsnkmsxanbs7rqrfkgmn80wn6yvl6xi";
+      name = "kcmutils-5.52.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kcodecs-5.51.0.tar.xz";
-      sha256 = "15hwqzc10k53dldhm6sq854l7pqmkrkgyrlxhbnygn91wi14zg2m";
-      name = "kcodecs-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kcodecs-5.52.0.tar.xz";
+      sha256 = "1z2pk3q25hdvaliqsvkrdss0s0vva35w1p9alkh3bqv63lx8m62v";
+      name = "kcodecs-5.52.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kcompletion-5.51.0.tar.xz";
-      sha256 = "1am6bsxy3hnc2d8ssmrx6njyw35vrsszmlrd4szimm4qajkj63zk";
-      name = "kcompletion-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kcompletion-5.52.0.tar.xz";
+      sha256 = "0favf0h59z7r599kf894pl5l8yq9civqkn8yl213h9cy4lym4jqb";
+      name = "kcompletion-5.52.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kconfig-5.51.0.tar.xz";
-      sha256 = "1h7iax57qxb08slf7dzs0dzmn9bhzb0hy3z0pwbc62bg6lvigcbq";
-      name = "kconfig-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kconfig-5.52.0.tar.xz";
+      sha256 = "12s2pa1dlr1p3y0nqj6vhq7wi1ka9jwsmfjhm3xf8a5fpqf1r8hx";
+      name = "kconfig-5.52.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kconfigwidgets-5.51.0.tar.xz";
-      sha256 = "10zgqv5l4178kkzcl0jw36l7f34cv6yfamk459jj8rbnkjncrhxw";
-      name = "kconfigwidgets-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kconfigwidgets-5.52.0.tar.xz";
+      sha256 = "0630gabfmgnbvs8psla3vifl6jv8dbshzvksxmf6farx1zx05y53";
+      name = "kconfigwidgets-5.52.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kcoreaddons-5.51.0.tar.xz";
-      sha256 = "05xvf07z7f1qzz0h7kf987l4qhc75r26ckwv3a417h3aavgjpmqb";
-      name = "kcoreaddons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kcoreaddons-5.52.0.tar.xz";
+      sha256 = "1lvqgilng9z3jw0nhc9qzvcyvfwhsbj2xskqggpjlvqryh4sxaj9";
+      name = "kcoreaddons-5.52.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kcrash-5.51.0.tar.xz";
-      sha256 = "1yfph8ban1pcljzhyg8rq6pkmwlwk4qg3nsdskfrkcjq96za2732";
-      name = "kcrash-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kcrash-5.52.0.tar.xz";
+      sha256 = "10cl5xs8wjr0nqsid3n5g30q7fspkj4143yrkwxakazdcxyx6p1b";
+      name = "kcrash-5.52.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdbusaddons-5.51.0.tar.xz";
-      sha256 = "1i54jdhci3w2929vlh43pqc1pzv0b17s5qx6fm2cwq2hbvpqd3kb";
-      name = "kdbusaddons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdbusaddons-5.52.0.tar.xz";
+      sha256 = "1fbxdsvf4mpyfjvpjhn42k49cvgya6z5rnswmmyl7di7aw738myp";
+      name = "kdbusaddons-5.52.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdeclarative-5.51.0.tar.xz";
-      sha256 = "145hasi0g46bbdqyhvw6yfr086c1j73cy46k9vjfw7vx79ksixvj";
-      name = "kdeclarative-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdeclarative-5.52.0.tar.xz";
+      sha256 = "0sskzb19xy5bivz69yi73y523j0fp1zv9656js2y18952mfy9sjk";
+      name = "kdeclarative-5.52.0.tar.xz";
     };
   };
   kded = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kded-5.51.0.tar.xz";
-      sha256 = "1g7wc5jbmpqjknbq0ax6gx0rqkrkq020ypcjmah40vv045wq9abk";
-      name = "kded-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kded-5.52.0.tar.xz";
+      sha256 = "1mcv0w10af6mbczqm1v345i2xbiikaxnqag710r67npl0qds43bm";
+      name = "kded-5.52.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/kdelibs4support-5.51.0.tar.xz";
-      sha256 = "05mq7zzjy21a2wsd836n5zbz8cm035c9yph4fq61f723rr4840iq";
-      name = "kdelibs4support-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/kdelibs4support-5.52.0.tar.xz";
+      sha256 = "08sag2fy3l13m125r3ampnxsp11pvf47701ny80mqkgd78pkhrpb";
+      name = "kdelibs4support-5.52.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdesignerplugin-5.51.0.tar.xz";
-      sha256 = "08n1q0ym6abj28k3ii3grr4qrj9gq8kq0vnygw2nv2q2yalvhvj0";
-      name = "kdesignerplugin-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdesignerplugin-5.52.0.tar.xz";
+      sha256 = "0xfzglhynrnqaywl1if6yv1b2mlka94pjc4dlxi6csbv8mh69d4d";
+      name = "kdesignerplugin-5.52.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdesu-5.51.0.tar.xz";
-      sha256 = "11j0hl6fv4az1dhmv8nnrqb8ahqwf75l5gyimsx2lzabqr5qh5p9";
-      name = "kdesu-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdesu-5.52.0.tar.xz";
+      sha256 = "18m1gq825i6n6zdlaa5jvkl08w39v0l4lmjgsrbggjsbaqlpj7w2";
+      name = "kdesu-5.52.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdewebkit-5.51.0.tar.xz";
-      sha256 = "0zkg2qfhs60lmfx10kw30q6wvh01ldflcnzyngkmqrnlv28mwycg";
-      name = "kdewebkit-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdewebkit-5.52.0.tar.xz";
+      sha256 = "06z8b2330jvmjwr1gwf2gdfxjmxc12nik5791xpgi83b99d8h5lq";
+      name = "kdewebkit-5.52.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdnssd-5.51.0.tar.xz";
-      sha256 = "0bkxplw69a0lkwzqzqqpj46w6xgmkzac2mncxi9widla67c1ry0l";
-      name = "kdnssd-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdnssd-5.52.0.tar.xz";
+      sha256 = "1h8k2kygv48la3zyg1wzhlr56viv4y4liwrs6niy4vninyg2al7y";
+      name = "kdnssd-5.52.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kdoctools-5.51.0.tar.xz";
-      sha256 = "127fmlq16zlm9ai4y09c9dyxnp5n9aj6bbpsg60yaarazfdgzhxw";
-      name = "kdoctools-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kdoctools-5.52.0.tar.xz";
+      sha256 = "0f915i59cbm3vkyd14xla40n5c2bayavvyq5d9m01v2hibbg53in";
+      name = "kdoctools-5.52.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kemoticons-5.51.0.tar.xz";
-      sha256 = "1f0af48mxzq9690vf820ysvv6kb6sxhimlhmqwwqgn4b31mg0zrq";
-      name = "kemoticons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kemoticons-5.52.0.tar.xz";
+      sha256 = "1f846gjx4d9wwi526xpykhqssmswgh63zghksp2j9jfn3bri24ya";
+      name = "kemoticons-5.52.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kfilemetadata-5.51.0.tar.xz";
-      sha256 = "04yyvdm1agpmrjifcphfirsrjl326z20qfvibx4nzxaxzzqkbnyn";
-      name = "kfilemetadata-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kfilemetadata-5.52.0.tar.xz";
+      sha256 = "1zjibm9si8ffmqmczya9xgqpz0p9ygc9qk5629znn09l88g2gamw";
+      name = "kfilemetadata-5.52.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kglobalaccel-5.51.0.tar.xz";
-      sha256 = "1bq5g4ff0zkgrvwvy4zk6b03zr6syqz00hsldb3ki3gxld246gkh";
-      name = "kglobalaccel-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kglobalaccel-5.52.0.tar.xz";
+      sha256 = "03d37fm741qbyk2aaqnh4nbvlrfaicl587f4607qvs8lc56vbdhy";
+      name = "kglobalaccel-5.52.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kguiaddons-5.51.0.tar.xz";
-      sha256 = "1p8db1sxh9n1pb4f96wc0b1rzgfyxafawfrcxflcbxxmfb4fj29f";
-      name = "kguiaddons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kguiaddons-5.52.0.tar.xz";
+      sha256 = "0m628ilab8g5ny389jp24z7jsxrmciki018il43pcqia4njignkb";
+      name = "kguiaddons-5.52.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kholidays-5.51.0.tar.xz";
-      sha256 = "0nkmk7kb3jywc4p47k7hr5dzlzz47a20bjynvzx3rhn1rhfr0b5s";
-      name = "kholidays-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kholidays-5.52.0.tar.xz";
+      sha256 = "1pi9qqpakdyan2iyrx9yk5ncdwy5i3nd2jlhk9wm73gmir3l5bdl";
+      name = "kholidays-5.52.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/khtml-5.51.0.tar.xz";
-      sha256 = "1p61cn9wixs0zph79zlqsw9bqz0izysvag4b45jbxa8r9lfjr8cc";
-      name = "khtml-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/khtml-5.52.0.tar.xz";
+      sha256 = "0nhigbngq2rln1lqzgal6908rrjnfny4jwx7dkn6xv2mpfwkf1qm";
+      name = "khtml-5.52.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/ki18n-5.51.0.tar.xz";
-      sha256 = "14yk52r9zabnhy8hs2xw9iq325f2q13cv41rbss24l99iggxq6bj";
-      name = "ki18n-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/ki18n-5.52.0.tar.xz";
+      sha256 = "0lxx8wan92njkpjg84s5snqfv4jjvqn85fyj0az3awh6lm7w3ndi";
+      name = "ki18n-5.52.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kiconthemes-5.51.0.tar.xz";
-      sha256 = "13swrvqsh9n9sp54kkmw3kj10z37ykf4185n3l3dsbfb7qm3m0c9";
-      name = "kiconthemes-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kiconthemes-5.52.0.tar.xz";
+      sha256 = "0brzzn6k9srcixc3f15w26ml5kcqg6w6m0hbffn4xwsn8pkwpqq2";
+      name = "kiconthemes-5.52.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kidletime-5.51.0.tar.xz";
-      sha256 = "08galc5l9a479fm1xmraic60gf0y5r614r3075az22af4hvn37d0";
-      name = "kidletime-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kidletime-5.52.0.tar.xz";
+      sha256 = "1sa8815wqr9ps1wdjgm801al8vxjlw3w96h2bzz9dm786d56yanp";
+      name = "kidletime-5.52.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kimageformats-5.51.0.tar.xz";
-      sha256 = "1g1xsy7n9bw7qjv74wchfdb1kibl1h81bf2f6w1j9d4pfdvks19z";
-      name = "kimageformats-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kimageformats-5.52.0.tar.xz";
+      sha256 = "1cmb47q90r67jkhf1fgrbipy3qrkq9rikncag13f4vw4plzakl6g";
+      name = "kimageformats-5.52.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kinit-5.51.0.tar.xz";
-      sha256 = "1ds4yqxicq659rdq1nmlvm74r50ibbyypfgp93nh5hv6j8m90r0l";
-      name = "kinit-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kinit-5.52.0.tar.xz";
+      sha256 = "0pq02rp9zs14aqm7y1cd72wcgjnixxjwmpvggd30ljmvlya519nd";
+      name = "kinit-5.52.0.tar.xz";
     };
   };
   kio = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kio-5.51.0.tar.xz";
-      sha256 = "1iqwj9fcrlvfish8pqx1wfg9cy9pv9jhddghf0vi83z56ysxz0y0";
-      name = "kio-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kio-5.52.0.tar.xz";
+      sha256 = "18946lql9ph2sanm8b2655ljgp7skw0igcnicfi82yh51xrmvc5c";
+      name = "kio-5.52.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kirigami2-5.51.0.tar.xz";
-      sha256 = "1adsfvg7jffpvgcxiicwfxki6pgqp8fiiy0waklp5v6pw7ilfymx";
-      name = "kirigami2-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kirigami2-5.52.0.tar.xz";
+      sha256 = "094cqd8khmlybxadxcmj4p0k7z108zxirpj3bwxfwwbasl1w2pip";
+      name = "kirigami2-5.52.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kitemmodels-5.51.0.tar.xz";
-      sha256 = "02dh3bbjzm5mps2q9ngacwqs1lj6f77pfsgj6205nl4y2q19x0vf";
-      name = "kitemmodels-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kitemmodels-5.52.0.tar.xz";
+      sha256 = "0pjv6vnd3l7ip7w1glfs9yh42lcgdhmgz9k9w68n5818wwcgbwsn";
+      name = "kitemmodels-5.52.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kitemviews-5.51.0.tar.xz";
-      sha256 = "1jarijishc1a84bvz70bq5sjnhr4hfk15dvbhs7lzrf7pnf8cac4";
-      name = "kitemviews-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kitemviews-5.52.0.tar.xz";
+      sha256 = "1nq7zsqk0z56cydjg61rlr26qaqbjcn7rmk6zxf2h8s1cw6gwwgb";
+      name = "kitemviews-5.52.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kjobwidgets-5.51.0.tar.xz";
-      sha256 = "07lbnwmlrf09pwx123ccwafjkcf0kindxyh33icwld7bac2jaxip";
-      name = "kjobwidgets-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kjobwidgets-5.52.0.tar.xz";
+      sha256 = "1dzhcngdk1s979dirpkh2fms6w13h8sdfpxkaw0jmah6l5vkf782";
+      name = "kjobwidgets-5.52.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/kjs-5.51.0.tar.xz";
-      sha256 = "01g02m3frb4cq690wqr0f45848ghhyf2xrz3cizg93m70i5c393w";
-      name = "kjs-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/kjs-5.52.0.tar.xz";
+      sha256 = "1vpn1dhhw6qfym3n58khanlg4r3gcid3y4yhrn4d5qsglvb0ssyr";
+      name = "kjs-5.52.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/kjsembed-5.51.0.tar.xz";
-      sha256 = "0ml07jbjhzd67f486dawb7hi6dybcya81hmz2ma1dqrxlbyv4kml";
-      name = "kjsembed-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/kjsembed-5.52.0.tar.xz";
+      sha256 = "04v8b0liprr2pph18ns76fibc969lrknqf34vp73h4rk29fz3zyf";
+      name = "kjsembed-5.52.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/kmediaplayer-5.51.0.tar.xz";
-      sha256 = "09xa925zzqi3ga1rja81f7zzk6yfr3pflagr3i8k5z60m3gzalh6";
-      name = "kmediaplayer-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/kmediaplayer-5.52.0.tar.xz";
+      sha256 = "1gjizl8dpyly856rkyniccj07d8wzcbxdrx37mx3v0pkq2sh62wb";
+      name = "kmediaplayer-5.52.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/knewstuff-5.51.0.tar.xz";
-      sha256 = "1kj8hs8wzagbd7g9ryc5jgwfwk97m4q64yk0nz297jviakfdkcwa";
-      name = "knewstuff-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/knewstuff-5.52.0.tar.xz";
+      sha256 = "1x4vmdzkvm7v3pkhjhg09s23w6agxyxizgql611kv835xwvpcpxd";
+      name = "knewstuff-5.52.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/knotifications-5.51.0.tar.xz";
-      sha256 = "0v37bi67r0i7bk3nk6hyvmz2jgf1hpfsy64qgg4c836l3bcfp8kz";
-      name = "knotifications-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/knotifications-5.52.0.tar.xz";
+      sha256 = "0mknmz464q62dxcliki4wnlzpxzjrg07n21566ajkx8blc7lpqi7";
+      name = "knotifications-5.52.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/knotifyconfig-5.51.0.tar.xz";
-      sha256 = "0bnlgbpslsbzxfkwns5m8n5dydz61w50giyynl1yjjrkknz2qisn";
-      name = "knotifyconfig-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/knotifyconfig-5.52.0.tar.xz";
+      sha256 = "0k9x0ir2brfqg444gw0f6pswryfqcxad0986zc4pzp70a2rrlk5x";
+      name = "knotifyconfig-5.52.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kpackage-5.51.0.tar.xz";
-      sha256 = "0zlpw2i6q470xrn9h8i9c7siwnm5z355li4c0q431hjj1nrmh6b8";
-      name = "kpackage-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kpackage-5.52.0.tar.xz";
+      sha256 = "05388qwnhbvdrqpw1qp1nb41kx74qaz2ssm8kxppmz5lsk8av5rr";
+      name = "kpackage-5.52.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kparts-5.51.0.tar.xz";
-      sha256 = "0m7qrigy6hsrxfkcc17ciqnk5inikpw0ksaj1s31hjkgfpnp40hh";
-      name = "kparts-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kparts-5.52.0.tar.xz";
+      sha256 = "10zpa7kndcch0w52klhvfmsnyn35q5n62s31qj0hg9b6chz8jb87";
+      name = "kparts-5.52.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kpeople-5.51.0.tar.xz";
-      sha256 = "0639adbg61drp58c6gz0xca0rhgqzk3ny3cz4p5w95r9c8mq4wvr";
-      name = "kpeople-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kpeople-5.52.0.tar.xz";
+      sha256 = "1i5nzfzik9x5lll2dy6i3mv59pb3cx0nb81xymmrdj36p9bnvfcq";
+      name = "kpeople-5.52.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kplotting-5.51.0.tar.xz";
-      sha256 = "0dngxcaw49i05kz5rk48k7pd85bklbiinv3444xvz8rg1xq1vvhh";
-      name = "kplotting-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kplotting-5.52.0.tar.xz";
+      sha256 = "0inir47zgdjzjkz4jdhj739ppz9qgmk98s4p8ibv9dmkh12l9nfp";
+      name = "kplotting-5.52.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kpty-5.51.0.tar.xz";
-      sha256 = "1wqg42a72gqgr94p780i2vhzl3m16dc0kf9nsqyaaalw9k31qk0p";
-      name = "kpty-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kpty-5.52.0.tar.xz";
+      sha256 = "12n7j7pqclnn6x5nddjxyprn9rjdn9ykhlwiwxv6v521zg35gk82";
+      name = "kpty-5.52.0.tar.xz";
     };
   };
   kross = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/portingAids/kross-5.51.0.tar.xz";
-      sha256 = "139kgp052zqy51r8fyv0d62ci01ampg8na1hkkvmz69x0wqgqwv1";
-      name = "kross-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/portingAids/kross-5.52.0.tar.xz";
+      sha256 = "158crvni2119gvh07dgzkl54ggj7z908n09wq66pa53nnlsvmbws";
+      name = "kross-5.52.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/krunner-5.51.0.tar.xz";
-      sha256 = "0ij0ql1v0263891kcbpg8bjgf3v73lx298qdjysr01ib3jpy7r7f";
-      name = "krunner-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/krunner-5.52.0.tar.xz";
+      sha256 = "1by900jijgb9005hx9q7vwlxh4gf7scgnva18lgbjv5ll05mazck";
+      name = "krunner-5.52.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kservice-5.51.0.tar.xz";
-      sha256 = "1q0m9cvdb67dv81v4vsxql3cg7g7j6ibrb49c1y0wy3bxg7ahn7g";
-      name = "kservice-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kservice-5.52.0.tar.xz";
+      sha256 = "1plpvj3a6ans8piygb09n3blks8abb0rwl6d44skdf670bc06zil";
+      name = "kservice-5.52.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/ktexteditor-5.51.0.tar.xz";
-      sha256 = "0gyb2sy759crw5xx9dhwk5wdrl3hxalab9c7v6aikfhn5c1jhd1w";
-      name = "ktexteditor-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/ktexteditor-5.52.0.tar.xz";
+      sha256 = "18q3mns9rmjsa06clnqr3j5q1p1s8rb81ya5z40x19cc58a3hp11";
+      name = "ktexteditor-5.52.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/ktextwidgets-5.51.0.tar.xz";
-      sha256 = "185pyxq97ggv2yxnhiw0kw8ykfvqgj2y4qbrhl2xji00fgmgbsb3";
-      name = "ktextwidgets-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/ktextwidgets-5.52.0.tar.xz";
+      sha256 = "1qbrflawx4ibl4jkifpkq8am6zjai0xh7a2scv6rpjcmxmi7dppi";
+      name = "ktextwidgets-5.52.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kunitconversion-5.51.0.tar.xz";
-      sha256 = "0acnpnc1k1n1z4nfrnnr1jq4a301qdvsap19s3if6cahn1g9f1c6";
-      name = "kunitconversion-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kunitconversion-5.52.0.tar.xz";
+      sha256 = "1ybd29ygwchm69nc523f8b8qvmzwg2mr9vn29zzwy5jn6r8m581n";
+      name = "kunitconversion-5.52.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kwallet-5.51.0.tar.xz";
-      sha256 = "1n5wzqk7cxssaxmw7ginl57gl0kg7ihzi57znzjzpffpfzl67faj";
-      name = "kwallet-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kwallet-5.52.0.tar.xz";
+      sha256 = "1nw41rwqnavqkf3nq543qc9ipdr1326jbr2qywapyryxaiv7jfmh";
+      name = "kwallet-5.52.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kwayland-5.51.0.tar.xz";
-      sha256 = "1d5nbwyx6n17cbif9nmj9lxnxj1bvcs20hri8q6750h5x5ad7xp2";
-      name = "kwayland-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kwayland-5.52.0.tar.xz";
+      sha256 = "0dylwr1cnil5dgaf96rvzd90732v6ki5wnh247ld7yv51fqyj1j0";
+      name = "kwayland-5.52.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kwidgetsaddons-5.51.0.tar.xz";
-      sha256 = "04ryzr9p08jw4azbnvdmvr6ac157vp5l5lng2dvk8fmsvda9nx2p";
-      name = "kwidgetsaddons-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kwidgetsaddons-5.52.0.tar.xz";
+      sha256 = "1na7y1ix2icxhnmz8bazj8iknfpwakj3n335b2qb1ss9iq0b1j3n";
+      name = "kwidgetsaddons-5.52.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kwindowsystem-5.51.0.tar.xz";
-      sha256 = "1hl1dh21rxq58k799iyfcr6mwmc8pgbd8w3mcav61ls0217apxx1";
-      name = "kwindowsystem-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kwindowsystem-5.52.0.tar.xz";
+      sha256 = "1axfpma24lg0fhqjjia9fw594l37kzcs26zalz6k4dw0ivjxwypx";
+      name = "kwindowsystem-5.52.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kxmlgui-5.51.0.tar.xz";
-      sha256 = "0cj2rwbas6rs61hk5w8gklcdpxhsycdfhymg94cdkmdsmkrqvdnw";
-      name = "kxmlgui-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kxmlgui-5.52.0.tar.xz";
+      sha256 = "0cdn05q44jchh9c707fpbn8nhxiyhcbmyy7ajc0f63k3i97lyqp4";
+      name = "kxmlgui-5.52.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/kxmlrpcclient-5.51.0.tar.xz";
-      sha256 = "0fsfplx5dk0p327r0cncxv0b0mdqfbrj4778a5fbyh3zr17rgd47";
-      name = "kxmlrpcclient-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/kxmlrpcclient-5.52.0.tar.xz";
+      sha256 = "1sa6dwkaw3s7w3872kcrly1f6c5dy2z20494ncd1sq1ckdsc052m";
+      name = "kxmlrpcclient-5.52.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/modemmanager-qt-5.51.0.tar.xz";
-      sha256 = "0pvypijbwb95nzx58mhkcz06br6x7z5gagkxgwi5qbgkjg57nf0a";
-      name = "modemmanager-qt-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/modemmanager-qt-5.52.0.tar.xz";
+      sha256 = "14y6ficyimb3ny5ynbqh5h39pfaw3gj0x91wjppdp0z6vnmwpj88";
+      name = "modemmanager-qt-5.52.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/networkmanager-qt-5.51.0.tar.xz";
-      sha256 = "15isj6gma8vb7kpaniq2qacfsl4qzdancxbbndbx4vz452wn8vdx";
-      name = "networkmanager-qt-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/networkmanager-qt-5.52.0.tar.xz";
+      sha256 = "0pmxb6cjziilqamnqyi5wrz97fv6djizqfbpr4549icrki1ssy8p";
+      name = "networkmanager-qt-5.52.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/oxygen-icons5-5.51.0.tar.xz";
-      sha256 = "0c6jbd5m3k98bsmapaaaqsrbk3d4ij0k41gb1j2dpc8hfni1i7gh";
-      name = "oxygen-icons5-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/oxygen-icons5-5.52.0.tar.xz";
+      sha256 = "1pnky38m4mzlplzj90l5nzvvdk7h3nj0alzm273y2r8lm6szvjhn";
+      name = "oxygen-icons5-5.52.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/plasma-framework-5.51.0.tar.xz";
-      sha256 = "1ps40ch729fsn4g3mnjk0ka1jldj8lzg2mh3lh7afm0vkcxm9b4n";
-      name = "plasma-framework-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/plasma-framework-5.52.0.tar.xz";
+      sha256 = "1krqsn7k2xv4adwymcd1cxd2y5g3xs11nfrir598pibgxicx9hk4";
+      name = "plasma-framework-5.52.0.tar.xz";
     };
   };
   prison = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/prison-5.51.0.tar.xz";
-      sha256 = "1km2zkj26ymc7lr32x1a001070jj12qnckb2spv67p5cakxrlhan";
-      name = "prison-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/prison-5.52.0.tar.xz";
+      sha256 = "1cf4g446r1h9gm9ghx3vhfy3k6bm4cnd9n0sq4ng9awmg49qi6ld";
+      name = "prison-5.52.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/purpose-5.51.0.tar.xz";
-      sha256 = "0pmmwjxaplccc7shyb4199adg0gmm7w1jj4z21mds1mj37p4n0l8";
-      name = "purpose-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/purpose-5.52.0.tar.xz";
+      sha256 = "0qg24d215m98vb90glp3i4kq03zk4zlpm5l94whsqpy7sqgxcdsn";
+      name = "purpose-5.52.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/qqc2-desktop-style-5.51.0.tar.xz";
-      sha256 = "1ahga7q6z1d9s2xm9fa4xvdikvywzpdk9098lms7cgzk3jrh0dxi";
-      name = "qqc2-desktop-style-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/qqc2-desktop-style-5.52.0.tar.xz";
+      sha256 = "1dqh7d3wp25vp6ahbcxc0p53v0nfg9l9zpcpw1qqlb8blnrs7s1f";
+      name = "qqc2-desktop-style-5.52.0.tar.xz";
     };
   };
   solid = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/solid-5.51.0.tar.xz";
-      sha256 = "0rgsjz44jxqiy1nqxa03mymz7bjzcxf5xfyf0cnn0gkz4w8wc1bd";
-      name = "solid-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/solid-5.52.0.tar.xz";
+      sha256 = "1jh2i6g6b7cgc2q1pdbqs082rnm6bc6bajx6zbr715aijp2pdxxj";
+      name = "solid-5.52.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/sonnet-5.51.0.tar.xz";
-      sha256 = "05srs168psqpsdlgx2b4f4ik613yl2cgn4zz495c0wd36500zza4";
-      name = "sonnet-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/sonnet-5.52.0.tar.xz";
+      sha256 = "1a711dcrwa6c82vvypg8jnc45xhkpzi6rprgsagkipcql0n7y0qi";
+      name = "sonnet-5.52.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/syndication-5.51.0.tar.xz";
-      sha256 = "0ngygkwmc8a9132a02x29k998i5l5a6lnk8j6lf0phpp6pvwi9yf";
-      name = "syndication-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/syndication-5.52.0.tar.xz";
+      sha256 = "16ly3lsdd4q8mm36lq8ygnqx98kdmgqz41fzh3si0lygxsvf96hd";
+      name = "syndication-5.52.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/syntax-highlighting-5.51.0.tar.xz";
-      sha256 = "0lhdm55x23289nmjk12g5f6l4glmw2jmi9cj7792scxqfrwnv8s7";
-      name = "syntax-highlighting-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/syntax-highlighting-5.52.0.tar.xz";
+      sha256 = "0dv1yijl755900pvkxf130q1idjlvrcq1ah660s9d108yam1ff19";
+      name = "syntax-highlighting-5.52.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.51.0";
+    version = "5.52.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.51/threadweaver-5.51.0.tar.xz";
-      sha256 = "17daaaj6p8bsmcllxqs2a1ywidcb6rg1s1ichn0isk69gzyv5xlm";
-      name = "threadweaver-5.51.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.52/threadweaver-5.52.0.tar.xz";
+      sha256 = "1hlnwfnknc7937hg0jl3f100ch9qpffsxxy5c180i9infgqanqm2";
+      name = "threadweaver-5.52.0.tar.xz";
     };
   };
 }
