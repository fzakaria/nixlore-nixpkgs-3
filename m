From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-applications: 17.12.0 -> 17.12.1
Date: Fri, 12 Jan 2018 04:09:25 +0000
Message-ID: <33769.patch.c0c421c31139@nixpkgs.nixlore.dev>
In-Reply-To: <33769@nixpkgs.nixlore.dev>
References: <33769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33769/commits/c0c421c311394f7052f599926a1d30e685264af3
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1688 ++++++++++++++++----------------
 2 files changed, 845 insertions(+), 845 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 5a12918fb978..1c1a0102dd06 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/applications/17.12.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/applications/17.12.1/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 4f6146598a19..781a59786759 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,1691 +3,1691 @@
 
 {
   akonadi = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-17.12.0.tar.xz";
-      sha256 = "0f42wfsicibls845a50b7fzxcdyyi8k9g4l5jpf9si3q6imvq2zn";
-      name = "akonadi-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-17.12.1.tar.xz";
+      sha256 = "0iaw6kmbi68wd728v6m5w90xy9v0nqgd66n026r5dy64pm08hj0x";
+      name = "akonadi-17.12.1.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-calendar-17.12.0.tar.xz";
-      sha256 = "196gn9lbyw8dv2w4a8j1fy85hql9q8f4ps6pf7pas2pcvja3j68x";
-      name = "akonadi-calendar-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-calendar-17.12.1.tar.xz";
+      sha256 = "0j32xxglksya014c2199bn5k540zllmlsyvvr6jcmvbfpcilnl7d";
+      name = "akonadi-calendar-17.12.1.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-calendar-tools-17.12.0.tar.xz";
-      sha256 = "19wgijhmv3kjbwdplw9ggs1plhgd2n16aqs0wyhb18wkjv4dgl08";
-      name = "akonadi-calendar-tools-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-calendar-tools-17.12.1.tar.xz";
+      sha256 = "0yk59hq0fflmv18w7i6jx48436ykhgc1q5agbjckfw9g9qfmaj04";
+      name = "akonadi-calendar-tools-17.12.1.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadiconsole-17.12.0.tar.xz";
-      sha256 = "0xz9vr49qfsry76rmmyfm78k6wqwbsx40nkhyim0pf5npa3ax0v5";
-      name = "akonadiconsole-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadiconsole-17.12.1.tar.xz";
+      sha256 = "1x1cazikj7a3paf93ms2wl9cbbqhr43jpk7ijb6wjnhzv0jx0yv0";
+      name = "akonadiconsole-17.12.1.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-contacts-17.12.0.tar.xz";
-      sha256 = "17sxdayliw78vsnpknl81b8cd3kaz8aiblgjsh3xl9kdrmm1y0nj";
-      name = "akonadi-contacts-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-contacts-17.12.1.tar.xz";
+      sha256 = "12gvzwxhazwz6cn07vz2v21nh31nnxq5ckvm9bw94amhxdcrhji1";
+      name = "akonadi-contacts-17.12.1.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-import-wizard-17.12.0.tar.xz";
-      sha256 = "0pi08ab58wc6zxvw9pdkrnk5y6sg4ydb2a4dsyrb1dmzywrqcjk2";
-      name = "akonadi-import-wizard-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-import-wizard-17.12.1.tar.xz";
+      sha256 = "1v4sqmlbkvhi14bjpg88017slsmsingk3lcvl1hpi9wh5chhybs2";
+      name = "akonadi-import-wizard-17.12.1.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-mime-17.12.0.tar.xz";
-      sha256 = "04snsl5152b4jfgvdg2115z06zql15ny0pjs9iqld3mmmc371317";
-      name = "akonadi-mime-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-mime-17.12.1.tar.xz";
+      sha256 = "0y0s4qaa00240czq1mgm3p63cagdn4kv0njwhlh5va6jknb56rsq";
+      name = "akonadi-mime-17.12.1.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-notes-17.12.0.tar.xz";
-      sha256 = "0ckr0c0zd8f2703gkrviilqxd5kfwm7ca77728hvzccs33nr1jr4";
-      name = "akonadi-notes-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-notes-17.12.1.tar.xz";
+      sha256 = "1ylbrz5p5y80j7carlqwpxw222faf1ri7lyhnl09j1xsiaw74jz1";
+      name = "akonadi-notes-17.12.1.tar.xz";
     };
   };
   akonadi-search = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akonadi-search-17.12.0.tar.xz";
-      sha256 = "1kmqybhk47r6wr15aqg4j4z47yl0qzyllrnpcksm5ggfam8m2k58";
-      name = "akonadi-search-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akonadi-search-17.12.1.tar.xz";
+      sha256 = "14blwxccz36qdmahwz14vnd7a5j01xpzijc3bbw768l1ifxac5sp";
+      name = "akonadi-search-17.12.1.tar.xz";
     };
   };
   akregator = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/akregator-17.12.0.tar.xz";
-      sha256 = "0lmjiw6b2ckfrq9c1xwrhdg5f3sgrh9l1hrxc5k0xyhx8hnbqj9r";
-      name = "akregator-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/akregator-17.12.1.tar.xz";
+      sha256 = "03292r4l2wpsikrngldmkvjl75ijpy9sfwr14r2kk0rbkqpzn7gn";
+      name = "akregator-17.12.1.tar.xz";
     };
   };
   analitza = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/analitza-17.12.0.tar.xz";
-      sha256 = "0y418j7y2lhy5mp03irqpg8lgzqmwynfc8lkmf1rxj4445z8lpg2";
-      name = "analitza-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/analitza-17.12.1.tar.xz";
+      sha256 = "1zp3xki1jppqzpsjxv0mif44hx5amdk9w9a8h1h9wbdwf9zn7038";
+      name = "analitza-17.12.1.tar.xz";
     };
   };
   ark = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ark-17.12.0.tar.xz";
-      sha256 = "0l4agh5nd3v8chm75gha3fc6w0qzl60m28i2syfb6090xr7di5s3";
-      name = "ark-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ark-17.12.1.tar.xz";
+      sha256 = "0xxahw4qysynim32pi4f3kzvpn8fikii3nxdjk1f58cs7ylk7h9h";
+      name = "ark-17.12.1.tar.xz";
     };
   };
   artikulate = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/artikulate-17.12.0.tar.xz";
-      sha256 = "042wf2h5jrj7dmpks6nj9vvqrc4xfw2n97lvindndhmj6sia1h72";
-      name = "artikulate-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/artikulate-17.12.1.tar.xz";
+      sha256 = "1f99gdjlrfxfii605d58566qkzg0vwbdj2sl7gaf2n8974qih26l";
+      name = "artikulate-17.12.1.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/audiocd-kio-17.12.0.tar.xz";
-      sha256 = "1nwwwsklz98dj4wvb5bbgphpw42vhnj7gxjgvskf52ap9q4y6xkm";
-      name = "audiocd-kio-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/audiocd-kio-17.12.1.tar.xz";
+      sha256 = "1q5rl3h5vlqa16wsa2zqapqycnbqcsfskkgh47pklsbzi49p2b7w";
+      name = "audiocd-kio-17.12.1.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/baloo-widgets-17.12.0.tar.xz";
-      sha256 = "1j8p0vfp3x8a5kbqjak8ikmby5hzabcwwa0n4lic596mb2s2v9xd";
-      name = "baloo-widgets-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/baloo-widgets-17.12.1.tar.xz";
+      sha256 = "1w681fxjimwnywx6dbk7486ncwgq4izj7r4q5ahism10kxjyvy1i";
+      name = "baloo-widgets-17.12.1.tar.xz";
     };
   };
   blinken = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/blinken-17.12.0.tar.xz";
-      sha256 = "0djzv65akvpi69nfv9jjjff986a7ph0mlw916m1iqiwg91ix1car";
-      name = "blinken-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/blinken-17.12.1.tar.xz";
+      sha256 = "0935gyc499j1br0g1knkpzr73q44mqfr89rjnl5ax6cncs6kkwcd";
+      name = "blinken-17.12.1.tar.xz";
     };
   };
   bomber = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/bomber-17.12.0.tar.xz";
-      sha256 = "0cr72ym979dka7bw773ng85db2qix7ikw4pwncvan07x9c6kr0p9";
-      name = "bomber-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/bomber-17.12.1.tar.xz";
+      sha256 = "1jmkzq07rq19dzci1p3zida12yamn3rsd1l7zy75skwm43q8210r";
+      name = "bomber-17.12.1.tar.xz";
     };
   };
   bovo = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/bovo-17.12.0.tar.xz";
-      sha256 = "0m4sr7ym469lkpmc4syx0b90nn0l52iwiz59gw70bw394vmd88cn";
-      name = "bovo-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/bovo-17.12.1.tar.xz";
+      sha256 = "0fa0cp3w2khvsg5rvnhn9yrx7pg0qvgd3grk7dbzv9frs3nc8k8a";
+      name = "bovo-17.12.1.tar.xz";
     };
   };
   calendarsupport = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/calendarsupport-17.12.0.tar.xz";
-      sha256 = "0vm6fp6cla3gwvznlzn69d9lc7nca8ns54j7jwd509gi4ssmh2bb";
-      name = "calendarsupport-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/calendarsupport-17.12.1.tar.xz";
+      sha256 = "02g845mnyyjma9kadi9j1y774nb157qk4s9xfh414j35wa4n4ml0";
+      name = "calendarsupport-17.12.1.tar.xz";
     };
   };
   cantor = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/cantor-17.12.0.tar.xz";
-      sha256 = "10zpv1j9h6cjpxkp4dc982zyw5dqzdayljfbwywxdqryxdw00rlw";
-      name = "cantor-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/cantor-17.12.1.tar.xz";
+      sha256 = "1jxjv729js6na70nc8rmr65ah4bvly27qndv1g4grzyv1j5v9pwa";
+      name = "cantor-17.12.1.tar.xz";
     };
   };
   cervisia = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/cervisia-17.12.0.tar.xz";
-      sha256 = "0blzqh51ii6a9ys64xphzgah1cvxaqxrxpvbhxvldywry9brbbhg";
-      name = "cervisia-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/cervisia-17.12.1.tar.xz";
+      sha256 = "1jjc2iarpl6vinav20rly9b2ha3d35ipm45mmn6hdqwrgh08x61a";
+      name = "cervisia-17.12.1.tar.xz";
     };
   };
   dolphin = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/dolphin-17.12.0.tar.xz";
-      sha256 = "0swc8f502v3cvanxsry77bvwqzlspk934hcaahzklfigv7v5kg9v";
-      name = "dolphin-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/dolphin-17.12.1.tar.xz";
+      sha256 = "0pyajijsadkl1yky0p66d0sglxp7ks1bl23x4xy5zhdv3clr5gzc";
+      name = "dolphin-17.12.1.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/dolphin-plugins-17.12.0.tar.xz";
-      sha256 = "1cyfwp7ny8l1ak4a64gcphb0a5kvdb8d0mbqm1fbcq1zzcvi4w8b";
-      name = "dolphin-plugins-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/dolphin-plugins-17.12.1.tar.xz";
+      sha256 = "1igyk2jx2rsgy7rbxi84fkhi831a2v4fg0bc08ad36y43cm849zh";
+      name = "dolphin-plugins-17.12.1.tar.xz";
     };
   };
   dragon = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/dragon-17.12.0.tar.xz";
-      sha256 = "1qa6mwr64z4c13jg9paqr8f462pcpk7hqvb46h3aswh4h57d837z";
-      name = "dragon-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/dragon-17.12.1.tar.xz";
+      sha256 = "02apbhw98sq817660ldb1gdzna4jjb2v6379mvrb2d1qgigh1afd";
+      name = "dragon-17.12.1.tar.xz";
     };
   };
   eventviews = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/eventviews-17.12.0.tar.xz";
-      sha256 = "07p4fv5mzqbnafglr3ww7iccxyqm4shj03vw4aq790ld6qcxqbv4";
-      name = "eventviews-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/eventviews-17.12.1.tar.xz";
+      sha256 = "1cga2i941x1rgp4i8aff8vr7hlk4q312pynr44hfidx4vjig9ia9";
+      name = "eventviews-17.12.1.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ffmpegthumbs-17.12.0.tar.xz";
-      sha256 = "0102nqrvcjzmmbf0k3chivhpl44vgz53k2zskpzkpvpzzgd5s484";
-      name = "ffmpegthumbs-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ffmpegthumbs-17.12.1.tar.xz";
+      sha256 = "0lmd8papahnqr5c830wqz8bhkvdsads97b23dnzhnck78dinww2s";
+      name = "ffmpegthumbs-17.12.1.tar.xz";
     };
   };
   filelight = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/filelight-17.12.0.tar.xz";
-      sha256 = "01pbpvi74wlz60vrz3cgrnyc22zcvlkfc8m2w7h765y4gddkgplj";
-      name = "filelight-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/filelight-17.12.1.tar.xz";
+      sha256 = "0c0fi9dziwf5v7069wsrqnqw95cfpicg4a6xp05hhpc9qqkvdngk";
+      name = "filelight-17.12.1.tar.xz";
     };
   };
   granatier = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/granatier-17.12.0.tar.xz";
-      sha256 = "1smcpjz4zfzpx92zs32hdgqkfxn0rljq6wgqjdcnbl8phjd04vqi";
-      name = "granatier-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/granatier-17.12.1.tar.xz";
+      sha256 = "1ja7v2xr2yyw2qh7zkf2s7ym8qv5gfr1zbii54dk2r5k4a8slvi4";
+      name = "granatier-17.12.1.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/grantlee-editor-17.12.0.tar.xz";
-      sha256 = "0h8987qydi310q0arg3l82n6ah8zs7z02vrnb30ffw827mxsfm99";
-      name = "grantlee-editor-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/grantlee-editor-17.12.1.tar.xz";
+      sha256 = "19w2f30rsk65xdc8kqr03fmkm0a743mgyj6gm6207nxsm5plr3nv";
+      name = "grantlee-editor-17.12.1.tar.xz";
     };
   };
   grantleetheme = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/grantleetheme-17.12.0.tar.xz";
-      sha256 = "0ak01wifp2zk10rmsnwh2df5xlqbha5jgdxjs6n873pz21hx0kng";
-      name = "grantleetheme-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/grantleetheme-17.12.1.tar.xz";
+      sha256 = "1nga48vvqysbh2g10wka02ibbyny77wrz8a1p336sycr76q1xmcz";
+      name = "grantleetheme-17.12.1.tar.xz";
     };
   };
   gwenview = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/gwenview-17.12.0.tar.xz";
-      sha256 = "1m9vckn73i94n4gc66613ahx6i3qybafnn461fxnjwl5xykbsh9z";
-      name = "gwenview-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/gwenview-17.12.1.tar.xz";
+      sha256 = "1a87b6wh2ga9j8r498zyf2dga77lhky41dl31ndkx94vm8ycdnlv";
+      name = "gwenview-17.12.1.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/incidenceeditor-17.12.0.tar.xz";
-      sha256 = "0vmiwhxa7hiplvy1m24z53293bkq14zgi5jvrc5kmficg4ms1361";
-      name = "incidenceeditor-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/incidenceeditor-17.12.1.tar.xz";
+      sha256 = "0x7c3j8frzqmvgz6zn98h0qiays1fdvnlngdksi7gkm82bsvk7i2";
+      name = "incidenceeditor-17.12.1.tar.xz";
     };
   };
   juk = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/juk-17.12.0.tar.xz";
-      sha256 = "18nxrddy4ifyjnbc1ynh4zgym16av53j1vbnz2y6szf8gqj96ci2";
-      name = "juk-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/juk-17.12.1.tar.xz";
+      sha256 = "13k7j7h62mggfj79a534m58rl9fd2vzhvv0wj7752n4nbiha6q3q";
+      name = "juk-17.12.1.tar.xz";
     };
   };
   k3b = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/k3b-17.12.0.tar.xz";
-      sha256 = "1rn2jk21gp3gw5l1gcl0jhiyds7wsf3cpk7jl0zwqvg17df5j82c";
-      name = "k3b-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/k3b-17.12.1.tar.xz";
+      sha256 = "11jsfja3r9x6drs0v1nb4h9w6hl3ab7rxjcxm8czbwmx2897vgyg";
+      name = "k3b-17.12.1.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kaccounts-integration-17.12.0.tar.xz";
-      sha256 = "1vawy9bq4ngq8zxflaibazdjrx1vzxpkznh07lnz9isq6d21266k";
-      name = "kaccounts-integration-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kaccounts-integration-17.12.1.tar.xz";
+      sha256 = "1zfq6yknn8kjjnkp3s58gj15r5qd0xpmxl49c2615j08qjbbs5k2";
+      name = "kaccounts-integration-17.12.1.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kaccounts-providers-17.12.0.tar.xz";
-      sha256 = "13fbq89blgics3ix0arkzdd4z6hq77n8jkdr060axs4kgnmbv7i6";
-      name = "kaccounts-providers-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kaccounts-providers-17.12.1.tar.xz";
+      sha256 = "1mzh7brgd42fb4nnnn607nivqpb3hvy982dini32j54k1rls4810";
+      name = "kaccounts-providers-17.12.1.tar.xz";
     };
   };
   kaddressbook = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kaddressbook-17.12.0.tar.xz";
-      sha256 = "10grv5a47gwfliz17qx74dwahabcrrz4553ijqlqkbjrw0p793zg";
-      name = "kaddressbook-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kaddressbook-17.12.1.tar.xz";
+      sha256 = "1ls02igrp4q6zbw62gyp3rkzbyv6jm0s46z1q3ifkqyxanm3mpbv";
+      name = "kaddressbook-17.12.1.tar.xz";
     };
   };
   kajongg = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kajongg-17.12.0.tar.xz";
-      sha256 = "16p6a2bzgy9r8v8zhwbdja3qkh1j75r3gr72lv7fqi2q8pnqn6m2";
-      name = "kajongg-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kajongg-17.12.1.tar.xz";
+      sha256 = "05vakzhzrr7p8hdrmmvy8q0mj0z5xf7zyzm4lckaj9mpfvg9gnxm";
+      name = "kajongg-17.12.1.tar.xz";
     };
   };
   kalarm = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kalarm-17.12.0.tar.xz";
-      sha256 = "0s9dbl7xf6kyjxxrip11a1f9vanxlcyrcmjkillp6iah2r9zghv2";
-      name = "kalarm-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kalarm-17.12.1.tar.xz";
+      sha256 = "11aa89k44jzmkm3xrgi59y4fgk2vb68zhhrkm53r13wxv2k2z9d7";
+      name = "kalarm-17.12.1.tar.xz";
     };
   };
   kalarmcal = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kalarmcal-17.12.0.tar.xz";
-      sha256 = "1qr6y46xzylwfr6af52gshcvh9485nfbfflcls8bp343kr0mcvyz";
-      name = "kalarmcal-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kalarmcal-17.12.1.tar.xz";
+      sha256 = "05ynq5rbcny5h0k43r13b019zkg8mfkpkfx6drnar7nif6ji3qg5";
+      name = "kalarmcal-17.12.1.tar.xz";
     };
   };
   kalgebra = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kalgebra-17.12.0.tar.xz";
-      sha256 = "1h4ji0drl3mvxxwhfikxyg1ljwv8vjpr9npyp8qrj9swy7jjxzpw";
-      name = "kalgebra-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kalgebra-17.12.1.tar.xz";
+      sha256 = "10pn3b17ahxp99glza6yyj4fmn6f6mhjggfd1d612gj8jldqr7r4";
+      name = "kalgebra-17.12.1.tar.xz";
     };
   };
   kalzium = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kalzium-17.12.0.tar.xz";
-      sha256 = "0y7873q3zbqm3hgh3gglrdc0bad7pcjpv5fgdmxil3m6vand3kfl";
-      name = "kalzium-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kalzium-17.12.1.tar.xz";
+      sha256 = "13h4134w97dbsxrg4f6bgq5l14shlzg4djzwyiad4m892hmyrajn";
+      name = "kalzium-17.12.1.tar.xz";
     };
   };
   kamera = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kamera-17.12.0.tar.xz";
-      sha256 = "0n60ycp4ldrn07lci6a78i8g0y5j708s4kgdrh2sn2f91ppwr90c";
-      name = "kamera-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kamera-17.12.1.tar.xz";
+      sha256 = "19ps2p6cwhgfw9ll8gjjdq7k88srcixsfmfsqk8jvi9jpfqcw9mn";
+      name = "kamera-17.12.1.tar.xz";
     };
   };
   kanagram = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kanagram-17.12.0.tar.xz";
-      sha256 = "15v22d7jdjjlc8lyraiiwx29qv0xf94y30zb7r1p661b7l1zqba3";
-      name = "kanagram-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kanagram-17.12.1.tar.xz";
+      sha256 = "0pq0iwd7qrd5rc5jgm3ll2hgdxrjb6rq1qzz1175lj4b9ackn7ad";
+      name = "kanagram-17.12.1.tar.xz";
     };
   };
   kapman = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kapman-17.12.0.tar.xz";
-      sha256 = "10jwyr6dzryam720n53xmcky6a8dgvh9gpwl6c4lx68swq4s62hb";
-      name = "kapman-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kapman-17.12.1.tar.xz";
+      sha256 = "1d0a36jj1prp6zsxhzxz081w6wr5p7hb6lx687nfrqhbiqkr9059";
+      name = "kapman-17.12.1.tar.xz";
     };
   };
   kapptemplate = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kapptemplate-17.12.0.tar.xz";
-      sha256 = "17bkfnvaj23azra44rr9pf926nvwnsbzg5j23b65q83j6wd0k12w";
-      name = "kapptemplate-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kapptemplate-17.12.1.tar.xz";
+      sha256 = "1gcb8gc4x6f1brxqxdsppq61n8r20p9a0qq0pp8g88q1n5r3irpc";
+      name = "kapptemplate-17.12.1.tar.xz";
     };
   };
   kate = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kate-17.12.0.tar.xz";
-      sha256 = "18nygn4ibxii4va84jlxc93j8v6v1wiilbfhvri140wdlfqqs1bv";
-      name = "kate-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kate-17.12.1.tar.xz";
+      sha256 = "0rnkp197ranq3hi9scw1k1nmqj05fhnifyk9gjbg4mp8wwn3zgcv";
+      name = "kate-17.12.1.tar.xz";
     };
   };
   katomic = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/katomic-17.12.0.tar.xz";
-      sha256 = "1flkz4cvsrma12wyz84lcpirh1ns7ldn564asg25s7mffm2mlmni";
-      name = "katomic-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/katomic-17.12.1.tar.xz";
+      sha256 = "13xszrnc3bgz2vbzhhz00k1hzlzi7n7jvg61rjqg0frf0n4ccih0";
+      name = "katomic-17.12.1.tar.xz";
     };
   };
   kblackbox = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kblackbox-17.12.0.tar.xz";
-      sha256 = "0q9rk2cy75r9pbfl10plm4wbii3x8pp08g0kpyly20f8h4bmb5hd";
-      name = "kblackbox-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kblackbox-17.12.1.tar.xz";
+      sha256 = "1iish6qs2q7pn9y8k4v07gkyqs0jq6ppdvxc6jfrkzymcnnaq9by";
+      name = "kblackbox-17.12.1.tar.xz";
     };
   };
   kblocks = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kblocks-17.12.0.tar.xz";
-      sha256 = "08rq5crw9d3m231g8cpnrcd8628p4ci6abc32hkpbcd01qyjlvis";
-      name = "kblocks-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kblocks-17.12.1.tar.xz";
+      sha256 = "11kfm99hp6a4dp5q6bapq3axgkjmwcp1cd284plm3nxsd15sv87b";
+      name = "kblocks-17.12.1.tar.xz";
     };
   };
   kblog = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kblog-17.12.0.tar.xz";
-      sha256 = "16hqdsni76ajm8a00xplh4k3cjckykbnv3bbf90hamx5cm8ycdf3";
-      name = "kblog-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kblog-17.12.1.tar.xz";
+      sha256 = "1f7ygzb3acgjr1ax768cv94l3li8lbq6230lkgqz6lms3x9plpdc";
+      name = "kblog-17.12.1.tar.xz";
     };
   };
   kbounce = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kbounce-17.12.0.tar.xz";
-      sha256 = "1kgxl7nlr0j4y921bw1alrk40n3051bgcm08877iadna783j3xnd";
-      name = "kbounce-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kbounce-17.12.1.tar.xz";
+      sha256 = "18w0jxdfjkvrkz1g1k0f37ajjyxc7cazbp3qxg0m2pbrkllgs12v";
+      name = "kbounce-17.12.1.tar.xz";
     };
   };
   kbreakout = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kbreakout-17.12.0.tar.xz";
-      sha256 = "0pvz250z6h1x8mhdcgb662yhc6j6sxgr48r24j017q5k8r1pc2w5";
-      name = "kbreakout-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kbreakout-17.12.1.tar.xz";
+      sha256 = "166ck3z0x77p6n065q41fwj3lvxyzsshpgmi7xavbjgjl6cb941r";
+      name = "kbreakout-17.12.1.tar.xz";
     };
   };
   kbruch = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kbruch-17.12.0.tar.xz";
-      sha256 = "13brwkadwp92rwybxjcz3sb8iiy0rhykk2wlpn7jg8vfxi203v73";
-      name = "kbruch-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kbruch-17.12.1.tar.xz";
+      sha256 = "04ylr7jj1qz3clnavv195gqm4hi017jzrz3vbx0dg7jfqr9jvzxh";
+      name = "kbruch-17.12.1.tar.xz";
     };
   };
   kcachegrind = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcachegrind-17.12.0.tar.xz";
-      sha256 = "04ddsj0gsb7s967gn2g7018q2zl3lflybgkzq7rjkpbxyn3d503z";
-      name = "kcachegrind-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcachegrind-17.12.1.tar.xz";
+      sha256 = "1qiwv7xpcf01s08bm83n77nhwplg19dd0zaqcr6xagjhf9y165xf";
+      name = "kcachegrind-17.12.1.tar.xz";
     };
   };
   kcalc = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcalc-17.12.0.tar.xz";
-      sha256 = "04k369crs8nsz16dk4cwyx3l7nycypjc4xs9jzkjx9rl9k9vnrqr";
-      name = "kcalc-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcalc-17.12.1.tar.xz";
+      sha256 = "00asfczvfvfmfg0ffd0d2rh3nmqgzqf4f9bdkwq9z8gajfz3cjs1";
+      name = "kcalc-17.12.1.tar.xz";
     };
   };
   kcalcore = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcalcore-17.12.0.tar.xz";
-      sha256 = "1n5isq169dm3ngsnmwdhlcs2k4rp5zncv72vx0rb9p84skqn7xh4";
-      name = "kcalcore-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcalcore-17.12.1.tar.xz";
+      sha256 = "0zyf3r3zwivjzqag76pi9wrbvzqzbcnraajbb0xksf9ik53gk3pd";
+      name = "kcalcore-17.12.1.tar.xz";
     };
   };
   kcalutils = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcalutils-17.12.0.tar.xz";
-      sha256 = "19jwvakjiqwg3iakc8wgdw5fpyr2a2kpbxxsj9hf1ddi6wgq5hkq";
-      name = "kcalutils-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcalutils-17.12.1.tar.xz";
+      sha256 = "01djf24immjn62hxs2gsi5f27q54vh254wq3sqzgxz0vbfv97bza";
+      name = "kcalutils-17.12.1.tar.xz";
     };
   };
   kcharselect = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcharselect-17.12.0.tar.xz";
-      sha256 = "190dhqc121bs4s13y4zdxrlwid7p1sjqj2ggb2xma6fq67bbsc2g";
-      name = "kcharselect-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcharselect-17.12.1.tar.xz";
+      sha256 = "14bh4n4bqi5y7ya6xi7ykl398i2qdkmximp87r5qcimxgvxfczki";
+      name = "kcharselect-17.12.1.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcolorchooser-17.12.0.tar.xz";
-      sha256 = "17arn0fdqkb9ixhdxmh6sicp2cs6k8f5sg4jc4z0fi076ysxwnlb";
-      name = "kcolorchooser-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcolorchooser-17.12.1.tar.xz";
+      sha256 = "1aqzwbw7ajb5nzj2k107m32naj0c6nsdhzmg0w0wrd80fz2qnpx3";
+      name = "kcolorchooser-17.12.1.tar.xz";
     };
   };
   kcontacts = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcontacts-17.12.0.tar.xz";
-      sha256 = "0358zb2imdnlilhz58niysvpfd6l33fjyiplzjdibswq1ad8bbbl";
-      name = "kcontacts-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcontacts-17.12.1.tar.xz";
+      sha256 = "152a9bhyya4rigmydfh6x932pp3vi4i1zya5sdlg9vr045ljgzwk";
+      name = "kcontacts-17.12.1.tar.xz";
     };
   };
   kcron = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kcron-17.12.0.tar.xz";
-      sha256 = "092s5c4x59dflkgymk17pj7spzxl2vmiq76dr4d3ilh9w0yx77zl";
-      name = "kcron-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kcron-17.12.1.tar.xz";
+      sha256 = "0qzc8427l1hndisq163b4ppph8ividw38lxczirv186gm01xsgqk";
+      name = "kcron-17.12.1.tar.xz";
     };
   };
   kdav = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdav-17.12.0.tar.xz";
-      sha256 = "0cqshlidk4fbznpv5yk9ghmx7wxlmfmsd8w3pkqnbznzh2pd6zns";
-      name = "kdav-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdav-17.12.1.tar.xz";
+      sha256 = "09q1d0yzhwr4gr4xfp1zbmqbdhrw827y379blqg1351k8mxvfhzi";
+      name = "kdav-17.12.1.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdebugsettings-17.12.0.tar.xz";
-      sha256 = "076g2hymykm6dxln3llwfhayzrdswjy9cjdhwi70kxmw3xd1x3fl";
-      name = "kdebugsettings-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdebugsettings-17.12.1.tar.xz";
+      sha256 = "0ac8mnjm7mvk9988ds0kvgxnjfkpv8iiwgaccsykiqgpnk8dx7qh";
+      name = "kdebugsettings-17.12.1.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kde-dev-scripts-17.12.0.tar.xz";
-      sha256 = "0yl0xffgr94ymk5cw32z1y9ymn1rr9nyh9k3gip9aspi3rmrhw4r";
-      name = "kde-dev-scripts-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kde-dev-scripts-17.12.1.tar.xz";
+      sha256 = "1cxfjc4can7ggbrcdz03lsalq221fw5qmcw9y35kqs504wgc0g1w";
+      name = "kde-dev-scripts-17.12.1.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kde-dev-utils-17.12.0.tar.xz";
-      sha256 = "0qf1mpp4cq1gdhd29d5v2lvcdsi8k9xivqly1jha96b0wgziqqwq";
-      name = "kde-dev-utils-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kde-dev-utils-17.12.1.tar.xz";
+      sha256 = "0mnk6zzq0xa3fd32c46gyjsqsxji5p7ky5g7bly2myhl7f03hnc0";
+      name = "kde-dev-utils-17.12.1.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdeedu-data-17.12.0.tar.xz";
-      sha256 = "0fpxhz1pj1lz2b2l45ivmlr36hayj4h1g6b0960wavmhdfacr0pi";
-      name = "kdeedu-data-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdeedu-data-17.12.1.tar.xz";
+      sha256 = "0i917gys8bpsmswm7rp2idbrwv5470cvp4xa0wxfnnq0y6nxj0w3";
+      name = "kdeedu-data-17.12.1.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdegraphics-mobipocket-17.12.0.tar.xz";
-      sha256 = "1015nd0cn1mbak68h0gl2hsax6angwxvssa8j8wsv96rnjfpds9f";
-      name = "kdegraphics-mobipocket-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdegraphics-mobipocket-17.12.1.tar.xz";
+      sha256 = "09bh0qjzr27zkvz5cyrxpx5pkz9fldr2yxzc1f3hxs2fmqgj7rc6";
+      name = "kdegraphics-mobipocket-17.12.1.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdegraphics-thumbnailers-17.12.0.tar.xz";
-      sha256 = "1p0jj4j28rab2m68zaiqfkz5h65ar99v5qd7v3jj7yqkgimiqrkh";
-      name = "kdegraphics-thumbnailers-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdegraphics-thumbnailers-17.12.1.tar.xz";
+      sha256 = "0fm8vsbmaxibjlkjkbic7b8x3xrz8nrjn8r8ps4mka4hnsmkk2b9";
+      name = "kdegraphics-thumbnailers-17.12.1.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdenetwork-filesharing-17.12.0.tar.xz";
-      sha256 = "0hhgxmsnjxv99qjbgyw0fli9mxffbk0i4lnmzla186i3wbbq0fng";
-      name = "kdenetwork-filesharing-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdenetwork-filesharing-17.12.1.tar.xz";
+      sha256 = "10d0ayd3krkac0249smnxn8jfyj9rfy1jjx0d2sqs28jhq5z8892";
+      name = "kdenetwork-filesharing-17.12.1.tar.xz";
     };
   };
   kdenlive = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdenlive-17.12.0.tar.xz";
-      sha256 = "1jn8bbsdishccdp7lqqyr9y7wcw7rq4gsisp3cjkdbzg44ahjmnp";
-      name = "kdenlive-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdenlive-17.12.1.tar.xz";
+      sha256 = "0rv52w6kccsz6796nhn5hw0x5x2jjwx7y8jxmglc7jbdlsf90bj1";
+      name = "kdenlive-17.12.1.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdepim-addons-17.12.0.tar.xz";
-      sha256 = "0z13271dwavf4fiixbxc17l4iajk5dyfnfmjgdq95cpfajk5zchs";
-      name = "kdepim-addons-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdepim-addons-17.12.1.tar.xz";
+      sha256 = "19sn4j4ks5iqmcgnir1p2hgzvgncy2iqdvwq7p4ns7hy35bl59n3";
+      name = "kdepim-addons-17.12.1.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdepim-apps-libs-17.12.0.tar.xz";
-      sha256 = "19ml929qzxzdm3rgnvqni63xq4h692wwr3gnh8x3m32gdc1shslx";
-      name = "kdepim-apps-libs-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdepim-apps-libs-17.12.1.tar.xz";
+      sha256 = "1xy7wcz4wk9qcgmss3xfbkhyhvfp31c13n1wj7a4ar724s35sja9";
+      name = "kdepim-apps-libs-17.12.1.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdepim-runtime-17.12.0.tar.xz";
-      sha256 = "1xxka2hi0ih8g4lxdga47zix3hf3krdh9rf5bvmpj7z1j317zvnp";
-      name = "kdepim-runtime-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdepim-runtime-17.12.1.tar.xz";
+      sha256 = "0k2b52smz68b9ijcdawimnh471zzadqnfxhvkvprkah952p23z32";
+      name = "kdepim-runtime-17.12.1.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdesdk-kioslaves-17.12.0.tar.xz";
-      sha256 = "020a7d4k5901rpwxibm4ncm8vdncyranp8bmajzq4d3x1q2i63x8";
-      name = "kdesdk-kioslaves-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdesdk-kioslaves-17.12.1.tar.xz";
+      sha256 = "07zv4xkgqpirc0jzidbv0nc5bgqn5sywz9lvgs2v73v1pz1gy13m";
+      name = "kdesdk-kioslaves-17.12.1.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdesdk-thumbnailers-17.12.0.tar.xz";
-      sha256 = "11fmy2g1nhzgv158vhc1x57is4qjhkv4gkkafnmvww3cj2alsipx";
-      name = "kdesdk-thumbnailers-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdesdk-thumbnailers-17.12.1.tar.xz";
+      sha256 = "0r2dpin3cf19qii0sfl4s8pj99n0fsxgc1l1lh3bnm94z7myld2c";
+      name = "kdesdk-thumbnailers-17.12.1.tar.xz";
     };
   };
   kdf = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdf-17.12.0.tar.xz";
-      sha256 = "1g55wzjwyi3x1bfr4vpv4rbiah3fb5cdqx4h4cb4pxi7438hifbg";
-      name = "kdf-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdf-17.12.1.tar.xz";
+      sha256 = "0jk9i94mc0jb08z4vnnr3m6mlih6y877hll42p0iywliwsbnyz21";
+      name = "kdf-17.12.1.tar.xz";
     };
   };
   kdialog = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdialog-17.12.0.tar.xz";
-      sha256 = "1n1466qsgcj0x9z1745pvqcyljz3215kz71jd9ckghz8v3xllyrw";
-      name = "kdialog-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdialog-17.12.1.tar.xz";
+      sha256 = "075xhg3bzyxaanixlzr740km2z84csx4jbq37gijdz6rllnxjxwl";
+      name = "kdialog-17.12.1.tar.xz";
     };
   };
   kdiamond = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kdiamond-17.12.0.tar.xz";
-      sha256 = "1x08y561l3qwnwwx4wp7j4y26cv0g102csm9zgy8pwp32r74c7my";
-      name = "kdiamond-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kdiamond-17.12.1.tar.xz";
+      sha256 = "08qw7gry0zdrslq5dpzm45blcr951xnrgfs75jpw3f7g9xy042kx";
+      name = "kdiamond-17.12.1.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/keditbookmarks-17.12.0.tar.xz";
-      sha256 = "0kpm9a3b7ylf0admyfll7ysjmn76gihgh1d0faxvcdg099f19n2z";
-      name = "keditbookmarks-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/keditbookmarks-17.12.1.tar.xz";
+      sha256 = "1ml3bl6f24c6cs4hfa87rvyax36wcjxkh94iy5xwlhfd176qcjnn";
+      name = "keditbookmarks-17.12.1.tar.xz";
     };
   };
   kfind = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kfind-17.12.0.tar.xz";
-      sha256 = "066780dnn031ppavin14jikxs8v1qv5b5hvxxdbfhay01gmj6fzy";
-      name = "kfind-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kfind-17.12.1.tar.xz";
+      sha256 = "0z97w4p86ylkndq12dphpfa0r10ld2b5fvcj1xdfa9cic14lgfxk";
+      name = "kfind-17.12.1.tar.xz";
     };
   };
   kfloppy = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kfloppy-17.12.0.tar.xz";
-      sha256 = "0q61b8yw69gf9ssxkvisnk5i2f9plsxybdnzx6pfv6fxi427pv69";
-      name = "kfloppy-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kfloppy-17.12.1.tar.xz";
+      sha256 = "11gc0v1nkwg6f334ydsh289s5bgxr7ccdybbw3zq16q0vih9px3a";
+      name = "kfloppy-17.12.1.tar.xz";
     };
   };
   kfourinline = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kfourinline-17.12.0.tar.xz";
-      sha256 = "0gs5lpbv4vwknkj90i874ylmanc5lw5dx0hibg9khadqv7qgj1cr";
-      name = "kfourinline-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kfourinline-17.12.1.tar.xz";
+      sha256 = "0rb6z0siw8yhf4w3m9hrkv6csm4vdr8qj7754c41fqkrnlfa8w96";
+      name = "kfourinline-17.12.1.tar.xz";
     };
   };
   kgeography = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kgeography-17.12.0.tar.xz";
-      sha256 = "14i0bpncqgldg7sviyqjhv2nw81g5niidvm15d3n4v5p2msabvv4";
-      name = "kgeography-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kgeography-17.12.1.tar.xz";
+      sha256 = "1v6xyqv8d4faj0ix7jwq8ralr8s8vi8ryn6hy1i4lj3a06mvgk5z";
+      name = "kgeography-17.12.1.tar.xz";
     };
   };
   kget = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kget-17.12.0.tar.xz";
-      sha256 = "17al8j2dw0hdsrpgjbz4j8qgxqsj8asy9s4pqb5ks34an2vb7bp3";
-      name = "kget-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kget-17.12.1.tar.xz";
+      sha256 = "1n6z92fcbvnvzk3wwpfrf8ycx3kv8vnybpay6hmr63vnbgn7bssw";
+      name = "kget-17.12.1.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kgoldrunner-17.12.0.tar.xz";
-      sha256 = "0cm6rw2ar2j7xpnzrih39rrjky2cv6s6samqv2bfal7l7ra6ad3h";
-      name = "kgoldrunner-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kgoldrunner-17.12.1.tar.xz";
+      sha256 = "01c2439a7vic3nxhnzhjph3qnfp6qm7yv6qcanxaf2jy7idbm5zq";
+      name = "kgoldrunner-17.12.1.tar.xz";
     };
   };
   kgpg = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kgpg-17.12.0.tar.xz";
-      sha256 = "1mabbarra8kca0r72pacbrgp3pcbb94ycm7z2sb65gd8d0qily7k";
-      name = "kgpg-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kgpg-17.12.1.tar.xz";
+      sha256 = "1h82gx0y7vm3n7idhqdawns47fmjv6szz3qivds4jj0wx9z2gc9f";
+      name = "kgpg-17.12.1.tar.xz";
     };
   };
   khangman = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/khangman-17.12.0.tar.xz";
-      sha256 = "09n62lkxrryvq36hmcygi4mdiy0r1ydql9khv3yz1p2zfz81qmwg";
-      name = "khangman-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/khangman-17.12.1.tar.xz";
+      sha256 = "1a5ifxm2flkbxy1lqvkaz48ff57yvhqm49j3l637q60i7v2gd75q";
+      name = "khangman-17.12.1.tar.xz";
     };
   };
   khelpcenter = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/khelpcenter-17.12.0.tar.xz";
-      sha256 = "0mcw60w3d93zgncvakzdds3mazw7ck469i20x4wwv6cd98cg1f7k";
-      name = "khelpcenter-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/khelpcenter-17.12.1.tar.xz";
+      sha256 = "0y7axdqfmbd2sas5c6ncsi6bpbh95mgymsbpvp2gv7r7d3p11irj";
+      name = "khelpcenter-17.12.1.tar.xz";
     };
   };
   kholidays = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kholidays-17.12.0.tar.xz";
-      sha256 = "1m6vh2f0mm71jhbil0ck31axvhbxqpibzpf7x82fcrwmgvwjlzyg";
-      name = "kholidays-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kholidays-17.12.1.tar.xz";
+      sha256 = "0595d7wbnz8kyq1bnivdrp20lwdp8ykvdll1fmb0fgm4q24z0cl8";
+      name = "kholidays-17.12.1.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kidentitymanagement-17.12.0.tar.xz";
-      sha256 = "1jdlnjzabpfsbxp0yv1xanhp4hbigj7z80qsi0h27b3k0h3i4i8p";
-      name = "kidentitymanagement-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kidentitymanagement-17.12.1.tar.xz";
+      sha256 = "1hz1zawc3zmbj0ylhxc4p1qgffpjbpvzhj5mi4b5zvi0nblqsnk6";
+      name = "kidentitymanagement-17.12.1.tar.xz";
     };
   };
   kig = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kig-17.12.0.tar.xz";
-      sha256 = "06f5dcwqf012a4rszyf4mxjaaj4g35kn30pklsvb7kvdd2ybnmcf";
-      name = "kig-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kig-17.12.1.tar.xz";
+      sha256 = "0nvsz4q51bjr380w8gfzfahigpxyap7bf54lnllhfbad673b897d";
+      name = "kig-17.12.1.tar.xz";
     };
   };
   kigo = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kigo-17.12.0.tar.xz";
-      sha256 = "0zrl0js6zj41ag9xp65kzmmli6phqps6w7a0sbg8h7qd0m1ml1v7";
-      name = "kigo-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kigo-17.12.1.tar.xz";
+      sha256 = "01f0l6fs12v5m88hc9g788mq4k61irgdnf47h7hln4k62rn7yfp9";
+      name = "kigo-17.12.1.tar.xz";
     };
   };
   killbots = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/killbots-17.12.0.tar.xz";
-      sha256 = "1594mdzdj9754gb26smains54lf1xs7mdxkx716cqjkm9fs7vv3s";
-      name = "killbots-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/killbots-17.12.1.tar.xz";
+      sha256 = "16x72i36vy8a2r7bsg5qmg7bs91cxk3r1yhk8ch8666jl8jvxlnx";
+      name = "killbots-17.12.1.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kimagemapeditor-17.12.0.tar.xz";
-      sha256 = "0dd0yg29r6cada1arm2b7ihjxc015hd56dzygc66cxy0ni8cxmyn";
-      name = "kimagemapeditor-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kimagemapeditor-17.12.1.tar.xz";
+      sha256 = "0zhrfr17596swxp7g53y74kh3pndgpjk8lrxfhpvxn45628wzb62";
+      name = "kimagemapeditor-17.12.1.tar.xz";
     };
   };
   kimap = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kimap-17.12.0.tar.xz";
-      sha256 = "08hh5phcj33sni2bz8jqcip7ilvv9q0i0m4wxnlawli2wxkpzab5";
-      name = "kimap-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kimap-17.12.1.tar.xz";
+      sha256 = "1isga4zz98qcgfhvvjmkm0fv8fm27japzc69il814bypd49bkvmb";
+      name = "kimap-17.12.1.tar.xz";
     };
   };
   kio-extras = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kio-extras-17.12.0.tar.xz";
-      sha256 = "07jj8fhvyl84y8b9q4vc2lha4fin44qjr77iynif4l79g98ns5ls";
-      name = "kio-extras-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kio-extras-17.12.1.tar.xz";
+      sha256 = "0vqzvd9linv6y6pfqdi9az79d9294wadz96pr03zwhbak0z5bw65";
+      name = "kio-extras-17.12.1.tar.xz";
     };
   };
   kiriki = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kiriki-17.12.0.tar.xz";
-      sha256 = "0q7av2ff41vlnpb5p0zi1arzwc6568ddq98lypkkm376rjg47759";
-      name = "kiriki-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kiriki-17.12.1.tar.xz";
+      sha256 = "08xhsdxz0w0qw155zasyq49r1hfqqrbk916lxilmqgkxqww53wgw";
+      name = "kiriki-17.12.1.tar.xz";
     };
   };
   kiten = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kiten-17.12.0.tar.xz";
-      sha256 = "004x368gnw4x79q0g2c3xk4xj1qfqs9l9la46051kapbr96qkjgl";
-      name = "kiten-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kiten-17.12.1.tar.xz";
+      sha256 = "1mrlj80m1g7r9wwmyrz7iq0lz5lmx56h8fzwcg4nkpim571cn6ch";
+      name = "kiten-17.12.1.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kjumpingcube-17.12.0.tar.xz";
-      sha256 = "12w7grdiddgk6k6qliw2n7b6smfw16ba4scmdy047ckfdajxm73f";
-      name = "kjumpingcube-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kjumpingcube-17.12.1.tar.xz";
+      sha256 = "04bzxq4r7jr776g7hyf2wm08y7j9y5wy0c2war7mn2nc8an2rnna";
+      name = "kjumpingcube-17.12.1.tar.xz";
     };
   };
   kldap = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kldap-17.12.0.tar.xz";
-      sha256 = "18bx8fsamz6p791nmmgpd25rhy5zwb15hwkf0qsfyvxkygpw5jvv";
-      name = "kldap-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kldap-17.12.1.tar.xz";
+      sha256 = "0gn84blvrfspvw4gaqisrsdxp2051j5xva00cw3lv9n0vyrq8vqf";
+      name = "kldap-17.12.1.tar.xz";
     };
   };
   kleopatra = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kleopatra-17.12.0.tar.xz";
-      sha256 = "1dkgby8v7dxy4h69hm2j46ch3599drdj9p8x0da184d9isvjzyc2";
-      name = "kleopatra-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kleopatra-17.12.1.tar.xz";
+      sha256 = "1rzil9m982iilwpz8qi6j8brrwvzcdrmzldrwaqdpa1v56sjq5f0";
+      name = "kleopatra-17.12.1.tar.xz";
     };
   };
   klettres = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/klettres-17.12.0.tar.xz";
-      sha256 = "1wfihmsx6sb3d2d8y6m5v1x17sraw8ql63qjprf80nzdrg5c1hyf";
-      name = "klettres-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/klettres-17.12.1.tar.xz";
+      sha256 = "1ibrkwy9bb60cilmnv46zhw0zl4lv8sn9wddjg53havh38rwjgwc";
+      name = "klettres-17.12.1.tar.xz";
     };
   };
   klickety = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/klickety-17.12.0.tar.xz";
-      sha256 = "1s6bj19z9vvqcv8pwx5ja38mwpw05vkbfbfaay55y5ssxq8wvdfm";
-      name = "klickety-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/klickety-17.12.1.tar.xz";
+      sha256 = "09d8mkca0p5fp93i5w30zbvz746j7cvz11wrscjbg2n6vi36pcbd";
+      name = "klickety-17.12.1.tar.xz";
     };
   };
   klines = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/klines-17.12.0.tar.xz";
-      sha256 = "1abwgyfm0qhwy07zbjs8pbq2s3m0kbwlmpfah3g4cvjq0b2i0wch";
-      name = "klines-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/klines-17.12.1.tar.xz";
+      sha256 = "0b9srbianz3c5knbm9cwn9f5i88pg5v5gc1fnz1vgir2izlyx5pg";
+      name = "klines-17.12.1.tar.xz";
     };
   };
   kmag = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmag-17.12.0.tar.xz";
-      sha256 = "0i8h8c4ajvri4chwl3whmbcikrqkx32ijgkxihlmfk1s1h3hiqj5";
-      name = "kmag-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmag-17.12.1.tar.xz";
+      sha256 = "04z02kyaf5xfb8j4fxq1i5b08hvl2j9dbik2liiykzdhv5kn8di8";
+      name = "kmag-17.12.1.tar.xz";
     };
   };
   kmahjongg = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmahjongg-17.12.0.tar.xz";
-      sha256 = "0cqgjnm12g7c5dagd6677a1bbcj8y4ccn38bv624zc8444nm3n6y";
-      name = "kmahjongg-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmahjongg-17.12.1.tar.xz";
+      sha256 = "1d46d8dpx969sih2dlc6qf3kiqj9ry7w8jgqczsjnm1irh6l7gqd";
+      name = "kmahjongg-17.12.1.tar.xz";
     };
   };
   kmail = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmail-17.12.0.tar.xz";
-      sha256 = "1bykjx68d2fnspv0if8sqhgz3bg3fh0hhsmhsanrl5zkbswi2krp";
-      name = "kmail-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmail-17.12.1.tar.xz";
+      sha256 = "0dfzgf0mpjanq43fwlv4165ggxi1iqv8dfxpgdf8vg1l8ckb86p0";
+      name = "kmail-17.12.1.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmail-account-wizard-17.12.0.tar.xz";
-      sha256 = "0mz5jkxqn2vd5py1ndf9ly02a9ixmah6z360y021bhl55zdh96z6";
-      name = "kmail-account-wizard-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmail-account-wizard-17.12.1.tar.xz";
+      sha256 = "0swilpfry4fqkjpd4hwqxycxy2655znphppp67h5fjrnjbvpkyfv";
+      name = "kmail-account-wizard-17.12.1.tar.xz";
     };
   };
   kmailtransport = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmailtransport-17.12.0.tar.xz";
-      sha256 = "06izygskzkgcz3aaadnd33dbk26n0nrk6nvy3bic7g1p7s26qf9m";
-      name = "kmailtransport-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmailtransport-17.12.1.tar.xz";
+      sha256 = "1yxxj93lxfb068z5f5dhz85jy3f0a76zifvxgh8ph05n2kr23rq3";
+      name = "kmailtransport-17.12.1.tar.xz";
     };
   };
   kmbox = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmbox-17.12.0.tar.xz";
-      sha256 = "1nwnygb483r9sfxa67g6s6z1ix4nwx6cy6jq2i7sbzcxzv7qyxga";
-      name = "kmbox-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmbox-17.12.1.tar.xz";
+      sha256 = "12ds7kzrjb885ip73drd9q40gb59d8yhr3y8pdkmz048z7495dh9";
+      name = "kmbox-17.12.1.tar.xz";
     };
   };
   kmime = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmime-17.12.0.tar.xz";
-      sha256 = "0fyfjc6l1jqs5m0pvk12714b5hjdkd4rsbk5b8i2pxddlqxa0m8x";
-      name = "kmime-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmime-17.12.1.tar.xz";
+      sha256 = "1659ri4fxmfnkfa6nqbhkvpj349ynhcl254hwp43pngf1zmk280x";
+      name = "kmime-17.12.1.tar.xz";
     };
   };
   kmines = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmines-17.12.0.tar.xz";
-      sha256 = "0cv0rby602c32zpcprp9fvx3w8pijzavsmmnwma6kk289bmw8klm";
-      name = "kmines-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmines-17.12.1.tar.xz";
+      sha256 = "0dhwda6gkjix0lmb3wcz6ds8fglzw7i8wg85a2ij6amc6am9014j";
+      name = "kmines-17.12.1.tar.xz";
     };
   };
   kmix = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmix-17.12.0.tar.xz";
-      sha256 = "18g7hwz0p496bcvdxpa9n82wgs9a2xplrkk4jhx0svh2wd0zihj0";
-      name = "kmix-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmix-17.12.1.tar.xz";
+      sha256 = "1xf46qjn6ax5w8z7l78wcw4k4j59c40vncmrpqdb62kmr4zi0m7q";
+      name = "kmix-17.12.1.tar.xz";
     };
   };
   kmousetool = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmousetool-17.12.0.tar.xz";
-      sha256 = "0kzkpq2nc961pik8kw4cdd3k9wad40bczgaz9k5iwxxwwk3b8wl0";
-      name = "kmousetool-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmousetool-17.12.1.tar.xz";
+      sha256 = "1qbxq4b892i4ssjbky0i5jk96q8zs4lr859y3190kz538g5jakh0";
+      name = "kmousetool-17.12.1.tar.xz";
     };
   };
   kmouth = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmouth-17.12.0.tar.xz";
-      sha256 = "1npzrfiddy5frnga20xiqblzfn0mk9xfdq60l2xi9wanlbbhfi2x";
-      name = "kmouth-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmouth-17.12.1.tar.xz";
+      sha256 = "1yn510zhcw9kw0qcy21k85ryhki56lvgzgzq2hjqbjq0ymzpmlmp";
+      name = "kmouth-17.12.1.tar.xz";
     };
   };
   kmplot = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kmplot-17.12.0.tar.xz";
-      sha256 = "1z8i1klj8irix7nylkqfchwryk1h5il7snlgmndcfkyd71yhb71k";
-      name = "kmplot-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kmplot-17.12.1.tar.xz";
+      sha256 = "06ybsjl9m9awjb70inm7i2hg92p34gqmb4vc5sn8jm2ckm5qsgc6";
+      name = "kmplot-17.12.1.tar.xz";
     };
   };
   knavalbattle = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/knavalbattle-17.12.0.tar.xz";
-      sha256 = "1bw7l197690rq9m347nk79rrgdfyap436l01m45y9bkyk0lxmgk8";
-      name = "knavalbattle-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/knavalbattle-17.12.1.tar.xz";
+      sha256 = "1yzf70lnjvyk63bv88ycjcwxnbwp0wh2lifqq7m34n3c51ifhd5g";
+      name = "knavalbattle-17.12.1.tar.xz";
     };
   };
   knetwalk = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/knetwalk-17.12.0.tar.xz";
-      sha256 = "0hax9p3lypaqqvvgyjp8082bvaz6fp8nsbgm0qicl55j5ah9gzjs";
-      name = "knetwalk-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/knetwalk-17.12.1.tar.xz";
+      sha256 = "078gzqyq33val8kvsfw63r0jhnh8q2lwv7p11a8z2qy44cp0bg25";
+      name = "knetwalk-17.12.1.tar.xz";
     };
   };
   knotes = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/knotes-17.12.0.tar.xz";
-      sha256 = "1awmn4drm0vb8ppabc9ljcwpbvrmvziib82ik46g5lsdg0bd1xl0";
-      name = "knotes-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/knotes-17.12.1.tar.xz";
+      sha256 = "16bjbxc5l3nxcw6k7csq0phr2hamk4ps1b367s8j6x5w81y3gypw";
+      name = "knotes-17.12.1.tar.xz";
     };
   };
   kolf = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kolf-17.12.0.tar.xz";
-      sha256 = "03hxknch0mjwmmgjqgg1wn27mz3d4zrsppmajxkm1mafr517gx5n";
-      name = "kolf-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kolf-17.12.1.tar.xz";
+      sha256 = "0sgn5702rf3kmflrb0dxlgvx0lb7ajfyq6izzqh147kkp9s8h44i";
+      name = "kolf-17.12.1.tar.xz";
     };
   };
   kollision = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kollision-17.12.0.tar.xz";
-      sha256 = "13wg2j3pdr5qlwp1hcqfxamxfdx6ppdr4ccvbabn6s8w7n73cm02";
-      name = "kollision-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kollision-17.12.1.tar.xz";
+      sha256 = "08px3m7jl78cg4mbsfwp4xa0fm7kp0p12zb973iy2ipqnhp1wkqp";
+      name = "kollision-17.12.1.tar.xz";
     };
   };
   kolourpaint = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kolourpaint-17.12.0.tar.xz";
-      sha256 = "1pcld1anafnb9s7dvm1kzr1wbhf9728z4v1pk44n9grqas8p3z5l";
-      name = "kolourpaint-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kolourpaint-17.12.1.tar.xz";
+      sha256 = "1cdz7dhjmg757y70lzsxzsn1k2ih2q89vdcy8vgwggx9b47xgbar";
+      name = "kolourpaint-17.12.1.tar.xz";
     };
   };
   kompare = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kompare-17.12.0.tar.xz";
-      sha256 = "1aiiw11g7ipfsil7wfaabqr1y9k31s3l1swhhx4chcdri2d00gwc";
-      name = "kompare-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kompare-17.12.1.tar.xz";
+      sha256 = "09w9g20hkgnvdv7g27pmw3kb82f52ia30fbg9dswbv5snjr82db3";
+      name = "kompare-17.12.1.tar.xz";
     };
   };
   konqueror = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/konqueror-17.12.0.tar.xz";
-      sha256 = "19ypj6kgawvn5jkz73l4j54lpjm9ldikl3i35nc1xp0pzgd6vkjy";
-      name = "konqueror-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/konqueror-17.12.1.tar.xz";
+      sha256 = "0nfsfzyzd27m9sxrs2yx2rywkj31ip0qkna5frflsh4fa13jbnjw";
+      name = "konqueror-17.12.1.tar.xz";
     };
   };
   konquest = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/konquest-17.12.0.tar.xz";
-      sha256 = "0p5d0bzzpnqnnqvxryn5l1a5gf3w50fihm777607q74mvx4m2h1l";
-      name = "konquest-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/konquest-17.12.1.tar.xz";
+      sha256 = "1yph9hp40v1z9kfz7n72hi7y17fbrsgfn7jqdyk0dc7j3ldhji5y";
+      name = "konquest-17.12.1.tar.xz";
     };
   };
   konsole = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/konsole-17.12.0.tar.xz";
-      sha256 = "0hazq3yjsw9f4vg9dksasvslhldcyn9zl17fn46ldw44dp9y5imd";
-      name = "konsole-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/konsole-17.12.1.tar.xz";
+      sha256 = "0k8d5am4qb5p1w02fbn164ffwlg1mg5hjxh5848dvrip8gxhhq40";
+      name = "konsole-17.12.1.tar.xz";
     };
   };
   kontact = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kontact-17.12.0.tar.xz";
-      sha256 = "0spryq6m9hvljn3s55ahlacsqymrf1yv149imhalkfr26h3zqsna";
-      name = "kontact-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kontact-17.12.1.tar.xz";
+      sha256 = "1ml71112422sggpi7y3lyn0gs374k99hpy9g4991vsyx53z5yn53";
+      name = "kontact-17.12.1.tar.xz";
     };
   };
   kontactinterface = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kontactinterface-17.12.0.tar.xz";
-      sha256 = "15fhrq4hfxi84zw2gm0i1wq9inxxaaic64z71zvaw0wv4hf9js9b";
-      name = "kontactinterface-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kontactinterface-17.12.1.tar.xz";
+      sha256 = "13a898b60mfbi6ara411ns0b7r57vfsq3wbdkq2c6fag5jsafaxl";
+      name = "kontactinterface-17.12.1.tar.xz";
     };
   };
   korganizer = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/korganizer-17.12.0.tar.xz";
-      sha256 = "0s7j2myr873rajmn49kd1lm99a7gcj65ajqz75l207cvni9z2ydl";
-      name = "korganizer-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/korganizer-17.12.1.tar.xz";
+      sha256 = "0qrqmiv86f17w8ycfxk8dj3r5ajzyp667kd8cq9yz9xzzf76xhlh";
+      name = "korganizer-17.12.1.tar.xz";
     };
   };
   kpat = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kpat-17.12.0.tar.xz";
-      sha256 = "1zzhzsx6kpaqvawihyd8lascig1m0f5rh41b38jbvcc9ihfknwhp";
-      name = "kpat-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kpat-17.12.1.tar.xz";
+      sha256 = "1f12jad1439zbrmya1hwbfsz6mxgjncchy94a1ynic5p8ixmja32";
+      name = "kpat-17.12.1.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kpimtextedit-17.12.0.tar.xz";
-      sha256 = "07092z46r94hh5r5qxpwfqzinmaqnanv3ah220cckp8axv04njrm";
-      name = "kpimtextedit-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kpimtextedit-17.12.1.tar.xz";
+      sha256 = "08qcrd6ii0hp8afjwk2g64lvxyndy36lnzklc8hszls82h5qablp";
+      name = "kpimtextedit-17.12.1.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kqtquickcharts-17.12.0.tar.xz";
-      sha256 = "02vf68nnixvsqg14gp5ddif20rp2b6ag1amr91zp8ymw9vpaqsfg";
-      name = "kqtquickcharts-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kqtquickcharts-17.12.1.tar.xz";
+      sha256 = "09ppnv95dxrl1wr4h9kmxjhrj8q3h40jjjz68k3d9nzhzb1lz7vi";
+      name = "kqtquickcharts-17.12.1.tar.xz";
     };
   };
   krdc = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/krdc-17.12.0.tar.xz";
-      sha256 = "07ggwr59y71bkkd83v2ilhm4vkn6fhwjki9svsm1f366x8fhsjx6";
-      name = "krdc-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/krdc-17.12.1.tar.xz";
+      sha256 = "1hs7f55s8r6f9h1f5g357zvdzn1dgw5y9pih9n3yxa2522bh0j7r";
+      name = "krdc-17.12.1.tar.xz";
     };
   };
   kreversi = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kreversi-17.12.0.tar.xz";
-      sha256 = "0b4ibgyra929vy0ml2j8qrh731gbnrwzy213qsrj19ax7rdbg242";
-      name = "kreversi-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kreversi-17.12.1.tar.xz";
+      sha256 = "0vgxwv0cpnpr4q2fdgc1nsrxrac59db558gwbw706a2yh3bn69dk";
+      name = "kreversi-17.12.1.tar.xz";
     };
   };
   krfb = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/krfb-17.12.0.tar.xz";
-      sha256 = "10m6xsbs8qbzx9gsb754gydvnylrnq9d6kfbb4m2zz2fpqp4pf36";
-      name = "krfb-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/krfb-17.12.1.tar.xz";
+      sha256 = "101h35f8vk3fgbjpw3f32cs6nc184z43qd3q345cq564cmh6h7z3";
+      name = "krfb-17.12.1.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kross-interpreters-17.12.0.tar.xz";
-      sha256 = "1bzwq47dz00ap42z3060b7jnshjajscc3c0wzbdhy1a4dyw51845";
-      name = "kross-interpreters-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kross-interpreters-17.12.1.tar.xz";
+      sha256 = "1n9y7ynnkg8h61kyv894bwja3i2z1a5h2542flriny9788xfwwp0";
+      name = "kross-interpreters-17.12.1.tar.xz";
     };
   };
   kruler = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kruler-17.12.0.tar.xz";
-      sha256 = "1234ixmjvd193lhw5k5s56mp9mzazy3dkhr0gs8nnqxr3rnzk76j";
-      name = "kruler-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kruler-17.12.1.tar.xz";
+      sha256 = "0yxyqrz901fimdqap20rdarikdlcd9rlxmsl7dbfgrgjygxdhwlf";
+      name = "kruler-17.12.1.tar.xz";
     };
   };
   kshisen = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kshisen-17.12.0.tar.xz";
-      sha256 = "0cibkb65sg0nrv8xld5x30jdbkbvz473hk3dsf6ag206cya21k4s";
-      name = "kshisen-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kshisen-17.12.1.tar.xz";
+      sha256 = "1sx1dcjg1pbww3xx3r8ackswp61nmlawi5nf38ppgnpmcgz3b7md";
+      name = "kshisen-17.12.1.tar.xz";
     };
   };
   ksirk = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksirk-17.12.0.tar.xz";
-      sha256 = "1jp15l6j1cds282vz4yr1c8aq33q9zim9plhk3l56i1pbqsiwm4j";
-      name = "ksirk-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksirk-17.12.1.tar.xz";
+      sha256 = "112m9liq8xfjqnz0fbb7qpi54vys4mcp3i0zvph8i7aidqch6jbk";
+      name = "ksirk-17.12.1.tar.xz";
     };
   };
   ksmtp = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksmtp-17.12.0.tar.xz";
-      sha256 = "0kii3ikf18bqzyxzw48qymrafnwxz2761i9vgfbnsl55v96jwjyq";
-      name = "ksmtp-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksmtp-17.12.1.tar.xz";
+      sha256 = "11y0pwfy2pzjj678b53x222x0vzbxsng8j936s4afy1dbpx66ms2";
+      name = "ksmtp-17.12.1.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksnakeduel-17.12.0.tar.xz";
-      sha256 = "0ial173raw00kv5l6ysb3y0s6fvazy9zvgmqllxsaqsbdc5pamk4";
-      name = "ksnakeduel-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksnakeduel-17.12.1.tar.xz";
+      sha256 = "1py4zcn311kh4kjzmwrviy91i9gj94fivdqyvfhzkbis59hwvnf4";
+      name = "ksnakeduel-17.12.1.tar.xz";
     };
   };
   kspaceduel = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kspaceduel-17.12.0.tar.xz";
-      sha256 = "0azf2dq8mpabqq29fcmp660hvp5ziq1c63ypby4r60cw07a224qg";
-      name = "kspaceduel-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kspaceduel-17.12.1.tar.xz";
+      sha256 = "16flrinzg2pysgab2mygijc9pb96ps28pk4ybnxc5bswzhkbhqyz";
+      name = "kspaceduel-17.12.1.tar.xz";
     };
   };
   ksquares = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksquares-17.12.0.tar.xz";
-      sha256 = "1lv1bxn6p5d08r7a4w03kr12z518xjr1v74vj0lmyhrx234kzbn4";
-      name = "ksquares-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksquares-17.12.1.tar.xz";
+      sha256 = "0ma162lsh0vgis1qgsbav6w3v628s29mj4hgs05hlhl576f7h1zw";
+      name = "ksquares-17.12.1.tar.xz";
     };
   };
   ksudoku = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksudoku-17.12.0.tar.xz";
-      sha256 = "0bwr93lc2fp25qdzz0d45zya9cqkxq0jmfmbncvz3j4229dlgz71";
-      name = "ksudoku-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksudoku-17.12.1.tar.xz";
+      sha256 = "16d2r0vwy1yzwlkvwq98by35zpg6w35j2npfzacjzmy5xxq2k63m";
+      name = "ksudoku-17.12.1.tar.xz";
     };
   };
   ksystemlog = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ksystemlog-17.12.0.tar.xz";
-      sha256 = "02i83i0ixkk9whlbbp5f0mk0ldgf8gw9sk0bxvab9hdj8k545im4";
-      name = "ksystemlog-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ksystemlog-17.12.1.tar.xz";
+      sha256 = "03f0pjxc8zbkn47csm45dqswl9sc37cfyawlmnl7pwjbsqmimpi6";
+      name = "ksystemlog-17.12.1.tar.xz";
     };
   };
   kteatime = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kteatime-17.12.0.tar.xz";
-      sha256 = "1ky9ajzlq67z2rqh2n8s6ynz5fhj96whi2bb56x0q4l9kcm777yc";
-      name = "kteatime-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kteatime-17.12.1.tar.xz";
+      sha256 = "0zvr3qkasnf26m6x2lg0pa7m3f2va4favz2sdav0g2ix9jdglqz6";
+      name = "kteatime-17.12.1.tar.xz";
     };
   };
   ktimer = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktimer-17.12.0.tar.xz";
-      sha256 = "13q7c6avhmjqb4ilpnd4sn8ddsxspdf7vrdnknb0g9fh8sjrfyqz";
-      name = "ktimer-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktimer-17.12.1.tar.xz";
+      sha256 = "00v8za6dhs7lb2aynlsrfjdq1zzbrxcxk7hr6x5vrxw7q6wp730c";
+      name = "ktimer-17.12.1.tar.xz";
     };
   };
   ktnef = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktnef-17.12.0.tar.xz";
-      sha256 = "0vvl0lqqgfx9isizaciz6dvx7f913zkzqn4lzjsnbnhr19r3h5wj";
-      name = "ktnef-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktnef-17.12.1.tar.xz";
+      sha256 = "0b6axld4h9dr1a4cr650ibgm2avp1yynwvfyz1s8jaz58lpw8l1b";
+      name = "ktnef-17.12.1.tar.xz";
     };
   };
   ktouch = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktouch-17.12.0.tar.xz";
-      sha256 = "089wy9apy2i3y4w83barfhwigcpp35idiav023wx6zy9dj63gl2p";
-      name = "ktouch-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktouch-17.12.1.tar.xz";
+      sha256 = "006ng7ajz4x37k2zy2gk7i1wpw2f2yqwvx6lc7vny3s8hz61a8zr";
+      name = "ktouch-17.12.1.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-accounts-kcm-17.12.0.tar.xz";
-      sha256 = "0q840r44i0bwj7b55ck6id5v5vl3f18r86diaihqawy600k32f0r";
-      name = "ktp-accounts-kcm-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-accounts-kcm-17.12.1.tar.xz";
+      sha256 = "003v1228nk2x8h9r8698fij1q461ibs76ycybgk2611r547jqwxm";
+      name = "ktp-accounts-kcm-17.12.1.tar.xz";
     };
   };
   ktp-approver = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-approver-17.12.0.tar.xz";
-      sha256 = "1ryyfnxksfvyfgpi4q0qzv1mdlrfbp9scbnxgi1br599wqxk4va9";
-      name = "ktp-approver-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-approver-17.12.1.tar.xz";
+      sha256 = "0f3cqq005c2363b23c393qcml84g3h23906rsnc6id0b2zcdfkp3";
+      name = "ktp-approver-17.12.1.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-auth-handler-17.12.0.tar.xz";
-      sha256 = "1qjc2vh1533wh9pv634m9s6j9a0q5k0chvh1f1w2s0mrayhis4kq";
-      name = "ktp-auth-handler-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-auth-handler-17.12.1.tar.xz";
+      sha256 = "0z6c1p7v8zkj54knpxvcnk1xk88ncm751nd6j2lrzg3fxnk4kdyj";
+      name = "ktp-auth-handler-17.12.1.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-call-ui-17.12.0.tar.xz";
-      sha256 = "0qg2l3040ayi1znfqk8l1bpmnqknpjb5spmlyqgjmn5cf6xv7pgq";
-      name = "ktp-call-ui-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-call-ui-17.12.1.tar.xz";
+      sha256 = "07x0n8b21sfrc01rvya51rg0shvbi265i2pzc0c3kv0d6di74bs1";
+      name = "ktp-call-ui-17.12.1.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-common-internals-17.12.0.tar.xz";
-      sha256 = "1ixsj8dr15zf9hxrmngrz4839yk4dvll0gj059yq2nigfzibmh8d";
-      name = "ktp-common-internals-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-common-internals-17.12.1.tar.xz";
+      sha256 = "0h6vd98168rs1rcxpj43c7i57yd4lch95qxihy32l8nbyjxn0cc2";
+      name = "ktp-common-internals-17.12.1.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-contact-list-17.12.0.tar.xz";
-      sha256 = "1mx9cm6hh7k6n61wl9x1shmyl10am5y0kj7gz5df0p8p9fnwfqz9";
-      name = "ktp-contact-list-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-contact-list-17.12.1.tar.xz";
+      sha256 = "1b8x9mxd00f9zvlni95q6arvv912srsshgdfrig6jl8l94aknhfz";
+      name = "ktp-contact-list-17.12.1.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-contact-runner-17.12.0.tar.xz";
-      sha256 = "14ljix2rbwq1n29hli2qy5kvnw058205ydq2bqif4w8v83wg1af6";
-      name = "ktp-contact-runner-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-contact-runner-17.12.1.tar.xz";
+      sha256 = "03bxpcgxazp4g44iidbc2y8a4i147bxvm9hqkglv5bdy86lvg0y3";
+      name = "ktp-contact-runner-17.12.1.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-desktop-applets-17.12.0.tar.xz";
-      sha256 = "1ns03f2zhmwqc4wigi5clykyyaydlikk92f6k7b42410v0s0vqvc";
-      name = "ktp-desktop-applets-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-desktop-applets-17.12.1.tar.xz";
+      sha256 = "1qb54wpyh5pz4d0nan02gkf2n16cvq2cfj61vpi2xml6cb1yqypf";
+      name = "ktp-desktop-applets-17.12.1.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-filetransfer-handler-17.12.0.tar.xz";
-      sha256 = "1pmvm5r1ik310cif954ka2l6abkr269akhwgk9s5ldpzgzc726b8";
-      name = "ktp-filetransfer-handler-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-filetransfer-handler-17.12.1.tar.xz";
+      sha256 = "1976sjks028faahm6gha2kd0if0czbiyplj2vq9x1jnwh9fcbvcx";
+      name = "ktp-filetransfer-handler-17.12.1.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-kded-module-17.12.0.tar.xz";
-      sha256 = "028jr1dfq3mpj0lmwhdb351dg50rqr1m5y8dyil3mgcgfvgda5cn";
-      name = "ktp-kded-module-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-kded-module-17.12.1.tar.xz";
+      sha256 = "1l8jkixyc41irmf8ak358nfkn6m7nab5a2hxzfhgzi4grr2cassc";
+      name = "ktp-kded-module-17.12.1.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-send-file-17.12.0.tar.xz";
-      sha256 = "0zsxs11zk1d5wni9nmf92mwy63c3b69l8964ph9hiqqr0gd3vqba";
-      name = "ktp-send-file-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-send-file-17.12.1.tar.xz";
+      sha256 = "0fhqf15dl0rq1dlgb42na64dj5sr53hqdgk4fghjpma4lvr8qd4p";
+      name = "ktp-send-file-17.12.1.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktp-text-ui-17.12.0.tar.xz";
-      sha256 = "1lvc989l1lmgbfqk6z91cpj96lkhqlf75384qx3ynkmqpjrkyv41";
-      name = "ktp-text-ui-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktp-text-ui-17.12.1.tar.xz";
+      sha256 = "0zjvxncvr1cbis2amd0s5x3kxgd2dw4mcjbfnqgf30mjbg13bn5m";
+      name = "ktp-text-ui-17.12.1.tar.xz";
     };
   };
   ktuberling = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/ktuberling-17.12.0.tar.xz";
-      sha256 = "0wj6nf4zsvf65zyi15dcw7jzzznw03gxi07gjzv2ncak48i9si0v";
-      name = "ktuberling-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/ktuberling-17.12.1.tar.xz";
+      sha256 = "0b1wfmkd8lxh0cdalcniwz53wkv3iqlgfcb5wkp40xk4yzgm1i2g";
+      name = "ktuberling-17.12.1.tar.xz";
     };
   };
   kturtle = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kturtle-17.12.0.tar.xz";
-      sha256 = "0qc7clrqc75xqs7iyl44qp2z6pswp7kmwdf55zwv4pq2phvssxvf";
-      name = "kturtle-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kturtle-17.12.1.tar.xz";
+      sha256 = "1f1gij16s5501p41h6m9z5qf8ldix4avw7cgxcib0s273fds8wxl";
+      name = "kturtle-17.12.1.tar.xz";
     };
   };
   kubrick = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kubrick-17.12.0.tar.xz";
-      sha256 = "0dd6g4kah0kvlavy5swiz1a81ms63wzwp045zliay5i4x1bf8jjj";
-      name = "kubrick-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kubrick-17.12.1.tar.xz";
+      sha256 = "15vy1srmfsbxcjrm2jp0yqqn0x984jlblapma6jvgpcygxf2cxjg";
+      name = "kubrick-17.12.1.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kwalletmanager-17.12.0.tar.xz";
-      sha256 = "0jvbyyqqhz7gz2szwx2gb00xxgazczb52331s3sb1rscxb1dbmxq";
-      name = "kwalletmanager-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kwalletmanager-17.12.1.tar.xz";
+      sha256 = "00x122kr7vbf6wans95spq0qxlavnjnp25h1pqzxg4y4sqdgy88p";
+      name = "kwalletmanager-17.12.1.tar.xz";
     };
   };
   kwave = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kwave-17.12.0.tar.xz";
-      sha256 = "1iwpqnl92y3js4x43wkvxnhlc6ql8jkbacbj1qrlwxv3d8cm8rb9";
-      name = "kwave-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kwave-17.12.1.tar.xz";
+      sha256 = "0ry9hgmkhs6sx9plqzyds5qn0b7qvq9g2hhxrycahsaj2q9kwk8a";
+      name = "kwave-17.12.1.tar.xz";
     };
   };
   kwordquiz = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/kwordquiz-17.12.0.tar.xz";
-      sha256 = "1zb6y85bgwvc3z016bq7x687yfvs45kh7h3lj9g2r3bh4l14aggx";
-      name = "kwordquiz-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/kwordquiz-17.12.1.tar.xz";
+      sha256 = "1a427jy3vyqc3jadrlwfvq8gh8zx6mfwrnwwaf4skixlwgnpwcp4";
+      name = "kwordquiz-17.12.1.tar.xz";
     };
   };
   libgravatar = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libgravatar-17.12.0.tar.xz";
-      sha256 = "1rnhvg2s622vpm9b2nvfxl16d2rm2vjjqd9g6k0jsdj15gd6i22q";
-      name = "libgravatar-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libgravatar-17.12.1.tar.xz";
+      sha256 = "0v0xnmfv272hppv7ccdj3ccq6g344v1n883pcp0fbsppkhrfwbwq";
+      name = "libgravatar-17.12.1.tar.xz";
     };
   };
   libkcddb = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkcddb-17.12.0.tar.xz";
-      sha256 = "0xr97hmqhnjlybhlr73j3p1i7skg17cbm0269rpwg52pqk7w1hg5";
-      name = "libkcddb-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkcddb-17.12.1.tar.xz";
+      sha256 = "03iz1cf69pzk0vfgjkdfwlp3iq2zj3ybzqp8mds9m7725qad35bq";
+      name = "libkcddb-17.12.1.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkcompactdisc-17.12.0.tar.xz";
-      sha256 = "1pz652n7rmyjf0m4i67y5wv423fnpif18vvqdbawhij58vh3cfxj";
-      name = "libkcompactdisc-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkcompactdisc-17.12.1.tar.xz";
+      sha256 = "19ifymhr3wbf3bcsdhdbjqwnnbqrdhkxc6bq35av2n40b7395avc";
+      name = "libkcompactdisc-17.12.1.tar.xz";
     };
   };
   libkdcraw = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkdcraw-17.12.0.tar.xz";
-      sha256 = "1w8gwvi42kin58dx7scsbg9wfmqi7917dvx4gi6s0k6m7arg4w97";
-      name = "libkdcraw-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkdcraw-17.12.1.tar.xz";
+      sha256 = "05ji1s7p5sdcvrzmivp7dw98kxl6zm8vsfb6wc41x1syp18xvbxj";
+      name = "libkdcraw-17.12.1.tar.xz";
     };
   };
   libkdegames = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkdegames-17.12.0.tar.xz";
-      sha256 = "0l1iwpngwsqs11scx2pbafkxgjazcj86qwc3fznrq0h3zg22zzxk";
-      name = "libkdegames-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkdegames-17.12.1.tar.xz";
+      sha256 = "0sqiq3xsfigd77czw3mrgrdn4bhz6f08ibv0yy4vfvgzx5ldysbp";
+      name = "libkdegames-17.12.1.tar.xz";
     };
   };
   libkdepim = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkdepim-17.12.0.tar.xz";
-      sha256 = "1dmbs48xfy50dmfyfkglphlakn3bg4ww2rqkbwv68qy6hwkj750m";
-      name = "libkdepim-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkdepim-17.12.1.tar.xz";
+      sha256 = "1h6gcn1lsk9zd2q4m4w4gwgx2nawf7iqzxq4liyrx9s0j980v9vy";
+      name = "libkdepim-17.12.1.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkeduvocdocument-17.12.0.tar.xz";
-      sha256 = "1m9ff4qswjlczv7j5ravfagjw8dga5iw8x2d3mxyalgffc3810ab";
-      name = "libkeduvocdocument-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkeduvocdocument-17.12.1.tar.xz";
+      sha256 = "0qfhfhy18w5fa8989hjqrk9910sb3j99xpp55zkwvfssxjnrwwxj";
+      name = "libkeduvocdocument-17.12.1.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkexiv2-17.12.0.tar.xz";
-      sha256 = "0isqxj8c8inxdjs1gqvc1wv17nzvm8y9ga85n45417hxcfccrdrd";
-      name = "libkexiv2-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkexiv2-17.12.1.tar.xz";
+      sha256 = "18has05apcfw2qvyzkk4ywi0vbx46k0abvk6ai2rpag9kqw877i9";
+      name = "libkexiv2-17.12.1.tar.xz";
     };
   };
   libkgapi = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkgapi-17.12.0.tar.xz";
-      sha256 = "0nsn2kicdparjwqncian7v1b4m0jr5z99cc6ijycp3agg07lvppi";
-      name = "libkgapi-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkgapi-17.12.1.tar.xz";
+      sha256 = "177m12jfswilb1qfi7zyhymscxrz52wplm8nzlrmwv7pr3brnmnl";
+      name = "libkgapi-17.12.1.tar.xz";
     };
   };
   libkgeomap = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkgeomap-17.12.0.tar.xz";
-      sha256 = "11mcqqcjmspjyskxd8r1vzrg2zcyx2cwdamwv40x4jmcx4g4nijp";
-      name = "libkgeomap-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkgeomap-17.12.1.tar.xz";
+      sha256 = "0zixbp0vkmf8nrlzhwkbsgn0bxpwx6xcgslhjrl5q8w1bvp2hfjp";
+      name = "libkgeomap-17.12.1.tar.xz";
     };
   };
   libkipi = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkipi-17.12.0.tar.xz";
-      sha256 = "0fmjjy49cl8qam1bm335fvm8mzn68dli6nnx1d3m4kxffrzzi9gy";
-      name = "libkipi-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkipi-17.12.1.tar.xz";
+      sha256 = "11438klx8lj16py2vvyahs1pf0as0dx1523bsrxy8hmyx5gsivas";
+      name = "libkipi-17.12.1.tar.xz";
     };
   };
   libkleo = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkleo-17.12.0.tar.xz";
-      sha256 = "0b15z81g6062qh9x7fqmn04gx7z7xkncbpf0ngp2m6795k38rp0s";
-      name = "libkleo-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkleo-17.12.1.tar.xz";
+      sha256 = "1mbiljd4xpzlmf7xmf21pr2ka0cz5sg4f38z0m9if61903ag2bcc";
+      name = "libkleo-17.12.1.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkmahjongg-17.12.0.tar.xz";
-      sha256 = "0vg9041q5yp6ld7sn5pnzldxlci1kxzpq66vx4c67s81lpr3hqlm";
-      name = "libkmahjongg-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkmahjongg-17.12.1.tar.xz";
+      sha256 = "1x8zbldp66my0pn4p44pg2wxybh7hq221bda91p2andaqa72nswq";
+      name = "libkmahjongg-17.12.1.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libkomparediff2-17.12.0.tar.xz";
-      sha256 = "0ylhw5vj6frrffr27q4s5zidaxviggxwj592s3hxpy9np8avf7mq";
-      name = "libkomparediff2-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libkomparediff2-17.12.1.tar.xz";
+      sha256 = "0jd700pjw51vyan5d22k6j60jgb95pfn2nvwz2nfs2f4xlsly1hz";
+      name = "libkomparediff2-17.12.1.tar.xz";
     };
   };
   libksane = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libksane-17.12.0.tar.xz";
-      sha256 = "1qznn9s203ny37khg4lj8mpy9z3qblp8skh0lyw6s4wd46ni0vxw";
-      name = "libksane-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libksane-17.12.1.tar.xz";
+      sha256 = "1jglv4b5zqgs3qysadcrizfwlzwv39w369hhj4180xjjc07kxjw0";
+      name = "libksane-17.12.1.tar.xz";
     };
   };
   libksieve = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/libksieve-17.12.0.tar.xz";
-      sha256 = "1yvs69c7lz5kqcnb16lq8sbykr22l0bmxsbgl7a1wzg3fqwnqlyn";
-      name = "libksieve-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/libksieve-17.12.1.tar.xz";
+      sha256 = "1w3cqhig1nwy5q98503f0s6i0vibsrq35js8y9vqqa22hyksy8xb";
+      name = "libksieve-17.12.1.tar.xz";
     };
   };
   lokalize = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/lokalize-17.12.0.tar.xz";
-      sha256 = "189vrvdmavlnpk8cqyclwyqf2xml2fismfrncnh3nnaawr99mxmb";
-      name = "lokalize-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/lokalize-17.12.1.tar.xz";
+      sha256 = "0ygsz8mbind93sc148rd3asdpzlki1ps7xkc6y2zgf069ikrp504";
+      name = "lokalize-17.12.1.tar.xz";
     };
   };
   lskat = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/lskat-17.12.0.tar.xz";
-      sha256 = "0bfp2h566xry428b77a8wz91w2hxd7jwjzfgvvzj4rjajrydkr1m";
-      name = "lskat-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/lskat-17.12.1.tar.xz";
+      sha256 = "036lhwx0d49cb2ml514rawbcngrrxhly4cjrrhf21yw8apxfwa92";
+      name = "lskat-17.12.1.tar.xz";
     };
   };
   mailcommon = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/mailcommon-17.12.0.tar.xz";
-      sha256 = "03jwf8g646wlxw5qxdcn4hghbrb7176zcchisky7mpb4cpkbl148";
-      name = "mailcommon-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/mailcommon-17.12.1.tar.xz";
+      sha256 = "0m9ng8mj0hwj5zg9da5cqy8paa80q2v92qn6a6b1wm34ylbdfhsm";
+      name = "mailcommon-17.12.1.tar.xz";
     };
   };
   mailimporter = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/mailimporter-17.12.0.tar.xz";
-      sha256 = "18f2zp63y95f14b9bwqgq68q4s5lqa9kv0l5xq4mylk4cdsb76kx";
-      name = "mailimporter-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/mailimporter-17.12.1.tar.xz";
+      sha256 = "1rd55alsa502v1vrp2fbmfxyf29h248n78d9wcw93grwg50sabdn";
+      name = "mailimporter-17.12.1.tar.xz";
     };
   };
   marble = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/marble-17.12.0.tar.xz";
-      sha256 = "0zqwyf2lmdsf1cc7c9ld8agmp7fd9rdh2v2jn0p2ghzm578d0r34";
-      name = "marble-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/marble-17.12.1.tar.xz";
+      sha256 = "0g4vr27ggc3xdr274apcmv8ys9584lzxxc78ssr16snb1rkrb9my";
+      name = "marble-17.12.1.tar.xz";
     };
   };
   mbox-importer = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/mbox-importer-17.12.0.tar.xz";
-      sha256 = "0zw6qslsr0rdhz3crq7h5ngaz0g0v6c12v7bz3749pm4pqd4wri9";
-      name = "mbox-importer-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/mbox-importer-17.12.1.tar.xz";
+      sha256 = "1vm0f2yb5adrnsdl6dy34bb7zggrh6xd89n0cvz1grq5fsrb3ilk";
+      name = "mbox-importer-17.12.1.tar.xz";
     };
   };
   messagelib = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/messagelib-17.12.0.tar.xz";
-      sha256 = "1rz81bpf5s0nsf823l467p3dcyb7h746ipiv514frxddahh2kikz";
-      name = "messagelib-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/messagelib-17.12.1.tar.xz";
+      sha256 = "1nc6vh68fy26kcisqbr4lvhwxx3dzmjdawgzhy7jnbhdx36siw3b";
+      name = "messagelib-17.12.1.tar.xz";
     };
   };
   minuet = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/minuet-17.12.0.tar.xz";
-      sha256 = "12ih1x8dl7w581jkagp59l8430gd7iip6m4pj3gh79sldsy3hkiq";
-      name = "minuet-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/minuet-17.12.1.tar.xz";
+      sha256 = "1y7l1qh3vwhhkv9mp165kyhf3ps4xzclnmbml3kpczhgxs0hzw47";
+      name = "minuet-17.12.1.tar.xz";
     };
   };
   okteta = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/okteta-17.12.0.tar.xz";
-      sha256 = "0zyhm8kbi064iics3f53k0g8z3j6kk9cy0cbmpn1bpwl481hkk7k";
-      name = "okteta-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/okteta-17.12.1.tar.xz";
+      sha256 = "1ryaqbccqlir910v628wcv7gwp85w82d6f1lwwg92dh55zmlx6a4";
+      name = "okteta-17.12.1.tar.xz";
     };
   };
   okular = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/okular-17.12.0.tar.xz";
-      sha256 = "0czzh1djmmxmj8fa3sy3601i4mmd2hmnhsj1lmp5k6lkpmhyp505";
-      name = "okular-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/okular-17.12.1.tar.xz";
+      sha256 = "0rai5m7alks6lri2fwg07s842azd6q9xizwsk0ib4pnw07hj2fqj";
+      name = "okular-17.12.1.tar.xz";
     };
   };
   palapeli = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/palapeli-17.12.0.tar.xz";
-      sha256 = "1988z8ggchxbzqqrigybvx0hkpj0ikvzlzskk84s2wmm5nvvqwpq";
-      name = "palapeli-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/palapeli-17.12.1.tar.xz";
+      sha256 = "0xbcfsrzlj41wr2fx0awgmvdxdd6y890sigf42nzi8mizvd70b5v";
+      name = "palapeli-17.12.1.tar.xz";
     };
   };
   parley = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/parley-17.12.0.tar.xz";
-      sha256 = "0qhx7wbk7wl6mdzv7arjidn80bagrxi4y8rpvylmpacn3skl1p55";
-      name = "parley-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/parley-17.12.1.tar.xz";
+      sha256 = "199qkhsrgcviyi3hfaazr8acd1xji1rraqvwlrb8b1bsrdnknbfs";
+      name = "parley-17.12.1.tar.xz";
     };
   };
   picmi = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/picmi-17.12.0.tar.xz";
-      sha256 = "04ykhzdwpgq34i7inqs9a29v9dkmnh9sj44vv5m97xqpsg64pkj8";
-      name = "picmi-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/picmi-17.12.1.tar.xz";
+      sha256 = "024bia05vczjaz2df0lg4jqkjn8l7x36cjr6jkr0c77p37vm3w6k";
+      name = "picmi-17.12.1.tar.xz";
     };
   };
   pimcommon = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/pimcommon-17.12.0.tar.xz";
-      sha256 = "1naxg9954vd0j7n4j9dyjwn3jbx6n1ngc3apm0gxr49b9m6shbfj";
-      name = "pimcommon-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/pimcommon-17.12.1.tar.xz";
+      sha256 = "0wmlzx43730zgdvgnw1ljplspbg19r5i88s0nvz53s0fa70nbga2";
+      name = "pimcommon-17.12.1.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/pim-data-exporter-17.12.0.tar.xz";
-      sha256 = "09q7rwsnc0hinag48y54mfkw642nqgnvvw2dnzn8bvc76jvjy4xc";
-      name = "pim-data-exporter-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/pim-data-exporter-17.12.1.tar.xz";
+      sha256 = "0ryw03lb5lhj5k6g7rqnmmqfgrd6004im7p3wwf9v3ynmjbkx0v7";
+      name = "pim-data-exporter-17.12.1.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/pim-sieve-editor-17.12.0.tar.xz";
-      sha256 = "0mjs8daycp7g287hfidixw13g83pclsz5k22m7vx4swa8hnsw885";
-      name = "pim-sieve-editor-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/pim-sieve-editor-17.12.1.tar.xz";
+      sha256 = "1adz9whyvqz0fw2ggkr7g8xd67m779vyymqbyx3h05kwmdy6kims";
+      name = "pim-sieve-editor-17.12.1.tar.xz";
     };
   };
   poxml = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/poxml-17.12.0.tar.xz";
-      sha256 = "0v5ydzcpr4khbwwz9170ag7hdyqxsqamnhgr4nn4xhsdl3wxf36m";
-      name = "poxml-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/poxml-17.12.1.tar.xz";
+      sha256 = "1ynycpwvsx2514rar3ycvmyv6fj2ac1adxx2gcip9vkb4chija6b";
+      name = "poxml-17.12.1.tar.xz";
     };
   };
   print-manager = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/print-manager-17.12.0.tar.xz";
-      sha256 = "1v43kmlbyvmm5s4yijqizypzjar9ang4czbm8zk4k1pspbwvqm9v";
-      name = "print-manager-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/print-manager-17.12.1.tar.xz";
+      sha256 = "024hzc2ja1cb6wvag0w040q3ifrpzlb6s23d75hvkpyqqgi1qq5d";
+      name = "print-manager-17.12.1.tar.xz";
     };
   };
   rocs = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/rocs-17.12.0.tar.xz";
-      sha256 = "1ii2v9mhj42ydvgalc8xj1liy93xlf39bcc64vc6f7l76786kbvr";
-      name = "rocs-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/rocs-17.12.1.tar.xz";
+      sha256 = "04v3khfyz7gg7krn3v3j5885ivmf0avmgl5xwyqh8vy7zwxajvq7";
+      name = "rocs-17.12.1.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/signon-kwallet-extension-17.12.0.tar.xz";
-      sha256 = "1iv26ny02qamnyxk7r3m1fiyqqmxi75y65vavxqqngdqrx5h9s45";
-      name = "signon-kwallet-extension-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/signon-kwallet-extension-17.12.1.tar.xz";
+      sha256 = "05w8hpxc2fmm5w1fj8df8dqj8hag62f154mpyiq5zy04a0j69mbl";
+      name = "signon-kwallet-extension-17.12.1.tar.xz";
     };
   };
   spectacle = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/spectacle-17.12.0.tar.xz";
-      sha256 = "008j8nl26phr24329wqj9z4bw078bj81mpy267pwzaqf411xfgd5";
-      name = "spectacle-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/spectacle-17.12.1.tar.xz";
+      sha256 = "0zl2wr9n5lb6ry5xp33wv73r5xkadm4zm1bnric85q383qzwzhvd";
+      name = "spectacle-17.12.1.tar.xz";
     };
   };
   step = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/step-17.12.0.tar.xz";
-      sha256 = "0krd8kl29sk1ib6kszhkz6328d3ap2fl7lw4hcycl1z0cnrpf1b0";
-      name = "step-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/step-17.12.1.tar.xz";
+      sha256 = "027czrw3dkvcbw74jrh8qwi577zxb7hzbzmnpd7b01qal486qj0f";
+      name = "step-17.12.1.tar.xz";
     };
   };
   svgpart = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/svgpart-17.12.0.tar.xz";
-      sha256 = "0q157qnyl6sabd879200s1fp22qb3rc940pw70dyy03sd16vb0k0";
-      name = "svgpart-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/svgpart-17.12.1.tar.xz";
+      sha256 = "13g89s83y7wwwkx06zxcghcv9rdpziyq5f2lc81y583qsqg6j6lh";
+      name = "svgpart-17.12.1.tar.xz";
     };
   };
   sweeper = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/sweeper-17.12.0.tar.xz";
-      sha256 = "0csccxd3pjw2ih2h4m168vkmiyyzvqzqx8pyhxjc2jgqkmqy0njj";
-      name = "sweeper-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/sweeper-17.12.1.tar.xz";
+      sha256 = "0rhn2ia3sxjlig9vp15jdvi7ij5xgyn4bz8cbh5g93an79z4mi59";
+      name = "sweeper-17.12.1.tar.xz";
     };
   };
   syndication = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/syndication-17.12.0.tar.xz";
-      sha256 = "1cxbrckgpbzgj791c97840yy011x6vii0nzxd6sc7sp5sh8y2k6l";
-      name = "syndication-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/syndication-17.12.1.tar.xz";
+      sha256 = "1y8nsrbdc69cyh0rhjfvi99qx2fgvpvfsixpqjsyis1xhkxc3901";
+      name = "syndication-17.12.1.tar.xz";
     };
   };
   umbrello = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/umbrello-17.12.0.tar.xz";
-      sha256 = "1i6rvxgpk166gpjm91g1d87lhcswpfvsysa4jc1bmxw8qyzd6yc9";
-      name = "umbrello-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/umbrello-17.12.1.tar.xz";
+      sha256 = "13krbjzg840rhr74zwday4p5min0zwrpxri6k1sdz7mhqm4lbj19";
+      name = "umbrello-17.12.1.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "17.12.0";
+    version = "17.12.1";
     src = fetchurl {
-      url = "${mirror}/stable/applications/17.12.0/src/zeroconf-ioslave-17.12.0.tar.xz";
-      sha256 = "07mxy2wg5f92zv2vcy72d2z73jfm0w6rzs2vlixsyzmig3v8azga";
-      name = "zeroconf-ioslave-17.12.0.tar.xz";
+      url = "${mirror}/stable/applications/17.12.1/src/zeroconf-ioslave-17.12.1.tar.xz";
+      sha256 = "10n0zyr2by91d0985r8cq6d8p0h3pxxq3kckrz2pmafr0q7l1zqx";
+      name = "zeroconf-ioslave-17.12.1.tar.xz";
     };
   };
 }
