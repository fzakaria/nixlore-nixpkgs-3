From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications: 18.2.1 -> 18.2.2
Date: Mon, 11 Feb 2019 03:30:56 +0000
Message-ID: <55549.patch.575a2da03821@nixpkgs.nixlore.dev>
In-Reply-To: <55549@nixpkgs.nixlore.dev>
References: <55549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55549/commits/575a2da0382109fa72c46ea8c9e38750bdedb918
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1720 ++++++++++++++++----------------
 2 files changed, 861 insertions(+), 861 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index 6f6acd1e8bb8..11434ce9fbea 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/applications/18.12.1/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/applications/18.12.2/ -A '*.tar.xz' )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 1efdd3e61235..20dbe173a02a 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -3,1723 +3,1723 @@
 
 {
   akonadi = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-18.12.1.tar.xz";
-      sha256 = "141j1wicfl8lgwdgs8yh0mcs4gw004wz8ck21pz55xc1mi4yh9cx";
-      name = "akonadi-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-18.12.2.tar.xz";
+      sha256 = "170vdr97qjs92m5g6kv59w89immgcw5hlrcmgqfvxvicjvfbr9pw";
+      name = "akonadi-18.12.2.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-calendar-18.12.1.tar.xz";
-      sha256 = "108ax9bpng5qp3cbn3f2x096l9jsv0x3d8xckcfvd4a3svgap1ri";
-      name = "akonadi-calendar-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-calendar-18.12.2.tar.xz";
+      sha256 = "0mqp8lk0xn2l5cl0wc5xp3kvav9zjwmzdrzv6zavs7l2vxgixh1d";
+      name = "akonadi-calendar-18.12.2.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-calendar-tools-18.12.1.tar.xz";
-      sha256 = "0a54jka0szi3d2dv4kr7s78lbm1sx6a47mccjzc2rp1w2x8dkagl";
-      name = "akonadi-calendar-tools-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-calendar-tools-18.12.2.tar.xz";
+      sha256 = "02paqr8y5wpyx7j6fxgicrnr3arplp3hfvhh9rwz5zd8cimc7vw2";
+      name = "akonadi-calendar-tools-18.12.2.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadiconsole-18.12.1.tar.xz";
-      sha256 = "06mhpk66ck37k6bfi83cmnjv39lwvm245m0climh1idfi6mn08wk";
-      name = "akonadiconsole-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadiconsole-18.12.2.tar.xz";
+      sha256 = "1gp5ls0iz7lmx3ly7ng57999z3y79bspny6llfhn3bf2a8wgbly1";
+      name = "akonadiconsole-18.12.2.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-contacts-18.12.1.tar.xz";
-      sha256 = "1lnqq2qalvzq6g4dwfnlgvrz9wpnl4g64is8ylrb6jf4bvfg3kvq";
-      name = "akonadi-contacts-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-contacts-18.12.2.tar.xz";
+      sha256 = "0ir3das8b9ybry4kyl9wjl7a9wpvi374f7fpzig62sxx22nnkahy";
+      name = "akonadi-contacts-18.12.2.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-import-wizard-18.12.1.tar.xz";
-      sha256 = "09r5nspv1l8i1ipjxn5xwi6swkggy10hsa8p5bj0qqclsf17ip5j";
-      name = "akonadi-import-wizard-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-import-wizard-18.12.2.tar.xz";
+      sha256 = "0dvih558vxi7mq5sxc8qax6c8w4p3lklgrf4bg7wcxj385v6glp9";
+      name = "akonadi-import-wizard-18.12.2.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-mime-18.12.1.tar.xz";
-      sha256 = "0fyxls0qhvqcbhpw17vhr8m4h94s2d69c8bpf45k19f005gbb6dk";
-      name = "akonadi-mime-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-mime-18.12.2.tar.xz";
+      sha256 = "0spw1s2mpfqradkzvjbjg5g1sm6d953ak76nh88j0wkrr84vy795";
+      name = "akonadi-mime-18.12.2.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-notes-18.12.1.tar.xz";
-      sha256 = "1m2v3qj06pbpdncxcb37131q6xhbsrwp6qv72rmlwlj0cj7xyfl4";
-      name = "akonadi-notes-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-notes-18.12.2.tar.xz";
+      sha256 = "0rn0b3vl3slw4i7ja98bjad85m8gdkzfv2dl9x67r2bj0am354fz";
+      name = "akonadi-notes-18.12.2.tar.xz";
     };
   };
   akonadi-search = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akonadi-search-18.12.1.tar.xz";
-      sha256 = "1wwv92kmk4kwr8dj7y34nb2337s80hwnjblnfz4kl3z3ka782gd6";
-      name = "akonadi-search-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akonadi-search-18.12.2.tar.xz";
+      sha256 = "08nm10v9gzyq05vv1qy7fy6c3c9qfclv7xbi62r989i1i7h39vlk";
+      name = "akonadi-search-18.12.2.tar.xz";
     };
   };
   akregator = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/akregator-18.12.1.tar.xz";
-      sha256 = "0zjc6vgf5pdbmj7b3kl15aqkamg5slaxd5n4092pf7nf3v3r74r9";
-      name = "akregator-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/akregator-18.12.2.tar.xz";
+      sha256 = "1lg8zklpm230scxf9n9jli15fpl0w0jwd2pb3qcjlscc97cvnlr6";
+      name = "akregator-18.12.2.tar.xz";
     };
   };
   analitza = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/analitza-18.12.1.tar.xz";
-      sha256 = "0iwlkxcqj62l25ldpa325ymkvhim2mm152h3jqh3z1sc683hc1kv";
-      name = "analitza-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/analitza-18.12.2.tar.xz";
+      sha256 = "1v754i4iq1475p8h6xqv3fy666jjwgh36133xrmidw6nj8h898li";
+      name = "analitza-18.12.2.tar.xz";
     };
   };
   ark = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ark-18.12.1.tar.xz";
-      sha256 = "1pcaaq8qdj3w15f0zqfwy7xwknpmb70yc7g4nmj4p48ahq5s2r86";
-      name = "ark-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ark-18.12.2.tar.xz";
+      sha256 = "0azn8gqkx6bqkv706z80vp84lbl69v6ilxkq38c55zhi6s4k3syb";
+      name = "ark-18.12.2.tar.xz";
     };
   };
   artikulate = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/artikulate-18.12.1.tar.xz";
-      sha256 = "17msfgq83iy5dfl5qkmj4f89aa2gbk7p00f7bwiz2fnlg642wyq1";
-      name = "artikulate-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/artikulate-18.12.2.tar.xz";
+      sha256 = "0h7l89cp41m158vmsk57dpp5h8jjy2j03598d50f2nfqcfmakzk6";
+      name = "artikulate-18.12.2.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/audiocd-kio-18.12.1.tar.xz";
-      sha256 = "0kv03d2w0vf9fpp89ymnkizzyhckz9pjj8fcqwbacb78k6p52g6p";
-      name = "audiocd-kio-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/audiocd-kio-18.12.2.tar.xz";
+      sha256 = "0mb5vl65d6zgcbix5jlmg19wrx6ggz2f6qy6lii29crpz5a5nwj4";
+      name = "audiocd-kio-18.12.2.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/baloo-widgets-18.12.1.tar.xz";
-      sha256 = "0axgx1zrbaki20vh9j9bd0h3qvn0ws4cza8smlgvlzx7fkbidmw3";
-      name = "baloo-widgets-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/baloo-widgets-18.12.2.tar.xz";
+      sha256 = "0a7z090xwbk5ms9m3qgmvrx7283rrkx34lh7ncja94xjapkrk9cw";
+      name = "baloo-widgets-18.12.2.tar.xz";
     };
   };
   blinken = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/blinken-18.12.1.tar.xz";
-      sha256 = "0ka47snqj1xwf8m1qqa1vxgjwm151dzlk22zg07yh987qgc6fbj2";
-      name = "blinken-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/blinken-18.12.2.tar.xz";
+      sha256 = "005agm63jyl3zd8h4a23552n7h0yz001y8ycczbc70j3x6h52p60";
+      name = "blinken-18.12.2.tar.xz";
     };
   };
   bomber = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/bomber-18.12.1.tar.xz";
-      sha256 = "0a5vvb2ka08lyvybr12gm3lfgvfj3r99kqw1prhr9n97w7f8yc1d";
-      name = "bomber-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/bomber-18.12.2.tar.xz";
+      sha256 = "0friybamg5kia6g0309miwg68ccwl9pf7jfxdzx2k9i4528lxz55";
+      name = "bomber-18.12.2.tar.xz";
     };
   };
   bovo = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/bovo-18.12.1.tar.xz";
-      sha256 = "19w4xfqx6bxs8fr8vkma57ibl5b1jdqfjax240fg81qyqzkx4xsp";
-      name = "bovo-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/bovo-18.12.2.tar.xz";
+      sha256 = "0l5rvc75hhg9bl8b2n3q0z637s03k2pgfgkgvxsqsx6fgsi3iq62";
+      name = "bovo-18.12.2.tar.xz";
     };
   };
   calendarsupport = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/calendarsupport-18.12.1.tar.xz";
-      sha256 = "0hpq85wh94dlmrfabh1k76xdc9xqavfccjnfy20i71q2ml92gx4p";
-      name = "calendarsupport-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/calendarsupport-18.12.2.tar.xz";
+      sha256 = "0rbckrp0shxp55nq9lr3sfl8m5l89yr6acgbh7sxvvjlvkklb4av";
+      name = "calendarsupport-18.12.2.tar.xz";
     };
   };
   cantor = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/cantor-18.12.1.tar.xz";
-      sha256 = "132zlpcqkbjdb1vrcy6innf6qmxlqibzpf0bgdi33q797vw63drc";
-      name = "cantor-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/cantor-18.12.2.tar.xz";
+      sha256 = "0py9x5lk6i90bzqa2wyfms6a8kr10zp8p1n06py8igxzs19p7gy9";
+      name = "cantor-18.12.2.tar.xz";
     };
   };
   cervisia = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/cervisia-18.12.1.tar.xz";
-      sha256 = "02ka1crhkb3dka3qp82vs624fz3hcwydm559x5dq0cdbibdmhqx7";
-      name = "cervisia-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/cervisia-18.12.2.tar.xz";
+      sha256 = "1ickfps0xj0mw11gabh7m7lnill0k3y32p07rp8xh8p0l0zxrjn0";
+      name = "cervisia-18.12.2.tar.xz";
     };
   };
   dolphin = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/dolphin-18.12.1.tar.xz";
-      sha256 = "1d3m2h8czxqmgpd060lnj05f0r4bqirqibvbakrl1sv2xxafz8qq";
-      name = "dolphin-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/dolphin-18.12.2.tar.xz";
+      sha256 = "094yblv1sap3g1whimmaivhijpjc9zpaa4dg8asmrn67372qvy55";
+      name = "dolphin-18.12.2.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/dolphin-plugins-18.12.1.tar.xz";
-      sha256 = "0j2cj91732p2wh0g73xxjghbbivlva4mr91vdjrp6dkc4b2vjxh8";
-      name = "dolphin-plugins-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/dolphin-plugins-18.12.2.tar.xz";
+      sha256 = "08404bi6mim6icpqkzfd2cffqpdrp9hp259ahc04svrc06xdxfhl";
+      name = "dolphin-plugins-18.12.2.tar.xz";
     };
   };
   dragon = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/dragon-18.12.1.tar.xz";
-      sha256 = "0ffxpl30xdm5vgrfc6b1k2gzfp3jwakn6my4zq0zfrrlf75hbgkm";
-      name = "dragon-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/dragon-18.12.2.tar.xz";
+      sha256 = "1fw2prkraj3q47md0cpf78a3ys3ay63inyv30aggr2fy39ln0xv2";
+      name = "dragon-18.12.2.tar.xz";
     };
   };
   eventviews = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/eventviews-18.12.1.tar.xz";
-      sha256 = "0qvndqj8jhrn9p1g4d4p3l54d7hz9zzkkg92yfjcajcrnl2i0fn1";
-      name = "eventviews-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/eventviews-18.12.2.tar.xz";
+      sha256 = "1mi06468xhbkxxd75cl3csjf0a0azb7dj8pmx205axsh6hpf11n3";
+      name = "eventviews-18.12.2.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ffmpegthumbs-18.12.1.tar.xz";
-      sha256 = "0j9vwqgsb9pz8hpacsmm4pxss25q7622fr7gq1n2dxf19f1zwxki";
-      name = "ffmpegthumbs-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ffmpegthumbs-18.12.2.tar.xz";
+      sha256 = "1sq4x6arbsw32zwaf2myvx90cx1fg0iswmg59qdiv0z4r9bhyj76";
+      name = "ffmpegthumbs-18.12.2.tar.xz";
     };
   };
   filelight = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/filelight-18.12.1.tar.xz";
-      sha256 = "1p9k1ajyjlb001mz8w8jli3ha84z91sc43721xdpngcshz7i8i6f";
-      name = "filelight-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/filelight-18.12.2.tar.xz";
+      sha256 = "1rkf91x4z1p832df10h5m0rinbb6gnmxdxzh1vdcvj0cjsd2mcvz";
+      name = "filelight-18.12.2.tar.xz";
     };
   };
   granatier = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/granatier-18.12.1.tar.xz";
-      sha256 = "02lmap2axki56d3kfhmx7h6ibqjnx5ga73vsvvx1w4fjikgzm2rn";
-      name = "granatier-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/granatier-18.12.2.tar.xz";
+      sha256 = "07fhfgh2pq6hyx89w4nf8c5vfmdhlwmj52xnpgdwwnxcfhzb2cxa";
+      name = "granatier-18.12.2.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/grantlee-editor-18.12.1.tar.xz";
-      sha256 = "0r85wirr4dcvja5cynjb0n51lmlijkffg35czqpjvnf2xv1claj4";
-      name = "grantlee-editor-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/grantlee-editor-18.12.2.tar.xz";
+      sha256 = "1r018ir8gxv1c7riwlmw3adyg272g14qysycz256camic7prvrab";
+      name = "grantlee-editor-18.12.2.tar.xz";
     };
   };
   grantleetheme = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/grantleetheme-18.12.1.tar.xz";
-      sha256 = "1c4n27abzpynh6nykfw9z2rhxlmmicvvw0081gsm9h7w1r8n4flc";
-      name = "grantleetheme-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/grantleetheme-18.12.2.tar.xz";
+      sha256 = "0qn1rwwcm17glzgsx3ylha6vna7a2287lrd8sy0m8dzg9ir82h3w";
+      name = "grantleetheme-18.12.2.tar.xz";
     };
   };
   gwenview = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/gwenview-18.12.1.tar.xz";
-      sha256 = "01iraiynpsacp8hnmdc9cxlk6qakbbypdck939kcij6j7gm5l2fm";
-      name = "gwenview-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/gwenview-18.12.2.tar.xz";
+      sha256 = "0zs25imh39p8qfx0sg7dc4248h3vsxx5b3b3jks35a77id4f2jfq";
+      name = "gwenview-18.12.2.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/incidenceeditor-18.12.1.tar.xz";
-      sha256 = "1h1da8vg9x450hm9g936rms6n9d5ddqdl7jrwah3khbzihjpkgvz";
-      name = "incidenceeditor-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/incidenceeditor-18.12.2.tar.xz";
+      sha256 = "19l9xfj6fvl7rdm26zkdd425qrw9rbn1l7v5ni7d5kfxyf7lh9km";
+      name = "incidenceeditor-18.12.2.tar.xz";
     };
   };
   juk = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/juk-18.12.1.tar.xz";
-      sha256 = "14zlpac1z3gaym83d5vmr7vvqwdzxhfscydwb2qv4ng947lrrs1n";
-      name = "juk-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/juk-18.12.2.tar.xz";
+      sha256 = "1rabfl5ig7h3jhw5kqd4srv3krd3290sm10y6vrzh81j9k8d0dgz";
+      name = "juk-18.12.2.tar.xz";
     };
   };
   k3b = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/k3b-18.12.1.tar.xz";
-      sha256 = "1f5l8jyi30qm225nxp0sahm7lwdk9r2gqzbdrrzhadx6gfm80a4s";
-      name = "k3b-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/k3b-18.12.2.tar.xz";
+      sha256 = "1akq6v2nc7ryil4mf0bv180j91wm0kz7jyl1m8dlg2v2sv6csdhb";
+      name = "k3b-18.12.2.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kaccounts-integration-18.12.1.tar.xz";
-      sha256 = "1mb9rfp7vw9bkndlbwh5ayd9m3znwrl1i6kr0s5872sscmhx2giz";
-      name = "kaccounts-integration-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kaccounts-integration-18.12.2.tar.xz";
+      sha256 = "1zcry1a26fvvzcg8dbj5xivdnnndins214q90avv0rkzq1i8q84l";
+      name = "kaccounts-integration-18.12.2.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kaccounts-providers-18.12.1.tar.xz";
-      sha256 = "0pjk7wsqbgibx8racd4qikv3i1j4iqgnbp81mm5nss7hilrnv1vi";
-      name = "kaccounts-providers-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kaccounts-providers-18.12.2.tar.xz";
+      sha256 = "1frfkwj07js42h1jh4ki7dwdxxyiri2szyhjz78wvasjr91d70iv";
+      name = "kaccounts-providers-18.12.2.tar.xz";
     };
   };
   kaddressbook = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kaddressbook-18.12.1.tar.xz";
-      sha256 = "0n4abjcq2iana9xyzkghgrs6h9nr0k2vxqrxghnh5iqahn2766ak";
-      name = "kaddressbook-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kaddressbook-18.12.2.tar.xz";
+      sha256 = "1cs1h1bj4lj8d4hcrwkb0yciaw22b8k9b3qfwk55mwdqp22pnjls";
+      name = "kaddressbook-18.12.2.tar.xz";
     };
   };
   kajongg = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kajongg-18.12.1.tar.xz";
-      sha256 = "11c1iyfwqjqihyb3lqvnrb9jsrah0wl1kbrbm2lbmaqf0qnqqr8a";
-      name = "kajongg-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kajongg-18.12.2.tar.xz";
+      sha256 = "1gv268bbvjwnbr09z1nv89j1f5xmbl37qv9zny5qamhmiwrffqi9";
+      name = "kajongg-18.12.2.tar.xz";
     };
   };
   kalarm = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kalarm-18.12.1.tar.xz";
-      sha256 = "1z2rf30ad2rlkcc9ki09pkrvdd8b9f60vsjzvsqfgxx8i87z1lil";
-      name = "kalarm-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kalarm-18.12.2.tar.xz";
+      sha256 = "1qx73ihy67k9bvaa0mmpmlh9l6hxdmx7am4qqcf5gfc10v26v3s9";
+      name = "kalarm-18.12.2.tar.xz";
     };
   };
   kalarmcal = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kalarmcal-18.12.1.tar.xz";
-      sha256 = "0wykbg24llympx7m9bkf4aciv6pli359nnnzpli7rh4q58vbnfn7";
-      name = "kalarmcal-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kalarmcal-18.12.2.tar.xz";
+      sha256 = "038ikw5ywxvzyjixj6zjsdimhkwzk5wn5rzxsz1wbl5zv7f2iyzj";
+      name = "kalarmcal-18.12.2.tar.xz";
     };
   };
   kalgebra = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kalgebra-18.12.1.tar.xz";
-      sha256 = "09g4v4f2xlilqrf2aqsz7zbjqnnrndhhlkkwbrypn148gdnxngs4";
-      name = "kalgebra-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kalgebra-18.12.2.tar.xz";
+      sha256 = "1y7550lcp1amw5mky26d0wrq7g82pz6ng028nnc09ifs0a5z69v2";
+      name = "kalgebra-18.12.2.tar.xz";
     };
   };
   kalzium = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kalzium-18.12.1.tar.xz";
-      sha256 = "1c5li3dhrfiw7kpjv6kfby2c2pq22sraqb3vc0s4nz1h9jnjcah7";
-      name = "kalzium-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kalzium-18.12.2.tar.xz";
+      sha256 = "1562lvmbknil6snx7x62wpxiynsbj2ln4vc775cvrygivp77wdpm";
+      name = "kalzium-18.12.2.tar.xz";
     };
   };
   kamera = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kamera-18.12.1.tar.xz";
-      sha256 = "177lgyhc5klrpssbk2bsdwmg5hnk92mbjwb7s39kl9h53kw0jmzj";
-      name = "kamera-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kamera-18.12.2.tar.xz";
+      sha256 = "05n9vkfswrx75fq6lbrwsid28hpl2mm1i1zif6g62wdjb93savlj";
+      name = "kamera-18.12.2.tar.xz";
     };
   };
   kamoso = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kamoso-18.12.1.tar.xz";
-      sha256 = "1j467cpga2shvibwx3df4vxksfkp5q1hp6az8kcky6gljcmxy06p";
-      name = "kamoso-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kamoso-18.12.2.tar.xz";
+      sha256 = "0nmffi1j0hbw350h4k394yivfg8gkgq75vjl1iapv4j4svc9kvdy";
+      name = "kamoso-18.12.2.tar.xz";
     };
   };
   kanagram = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kanagram-18.12.1.tar.xz";
-      sha256 = "0ybn3aal51p29g28daalwmpm85306ivgl8rkxhccq7pzfwaww1bx";
-      name = "kanagram-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kanagram-18.12.2.tar.xz";
+      sha256 = "0bvmvm4qjjqbhff1w0r6z3x1i29j9409r647d5k05n04ng8ddbp1";
+      name = "kanagram-18.12.2.tar.xz";
     };
   };
   kapman = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kapman-18.12.1.tar.xz";
-      sha256 = "117fkqhn0mg3z14sl64vmkz26rclfrjarf7kvxicvbw0x8s3vsgj";
-      name = "kapman-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kapman-18.12.2.tar.xz";
+      sha256 = "12apxslx9kqn62wnj116iy55vqwnjwcw7r2708wnjhzg8i4ywjy0";
+      name = "kapman-18.12.2.tar.xz";
     };
   };
   kapptemplate = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kapptemplate-18.12.1.tar.xz";
-      sha256 = "1q52d30zz1ip6x8z56i25ll8hgzd6fp4pckfgr6byh82ymck8kxa";
-      name = "kapptemplate-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kapptemplate-18.12.2.tar.xz";
+      sha256 = "1f24lha5xjw2vvrm1b2nhg9igwikh8vk14ib0xiprgwgcj2g8zp9";
+      name = "kapptemplate-18.12.2.tar.xz";
     };
   };
   kate = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kate-18.12.1.tar.xz";
-      sha256 = "0p9j9r2ffqh6p5pdxhk1pi8km1ypdsjs1h0g4ncnzwpvkir1rhk7";
-      name = "kate-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kate-18.12.2.tar.xz";
+      sha256 = "1cbzhkz47gv3ibg1411jynjswqajdsffbib91ym5s4faf5dkhmlh";
+      name = "kate-18.12.2.tar.xz";
     };
   };
   katomic = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/katomic-18.12.1.tar.xz";
-      sha256 = "0pxj8vgx3ijvyznn5gvhv2scwbqhaqc2pmq2897b190vsx9mvkh6";
-      name = "katomic-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/katomic-18.12.2.tar.xz";
+      sha256 = "0kkg9kp9238rzprrhc9125y9vv4cgi9j4mjhx4v6cjg8ira4jmyj";
+      name = "katomic-18.12.2.tar.xz";
     };
   };
   kbackup = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kbackup-18.12.1.tar.xz";
-      sha256 = "0x42d7zssddhxdsx7vpvk4630c69pvllpfz40dqk2n3hghx9xvsw";
-      name = "kbackup-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kbackup-18.12.2.tar.xz";
+      sha256 = "12qxmy3dxjjqdrhblwr0anbalf54nls18fvgw0g123rqpnrbrj7a";
+      name = "kbackup-18.12.2.tar.xz";
     };
   };
   kblackbox = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kblackbox-18.12.1.tar.xz";
-      sha256 = "1wlwdfh23h175gsflmfmr63myds9vz3cs5dp8gr2zlxssdhc2s1p";
-      name = "kblackbox-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kblackbox-18.12.2.tar.xz";
+      sha256 = "11agyffg8r3g2gkll2cw34mznqi7hwn74jjqfc4rbsiapa1ga5lp";
+      name = "kblackbox-18.12.2.tar.xz";
     };
   };
   kblocks = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kblocks-18.12.1.tar.xz";
-      sha256 = "1fzsyr8g536k54j3lgqr52a1cmcdmv85z11afhkz2186smnc63pa";
-      name = "kblocks-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kblocks-18.12.2.tar.xz";
+      sha256 = "1k4wk2qjwr8yfisr12h1khd341ghm2m35br8jg20rck0w84y8ad5";
+      name = "kblocks-18.12.2.tar.xz";
     };
   };
   kblog = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kblog-18.12.1.tar.xz";
-      sha256 = "0zdqjgan05049md0483l4c27gfwqdzmmx7wv3bziy91kd9bmfv0x";
-      name = "kblog-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kblog-18.12.2.tar.xz";
+      sha256 = "0cfqg7xdnjqljjb32h403ksf8qy8ybx3cknmfybq6wc9w047kzh4";
+      name = "kblog-18.12.2.tar.xz";
     };
   };
   kbounce = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kbounce-18.12.1.tar.xz";
-      sha256 = "1209x02jip17n63ilvbi5knz4584k16c6zbrp8rg982qcabny355";
-      name = "kbounce-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kbounce-18.12.2.tar.xz";
+      sha256 = "148h8hqmnjkxwssznil85d59pspjp6z16kch8243mc1vw254wmjp";
+      name = "kbounce-18.12.2.tar.xz";
     };
   };
   kbreakout = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kbreakout-18.12.1.tar.xz";
-      sha256 = "0myh4qncrvm2kd2gwvl7v2078cvv66czl9zsiava8lzq588wddwq";
-      name = "kbreakout-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kbreakout-18.12.2.tar.xz";
+      sha256 = "0951cwc4alf2hh0x5bc9bhhygadvqd062pw84k7ndk8c07sjjv8i";
+      name = "kbreakout-18.12.2.tar.xz";
     };
   };
   kbruch = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kbruch-18.12.1.tar.xz";
-      sha256 = "0jlq08c6zjmdalhbgh2fy5qghj65l12jn7wvr0j2h0s6fqck1djh";
-      name = "kbruch-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kbruch-18.12.2.tar.xz";
+      sha256 = "17gy4pcjd570bi2np4z9c07nfk6bq16pf6b21n6qbgn990hhwpvp";
+      name = "kbruch-18.12.2.tar.xz";
     };
   };
   kcachegrind = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcachegrind-18.12.1.tar.xz";
-      sha256 = "0w7fdsflqmkisap6mr805b6knf83nrjrr6bxi1snrl43ipy5ls29";
-      name = "kcachegrind-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcachegrind-18.12.2.tar.xz";
+      sha256 = "1aazinv5kbh0wwwp7v2ixcxymycsyxvjsg5i35cv8fc7av13l7y2";
+      name = "kcachegrind-18.12.2.tar.xz";
     };
   };
   kcalc = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcalc-18.12.1.tar.xz";
-      sha256 = "0ffafikh53yfwrsaiyxr4qxy01v8lv02y4xvj56qmhi429j9ax93";
-      name = "kcalc-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcalc-18.12.2.tar.xz";
+      sha256 = "1nqirg9q3rnr9vj0gdjar3mjiplwbpkc9b56iwp3943y172f6lyk";
+      name = "kcalc-18.12.2.tar.xz";
     };
   };
   kcalcore = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcalcore-18.12.1.tar.xz";
-      sha256 = "1383zmpw8nzx1fs3d55k38f3znbdc7rs21yrka6fmymgh5c3jkki";
-      name = "kcalcore-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcalcore-18.12.2.tar.xz";
+      sha256 = "0yb17p33rc8mgl8795sxgdiwcvpnj9vdlzg40lp1v5kmp2ya19jc";
+      name = "kcalcore-18.12.2.tar.xz";
     };
   };
   kcalutils = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcalutils-18.12.1.tar.xz";
-      sha256 = "0w6kc39j3m5db8s47q4wh4wm0szl9vwr455i26d99vv8jay6mbpp";
-      name = "kcalutils-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcalutils-18.12.2.tar.xz";
+      sha256 = "03b29d34nrjbvc5a29w832w3499lnabc3b8kagp6zz6pzahmk14d";
+      name = "kcalutils-18.12.2.tar.xz";
     };
   };
   kcharselect = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcharselect-18.12.1.tar.xz";
-      sha256 = "1p4ap7vs1nd9gr4z71h6cx6fz99k1lliz28ibbky9a60wvnlfim6";
-      name = "kcharselect-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcharselect-18.12.2.tar.xz";
+      sha256 = "1ialxn71a363r7yr3090cvsvr9sy238pd4cad8v75i3ymhjpmyak";
+      name = "kcharselect-18.12.2.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcolorchooser-18.12.1.tar.xz";
-      sha256 = "1lhnnywpfb4v1hwlc8h71lrvb145pc7wcaz7f7wf2kyh5pjkfbzn";
-      name = "kcolorchooser-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcolorchooser-18.12.2.tar.xz";
+      sha256 = "1cmmncdjnrh3crns7476a9lpbmqjwzhqmfsrwgj03j8rlikjp7y6";
+      name = "kcolorchooser-18.12.2.tar.xz";
     };
   };
   kcontacts = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcontacts-18.12.1.tar.xz";
-      sha256 = "0d32l8hhggcy6dyyps5im74k0psnxrwxa6yni5bmj8m0z7f298ba";
-      name = "kcontacts-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcontacts-18.12.2.tar.xz";
+      sha256 = "1v1syah1w25450y20p8iga2jw59gjyx07zbic6zp70lzn5yn79kr";
+      name = "kcontacts-18.12.2.tar.xz";
     };
   };
   kcron = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kcron-18.12.1.tar.xz";
-      sha256 = "0211xs7zwii5a93827rsnp1gkay78h2hs49lvdc2kah9ccsh0kzn";
-      name = "kcron-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kcron-18.12.2.tar.xz";
+      sha256 = "1xyp33wa6x051z7c0c405apihjv9rjxkwiq6420ycljn2f9nv4dm";
+      name = "kcron-18.12.2.tar.xz";
     };
   };
   kdav = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdav-18.12.1.tar.xz";
-      sha256 = "0kr07p4gnxyzrgnbj7vkh93wmqwnvv8sc06i2yardr8qp6jhpg77";
-      name = "kdav-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdav-18.12.2.tar.xz";
+      sha256 = "1z3wjdh356rcc3nn3nyc25s7q2cz22q0qclml0drj7xg07izcyml";
+      name = "kdav-18.12.2.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdebugsettings-18.12.1.tar.xz";
-      sha256 = "1wbi0f82dwd7a8s6szg0yc2mraiinng9a5wjw8xjacgkyyjpqbr3";
-      name = "kdebugsettings-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdebugsettings-18.12.2.tar.xz";
+      sha256 = "0ywcl0d4ga889w27qkd1raix10a08cl45hna1jgks4pg918mc2zl";
+      name = "kdebugsettings-18.12.2.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kde-dev-scripts-18.12.1.tar.xz";
-      sha256 = "1k0xjlwpmdl2qpj4x04q9x299wmva2ds4y2wpayah865knvx91j3";
-      name = "kde-dev-scripts-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kde-dev-scripts-18.12.2.tar.xz";
+      sha256 = "1ikyq4wrx78blvx1n8s0xvxlalph3f6q78z5z9j4mznnp9y9kpkb";
+      name = "kde-dev-scripts-18.12.2.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kde-dev-utils-18.12.1.tar.xz";
-      sha256 = "06k01z2ljkcsdzz4zsdp8hr3flss552h0jgy25qv7y1izggk05dj";
-      name = "kde-dev-utils-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kde-dev-utils-18.12.2.tar.xz";
+      sha256 = "0iszf2v46p77vp8c6bzlvwvmx7b531n0f0v8m3srg3z9vn8isi8k";
+      name = "kde-dev-utils-18.12.2.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdeedu-data-18.12.1.tar.xz";
-      sha256 = "1pnjydj3g768z5zxwbfwvxvlhdbg9rscr3vd1dw4srs338lp0maq";
-      name = "kdeedu-data-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdeedu-data-18.12.2.tar.xz";
+      sha256 = "0pp5ayv7nnfbb9n4m201bp398zkr2x9q32bms4b31a3z5zyxg8x2";
+      name = "kdeedu-data-18.12.2.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdegraphics-mobipocket-18.12.1.tar.xz";
-      sha256 = "1bv3981nsy61m8shlwbry9yb37218s2q1k9fas3xgv1260rjmmfq";
-      name = "kdegraphics-mobipocket-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdegraphics-mobipocket-18.12.2.tar.xz";
+      sha256 = "0h8czrsmw1fam19y39wjkd2h2lazsmvx7kis4gvbgc4svd23y8sq";
+      name = "kdegraphics-mobipocket-18.12.2.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdegraphics-thumbnailers-18.12.1.tar.xz";
-      sha256 = "1rz578dz6nr3m23kd4njdcx01nmjgskxlla4zqgd33gg08kppmvj";
-      name = "kdegraphics-thumbnailers-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdegraphics-thumbnailers-18.12.2.tar.xz";
+      sha256 = "1zv9ra7zc6bsyj1i2zw6cz35ah5h9gjnnpmby8bvxkw52id5iwy0";
+      name = "kdegraphics-thumbnailers-18.12.2.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdenetwork-filesharing-18.12.1.tar.xz";
-      sha256 = "1zxkbcdndbr3sygwpiiw70pxb71hil1x8zj7lgq2yyw968ianah4";
-      name = "kdenetwork-filesharing-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdenetwork-filesharing-18.12.2.tar.xz";
+      sha256 = "1aidh667nyl5a7x1mrlk3sqan5996vhvrrl4hd4hn7xmrri10p67";
+      name = "kdenetwork-filesharing-18.12.2.tar.xz";
     };
   };
   kdenlive = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdenlive-18.12.1.tar.xz";
-      sha256 = "189p0sqlmfkaxsdiy1mh0mmskw6ha4zi64fx99w7wnbid8x52bjf";
-      name = "kdenlive-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdenlive-18.12.2.tar.xz";
+      sha256 = "05kd4fmdiyyj36gjxd3yljfy9dk4agq14xjqm8b4fszj1b55wrs7";
+      name = "kdenlive-18.12.2.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdepim-addons-18.12.1.tar.xz";
-      sha256 = "1gz6rqg39vl2arzs64srpr7xn1syxxiznz58gdss40152gz0hlsp";
-      name = "kdepim-addons-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdepim-addons-18.12.2.tar.xz";
+      sha256 = "08yddpn3dphi2ik02f842z775616qh25yr10863n14y52pljhv9l";
+      name = "kdepim-addons-18.12.2.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdepim-apps-libs-18.12.1.tar.xz";
-      sha256 = "06q306m09666jh4cx3w0bif81x424hxlvsf31wjhfzdp737xfq3i";
-      name = "kdepim-apps-libs-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdepim-apps-libs-18.12.2.tar.xz";
+      sha256 = "1p9q0ah069ywhizwgml22m5cgay03gayz14idyz943k0g1c9pq86";
+      name = "kdepim-apps-libs-18.12.2.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdepim-runtime-18.12.1.tar.xz";
-      sha256 = "1vb9rqzyjww7lkc3g2aw43ks7is1bg1nx2mbn8wvmc7cgga66nbc";
-      name = "kdepim-runtime-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdepim-runtime-18.12.2.tar.xz";
+      sha256 = "0ibf7xxz05f6w4mkszc10vcfhb0sd2x6f63gngs653v80fgcvmdp";
+      name = "kdepim-runtime-18.12.2.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdesdk-kioslaves-18.12.1.tar.xz";
-      sha256 = "05bds4r70ys4mygmjl5x5hcrygds57mqqmzfv79zq9hcfp2b0g69";
-      name = "kdesdk-kioslaves-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdesdk-kioslaves-18.12.2.tar.xz";
+      sha256 = "1v4c31i79w1xyrwmh0w529xrzc5dcw1ranqv1diacqhad5kqx8dq";
+      name = "kdesdk-kioslaves-18.12.2.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdesdk-thumbnailers-18.12.1.tar.xz";
-      sha256 = "1584qy2aa8q7zzgf2zxqw7p2h2l2xfgsa2mrmxaa36xaxbglcvkb";
-      name = "kdesdk-thumbnailers-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdesdk-thumbnailers-18.12.2.tar.xz";
+      sha256 = "0mn097vs6d58xhw5f7kji5kz0n342gwz6x9xvvpay43n5dbbln1n";
+      name = "kdesdk-thumbnailers-18.12.2.tar.xz";
     };
   };
   kdf = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdf-18.12.1.tar.xz";
-      sha256 = "0zr6k8di9fvzmgvh4s8ji81zdynpkg5yrnddlc9mgid0w9czaw11";
-      name = "kdf-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdf-18.12.2.tar.xz";
+      sha256 = "1cm3qxgxy56j3889q89ngrdp1bbbcvnn7ickpc0l15zc223xaicf";
+      name = "kdf-18.12.2.tar.xz";
     };
   };
   kdialog = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdialog-18.12.1.tar.xz";
-      sha256 = "0i4c2kjyp0dix12vxhj078h7vbylcqxgqx10hzwaszx3wlrycwa2";
-      name = "kdialog-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdialog-18.12.2.tar.xz";
+      sha256 = "0hn3qphrwvg94dlnbw06mb2ggkadmjaxjw2ar6sswsph7kzwdna7";
+      name = "kdialog-18.12.2.tar.xz";
     };
   };
   kdiamond = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kdiamond-18.12.1.tar.xz";
-      sha256 = "0j5g1gh267q528k0947brc8nvgq81690hqp7mrf90wxg8qp4ysm4";
-      name = "kdiamond-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kdiamond-18.12.2.tar.xz";
+      sha256 = "1fqadjc3yfsi20l90lgxqyixd830rcwjikizf2z71lncdqcdq1z8";
+      name = "kdiamond-18.12.2.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/keditbookmarks-18.12.1.tar.xz";
-      sha256 = "0fnxmgfgnh8d6sg7g7ai53xywa22qv4pn4xxj503rjs4a3fsm3j1";
-      name = "keditbookmarks-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/keditbookmarks-18.12.2.tar.xz";
+      sha256 = "1h3pzy3ywbj65w4gkfa0h786352qfkdf36fdp9jkmss7k6x2ga5r";
+      name = "keditbookmarks-18.12.2.tar.xz";
     };
   };
   kfind = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kfind-18.12.1.tar.xz";
-      sha256 = "1vhi66syjhmc5i64ffgpilyxw9y10qb7633p3gx7vsnbjhvfx45b";
-      name = "kfind-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kfind-18.12.2.tar.xz";
+      sha256 = "0046b8vxz7dg3w4cp7715mqc58x9c9mbbsa32bpincwmp6012a2r";
+      name = "kfind-18.12.2.tar.xz";
     };
   };
   kfloppy = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kfloppy-18.12.1.tar.xz";
-      sha256 = "1fx40gb7h0z832qidn635jj7caipxcrzxmrbdfnj8ji2sczs1hyq";
-      name = "kfloppy-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kfloppy-18.12.2.tar.xz";
+      sha256 = "1wshmjafrmg40dmg0nznm7mf2ypqwsfwidmv7128d6x4wlbapzhg";
+      name = "kfloppy-18.12.2.tar.xz";
     };
   };
   kfourinline = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kfourinline-18.12.1.tar.xz";
-      sha256 = "1dwa4nw6998ljbppr4bhwpdg201djk5rjrzjgfs5xv0pynamph0g";
-      name = "kfourinline-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kfourinline-18.12.2.tar.xz";
+      sha256 = "0y29siskhl2pfqj4s4j2ghvhzd5yc7y2z0jf55wskfv4prnc7j2x";
+      name = "kfourinline-18.12.2.tar.xz";
     };
   };
   kgeography = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kgeography-18.12.1.tar.xz";
-      sha256 = "02xir13p0r67vx3csdra9nza82a25k807cjl3w2pq3dqcg9grrcf";
-      name = "kgeography-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kgeography-18.12.2.tar.xz";
+      sha256 = "1fkb6zj7x75ddp0ff5r771fzi1lma756gz07pvff6l662hmi3skh";
+      name = "kgeography-18.12.2.tar.xz";
     };
   };
   kget = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kget-18.12.1.tar.xz";
-      sha256 = "0jlpih49rifpqzxzgjc4kv3hv7y42v6pcamyvrmk6q1768lqp7nb";
-      name = "kget-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kget-18.12.2.tar.xz";
+      sha256 = "0q4w318jlz18c0kddng3pklbsw7l083paa8f0hsvjk7ipqnd41kd";
+      name = "kget-18.12.2.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kgoldrunner-18.12.1.tar.xz";
-      sha256 = "19qdw319lzfhmmmmawdpb0dlkz9k1iz6imkwf1qndfv89b6wklba";
-      name = "kgoldrunner-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kgoldrunner-18.12.2.tar.xz";
+      sha256 = "1s2vm09f9aww9d9jwf82w5k5vyl0506a6z7nswn5sx99ybzigwsm";
+      name = "kgoldrunner-18.12.2.tar.xz";
     };
   };
   kgpg = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kgpg-18.12.1.tar.xz";
-      sha256 = "1rar3hj3wc9vpxc81h0ly1mi87m9cdx17j58k9n02q91jqb8892y";
-      name = "kgpg-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kgpg-18.12.2.tar.xz";
+      sha256 = "05ip5djgr0ksafriczvk530pcmm92jgz26n18gxa4r2lbmb279w0";
+      name = "kgpg-18.12.2.tar.xz";
     };
   };
   khangman = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/khangman-18.12.1.tar.xz";
-      sha256 = "10wk0xdrs6pldg8j5bnsbdx835isxrapb1gm9gx4vjj49riq062q";
-      name = "khangman-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/khangman-18.12.2.tar.xz";
+      sha256 = "0g2kldn4g88d8vxmfq1zdhb7s65hs89g5627rqz691gpglhcs11l";
+      name = "khangman-18.12.2.tar.xz";
     };
   };
   khelpcenter = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/khelpcenter-18.12.1.tar.xz";
-      sha256 = "143f61ngvljm4046q4allwxhx6fis0hd92xdqk8955xwdf42fq6y";
-      name = "khelpcenter-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/khelpcenter-18.12.2.tar.xz";
+      sha256 = "1ykk37k6kfdl13vkz1cwyjpgiy7w9rnblwiyz898k471pclq8b8k";
+      name = "khelpcenter-18.12.2.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kidentitymanagement-18.12.1.tar.xz";
-      sha256 = "1pl8yzrhfvkxcxasywzklhpx2477whn662s13c5mp6yhpxyxl5xq";
-      name = "kidentitymanagement-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kidentitymanagement-18.12.2.tar.xz";
+      sha256 = "13xg6hvn1i6fs5nkv3l8q2hir0ma3m5cj4gpw5mjlcr9l1k43z8v";
+      name = "kidentitymanagement-18.12.2.tar.xz";
     };
   };
   kig = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kig-18.12.1.tar.xz";
-      sha256 = "0cc093gwq2cr4ir3rdfkhijjsjvjddw4n7hvrxbshv7pqmnbrjgc";
-      name = "kig-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kig-18.12.2.tar.xz";
+      sha256 = "01n4h1r37hy8pivr5717ws3fm0p7h82gh1jhp37xy0xpphcky5k8";
+      name = "kig-18.12.2.tar.xz";
     };
   };
   kigo = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kigo-18.12.1.tar.xz";
-      sha256 = "07m3p9r59c4qfwpgipb024mzxi4safiidpypm8gmx87vbsqc99f2";
-      name = "kigo-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kigo-18.12.2.tar.xz";
+      sha256 = "1jhldbrihs5v83hn2bhnfmsmh10i38rnmbzaanzlk9q6v6i2l0yc";
+      name = "kigo-18.12.2.tar.xz";
     };
   };
   killbots = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/killbots-18.12.1.tar.xz";
-      sha256 = "12jbvqmi0cx5ma7lai67qamml7qig269vhvjrcvm7jwlg0qx8v43";
-      name = "killbots-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/killbots-18.12.2.tar.xz";
+      sha256 = "111hxn7zbv4p1cs410afmlhigsdp5lfh7acbgzk2p81mv9fq8nz7";
+      name = "killbots-18.12.2.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kimagemapeditor-18.12.1.tar.xz";
-      sha256 = "1mqzd3ja27c4askz9cxfaf6g8wcwlasjka79h4dmvjrw4rkqs4y4";
-      name = "kimagemapeditor-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kimagemapeditor-18.12.2.tar.xz";
+      sha256 = "1zfhwkkagj5f1qyydlsvghd5z76773if0cc4fa23avynwyv2j81x";
+      name = "kimagemapeditor-18.12.2.tar.xz";
     };
   };
   kimap = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kimap-18.12.1.tar.xz";
-      sha256 = "1v1qd91pr4xx0wsvvqlg8pcsbyi0n7c90ki0pz8v8z2vay5fagnm";
-      name = "kimap-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kimap-18.12.2.tar.xz";
+      sha256 = "0klsr9il00m2nv12xmf8rxyp19ibbcq4x6x4grimzlc7bczkxjii";
+      name = "kimap-18.12.2.tar.xz";
     };
   };
   kio-extras = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kio-extras-18.12.1.tar.xz";
-      sha256 = "17y5awdyck2zjrgb9l2s4rdyvp1pqc6jrdyjv5vhchjdkfb91vw3";
-      name = "kio-extras-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kio-extras-18.12.2.tar.xz";
+      sha256 = "0idbpsinlv2z0awm7ci4wi0r6g3npsjv259gnz9h3zpv608nmxqn";
+      name = "kio-extras-18.12.2.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kirigami-gallery-18.12.1.tar.xz";
-      sha256 = "1wrvhpdg2qk6ri1hjhdbk6w6rzyxamn6hxfl4mjcaip9gamjlbr0";
-      name = "kirigami-gallery-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kirigami-gallery-18.12.2.tar.xz";
+      sha256 = "08lhm663hbb8l7p8m4qy0rnrmqfx8x7136v8jnlygd7vvchpcyvp";
+      name = "kirigami-gallery-18.12.2.tar.xz";
     };
   };
   kiriki = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kiriki-18.12.1.tar.xz";
-      sha256 = "1sxn7qvhyaaf4681hx1hgv2mmfhn64qn6q0rad9vps69cb1rx7pz";
-      name = "kiriki-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kiriki-18.12.2.tar.xz";
+      sha256 = "1ipzdhndmq8nm6nggi15ac9dgpxjl1v7ym96wpz45rf6i4q1j5nc";
+      name = "kiriki-18.12.2.tar.xz";
     };
   };
   kiten = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kiten-18.12.1.tar.xz";
-      sha256 = "1d964cc7bkr1vgsbbnm9c8na2nls3kmfk9wfkrzdgnj2643dl947";
-      name = "kiten-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kiten-18.12.2.tar.xz";
+      sha256 = "1w1vznddlchlqnj5mlk5nlg52vfhx40iwhfcmpscaw5h5mlkv78q";
+      name = "kiten-18.12.2.tar.xz";
     };
   };
   kitinerary = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kitinerary-18.12.1.tar.xz";
-      sha256 = "14bkyi4xj00i8bzjq6z68y67iyylix0c1n8wr1nz0s05pmlg8sws";
-      name = "kitinerary-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kitinerary-18.12.2.tar.xz";
+      sha256 = "1hjqxdab652iiwwwcbb376ghjnnm67svcn4mk7w0ca04wajfz1c8";
+      name = "kitinerary-18.12.2.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kjumpingcube-18.12.1.tar.xz";
-      sha256 = "0i7lj2qi3mdvghpxyhwiakivxsd85ahy427d418sdykh7dfmn9ih";
-      name = "kjumpingcube-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kjumpingcube-18.12.2.tar.xz";
+      sha256 = "14lj88dllzpqlw3faicpwvj01pw2rzvd8bf8wgwc3qvz7bljsp53";
+      name = "kjumpingcube-18.12.2.tar.xz";
     };
   };
   kldap = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kldap-18.12.1.tar.xz";
-      sha256 = "117w3jk4i77p8a7dvj03kgxqlhgbkmhyl7w282gl38kxyr7z8hbn";
-      name = "kldap-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kldap-18.12.2.tar.xz";
+      sha256 = "1x77sz6snl7jc82l0irgbrmlhkcii93bk586dj2qkhbapgi26vyy";
+      name = "kldap-18.12.2.tar.xz";
     };
   };
   kleopatra = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kleopatra-18.12.1.tar.xz";
-      sha256 = "1njgfigld774r9xyckip118svxrkylh0a5ib5y8976zb0v71m5mj";
-      name = "kleopatra-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kleopatra-18.12.2.tar.xz";
+      sha256 = "0j666fzbgn62jn6jxar8bbgxrhh3g1zs8ahpgx9cfcnvbxkzjiz8";
+      name = "kleopatra-18.12.2.tar.xz";
     };
   };
   klettres = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/klettres-18.12.1.tar.xz";
-      sha256 = "0xxrkx468wx2f3gb3d77i648xxmy6bq6q0nq121fk2apgdp2dzqk";
-      name = "klettres-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/klettres-18.12.2.tar.xz";
+      sha256 = "05wrh6a9y0yldln2mz5694kj7d09pi40d69356r17c43b7dc9dir";
+      name = "klettres-18.12.2.tar.xz";
     };
   };
   klickety = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/klickety-18.12.1.tar.xz";
-      sha256 = "14jvifvm47q0ca7jq7d152l53nswhbwggs0q067n3chmf07g2izy";
-      name = "klickety-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/klickety-18.12.2.tar.xz";
+      sha256 = "0rnrj6sp5ran0xki54607ia6747l1w8dalfxxwnjrk4l99f8p37w";
+      name = "klickety-18.12.2.tar.xz";
     };
   };
   klines = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/klines-18.12.1.tar.xz";
-      sha256 = "1bs7vaqs67232msmsrsfi9avbqrzvyjihsakzxpkn976xwql3zxf";
-      name = "klines-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/klines-18.12.2.tar.xz";
+      sha256 = "0bdv31mw0ghgbjj9bmxdvhmvrrdddbpd0d6hcxpjfq5ayhi2k5kq";
+      name = "klines-18.12.2.tar.xz";
     };
   };
   kmag = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmag-18.12.1.tar.xz";
-      sha256 = "1ig9fbnza2xvxvd1adh9riv3zmrdmm0km8jpqjmh124i8g416qpw";
-      name = "kmag-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmag-18.12.2.tar.xz";
+      sha256 = "1z61k0zmg41vfr7826a49qmlidrp8a2wp452vqdkai3l8c5bms8y";
+      name = "kmag-18.12.2.tar.xz";
     };
   };
   kmahjongg = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmahjongg-18.12.1.tar.xz";
-      sha256 = "0ajml6xy4ljmrn5qbvy08mcf5v5jqzmclsbr6811rrxqxb5fqbqd";
-      name = "kmahjongg-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmahjongg-18.12.2.tar.xz";
+      sha256 = "10r855kczhircf87pbcb9qw8s3qfbf61mrvszxq1srwfs8477l9h";
+      name = "kmahjongg-18.12.2.tar.xz";
     };
   };
   kmail = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmail-18.12.1.tar.xz";
-      sha256 = "1wakrrlxp3v0k93hx2c8p136a3hd746l8fxks0g3cwvhl1immxw7";
-      name = "kmail-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmail-18.12.2.tar.xz";
+      sha256 = "12awgj36n6xy54hhi89jkxw1z89xdjacgkhhnzifcdg06xmf78nz";
+      name = "kmail-18.12.2.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmail-account-wizard-18.12.1.tar.xz";
-      sha256 = "0v3lwgk3b30ggv6573r6k5z09lcpfzspp5znnsn4650fgrrzg2j3";
-      name = "kmail-account-wizard-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmail-account-wizard-18.12.2.tar.xz";
+      sha256 = "101k5wcdjc7mypm9bzbv4s0kzq9dffhhmsknn39agrfygk6qya1x";
+      name = "kmail-account-wizard-18.12.2.tar.xz";
     };
   };
   kmailtransport = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmailtransport-18.12.1.tar.xz";
-      sha256 = "1ybaps485ic2m8nfy63kw6x7f3l2l67lhyy5zsm7rjipbaqgi2vm";
-      name = "kmailtransport-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmailtransport-18.12.2.tar.xz";
+      sha256 = "1zhgv6andwqzncqgj7swybk48nf5f312ax6k1v6fsdp7i5b57b82";
+      name = "kmailtransport-18.12.2.tar.xz";
     };
   };
   kmbox = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmbox-18.12.1.tar.xz";
-      sha256 = "0anh25klbgb67ynl9mlcny2mrawsd98mzyffvgsd8xkback684zf";
-      name = "kmbox-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmbox-18.12.2.tar.xz";
+      sha256 = "141m0mq6w1c4c8hcz7jb29lns9d3s5xq81bjbn39pxfr99gvrg1n";
+      name = "kmbox-18.12.2.tar.xz";
     };
   };
   kmime = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmime-18.12.1.tar.xz";
-      sha256 = "05kjfqaadkflyh1vabzgbx33vr3c70sm2nkp8r9dsa7kg3wij0n2";
-      name = "kmime-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmime-18.12.2.tar.xz";
+      sha256 = "1x9kbnd0d7q2hn837xsdc4gmc4wirysq1nb00wwv6mi51hmj1hy7";
+      name = "kmime-18.12.2.tar.xz";
     };
   };
   kmines = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmines-18.12.1.tar.xz";
-      sha256 = "0dq1jirzb6ljhb7wdrrkyxvmlwg84xzhfikcn9v6nmz9f3pbliwi";
-      name = "kmines-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmines-18.12.2.tar.xz";
+      sha256 = "1m3a7np4w7718f4h2qzvgq1ipmjqx17aqpxvmmy4969s9nicyf4w";
+      name = "kmines-18.12.2.tar.xz";
     };
   };
   kmix = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmix-18.12.1.tar.xz";
-      sha256 = "1ra7jmi5xlq9gbh7csv40sxr20lv8dz659m1jx4ixkzppcj42s73";
-      name = "kmix-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmix-18.12.2.tar.xz";
+      sha256 = "0vqfhchjdkc15zqrh7144v07l1ji12xcgrfi776hh9m4bx44jq62";
+      name = "kmix-18.12.2.tar.xz";
     };
   };
   kmousetool = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmousetool-18.12.1.tar.xz";
-      sha256 = "07ywyxkm510faaqzywp5rw0lr2x1djhyhkjwyv8l42iw7231bn8x";
-      name = "kmousetool-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmousetool-18.12.2.tar.xz";
+      sha256 = "1dh9yxvj85j0vb6f4b5lssb5bzz5whcbqlvzxwh0g9adwmlf606z";
+      name = "kmousetool-18.12.2.tar.xz";
     };
   };
   kmouth = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmouth-18.12.1.tar.xz";
-      sha256 = "1g82shlrfm70ddfy2zfv12gv8hwzavz47q4qsyblyzq329kwgww5";
-      name = "kmouth-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmouth-18.12.2.tar.xz";
+      sha256 = "1kibnr3pmqrpp8grpgwsimh1zvmqm80gvbjksdjg7wqpkfvahmy3";
+      name = "kmouth-18.12.2.tar.xz";
     };
   };
   kmplot = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kmplot-18.12.1.tar.xz";
-      sha256 = "0xl913pajyrhadld2ij9y0ai2w558wa60qfx1y1xwsjfm8124qgf";
-      name = "kmplot-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kmplot-18.12.2.tar.xz";
+      sha256 = "1jvgx0w80zcgcwzfaj50vl0hnlf46d48bmkrd2fxlmhz70kzdfdb";
+      name = "kmplot-18.12.2.tar.xz";
     };
   };
   knavalbattle = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/knavalbattle-18.12.1.tar.xz";
-      sha256 = "1p03c980w4d10mkmvm01imi7vg6cp3wqz0wvw2d5vz47i0jhm2w8";
-      name = "knavalbattle-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/knavalbattle-18.12.2.tar.xz";
+      sha256 = "0hlyxdj7cfdsl3y8z6hplyzylszdyri6zji4sy04vllxywi8xx4q";
+      name = "knavalbattle-18.12.2.tar.xz";
     };
   };
   knetwalk = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/knetwalk-18.12.1.tar.xz";
-      sha256 = "0x5794f91b84l4d8hgkqi33rdqa7s1plhprhmbfvsi4grpms6c0c";
-      name = "knetwalk-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/knetwalk-18.12.2.tar.xz";
+      sha256 = "19yvgfvizb7fb3y871b2vyvxz5qjnxwxmfryhgv6cjiwy5701j80";
+      name = "knetwalk-18.12.2.tar.xz";
     };
   };
   knights = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/knights-18.12.1.tar.xz";
-      sha256 = "17n7zi100q62wjavfr87369yqp2mjxqz0lyqalagjp25d80z18l2";
-      name = "knights-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/knights-18.12.2.tar.xz";
+      sha256 = "06dkrnkpa6gjjhyzxc3a7c82kldb9ay93pia2nx4q2gx5ydb8608";
+      name = "knights-18.12.2.tar.xz";
     };
   };
   knotes = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/knotes-18.12.1.tar.xz";
-      sha256 = "12n40znf9vczvbf5xfj4zsxwbj2rdj7l1iasmiiil2md8iyjs6dz";
-      name = "knotes-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/knotes-18.12.2.tar.xz";
+      sha256 = "146bhap7g1nbj7iv4n2qii8qcnwcf9l3xv58jl89bjmq22q1f17i";
+      name = "knotes-18.12.2.tar.xz";
     };
   };
   kolf = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kolf-18.12.1.tar.xz";
-      sha256 = "072nmvsxm8ky1nz2pp6ri74ms3rql0qqg004mzbbq061dil4k63i";
-      name = "kolf-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kolf-18.12.2.tar.xz";
+      sha256 = "199fx1gfpj88xrpvkw0vwl8lf41492g91cnv1a0d0ykbsmlp4166";
+      name = "kolf-18.12.2.tar.xz";
     };
   };
   kollision = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kollision-18.12.1.tar.xz";
-      sha256 = "0idjjfgj8fk0c0l5i6x80cg20p1rpq6kab8z9rh2izvg1v6h7qvl";
-      name = "kollision-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kollision-18.12.2.tar.xz";
+      sha256 = "04n8s8q3h32pmx40j96j3yci57l79b2wa41nvpvbxx0bmbzsmchg";
+      name = "kollision-18.12.2.tar.xz";
     };
   };
   kolourpaint = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kolourpaint-18.12.1.tar.xz";
-      sha256 = "0h454h5rzk0wki8lbmz57xx3859c27sy9vk1mwawfj963785f2nd";
-      name = "kolourpaint-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kolourpaint-18.12.2.tar.xz";
+      sha256 = "11i85hags5qc86qcwv9rglv9fx7z7b4dg64cimbni24w1x9p99f9";
+      name = "kolourpaint-18.12.2.tar.xz";
     };
   };
   kompare = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kompare-18.12.1.tar.xz";
-      sha256 = "099fkxmk7g19l07lf2v3hmqrgfd17fbsv4m5cxdjci8alizw8pp9";
-      name = "kompare-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kompare-18.12.2.tar.xz";
+      sha256 = "00ihkps3pxd55znf7h2mqlfiqjjvarixx7c5p0d0his1v951ifrr";
+      name = "kompare-18.12.2.tar.xz";
     };
   };
   konqueror = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/konqueror-18.12.1.tar.xz";
-      sha256 = "08j4x2xi1iv5661gjpcakp2dmdhvhw3jad98kq3xj9989s7phpfy";
-      name = "konqueror-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/konqueror-18.12.2.tar.xz";
+      sha256 = "0qra1vq52v7v76h9r9xihrjx39wck1hz13pvqdcj52i1aw3hxlmi";
+      name = "konqueror-18.12.2.tar.xz";
     };
   };
   konquest = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/konquest-18.12.1.tar.xz";
-      sha256 = "0mlk2vm53nc9dc7ca9ah3ly9qs94md24pi2gmv68pz1ysr51i483";
-      name = "konquest-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/konquest-18.12.2.tar.xz";
+      sha256 = "1cxy9g4qg5nz30r8hjvqxvsvwi54mm3zvf2qgxy76hni34g2sp0f";
+      name = "konquest-18.12.2.tar.xz";
     };
   };
   konsole = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/konsole-18.12.1.tar.xz";
-      sha256 = "15w1jizs4q6mivv7qjkf0gkqlz0jnrz7b2i59r3kx2fvwwwl18rg";
-      name = "konsole-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/konsole-18.12.2.tar.xz";
+      sha256 = "0mmbrna0fj5j0yjc2617hflcn247f33g1hb02s2nsjqqcgcl3may";
+      name = "konsole-18.12.2.tar.xz";
     };
   };
   kontact = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kontact-18.12.1.tar.xz";
-      sha256 = "0bqn9vh75wpkks1l9hd2bm33k1im356x2091xlnnzs70m4gjxhag";
-      name = "kontact-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kontact-18.12.2.tar.xz";
+      sha256 = "1ghigk8qjy4i7jlyblvkr3rvar0zbwdkx19ir4ja7pshmvsw24mm";
+      name = "kontact-18.12.2.tar.xz";
     };
   };
   kontactinterface = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kontactinterface-18.12.1.tar.xz";
-      sha256 = "0khba3wnpwji4mm5n56bcnffd1v9w4a1b1r7lhlz88dqkakqyb61";
-      name = "kontactinterface-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kontactinterface-18.12.2.tar.xz";
+      sha256 = "048gnnfi2hsrbkkw9lh3nqzx44danr6fdg0q5c933pqabgvzx2hf";
+      name = "kontactinterface-18.12.2.tar.xz";
     };
   };
   kopete = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kopete-18.12.1.tar.xz";
-      sha256 = "12q62nj287qc4gz8q66spk1d0xykrwkphwaxrh2i3sd07bjmyzqs";
-      name = "kopete-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kopete-18.12.2.tar.xz";
+      sha256 = "0qzk70z6apbx7g596b2i5nycm0narjmk4ac2zsdcc2nmx8bd9nj8";
+      name = "kopete-18.12.2.tar.xz";
     };
   };
   korganizer = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/korganizer-18.12.1.tar.xz";
-      sha256 = "1g8wjrghzxgx9xhqf98z9xlq5svl2v931ifczsfkvs9d3smx2zsg";
-      name = "korganizer-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/korganizer-18.12.2.tar.xz";
+      sha256 = "1zndq9hrk5gzaf2nh6gn73q227vmk3zk82z5ka7xpb7vl5l5pzxa";
+      name = "korganizer-18.12.2.tar.xz";
     };
   };
   kpat = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kpat-18.12.1.tar.xz";
-      sha256 = "1ami2bssnjm01k3i6bqqciszablkw6975hac2d8zzvg2bz8g4a2a";
-      name = "kpat-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kpat-18.12.2.tar.xz";
+      sha256 = "02ib9kp9yf9ckcw6q9rl4kb631q9wqbrjhsax7dyng5rnmn93zk6";
+      name = "kpat-18.12.2.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kpimtextedit-18.12.1.tar.xz";
-      sha256 = "13ki9gjgakyqcxx4hvs0plqgw0rqx0z95dnyaqv1safqkwrr76hb";
-      name = "kpimtextedit-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kpimtextedit-18.12.2.tar.xz";
+      sha256 = "1bvxl199ji3rkk3px68cdnxwkp5ifhigi1frb58kgvr30fxv86bl";
+      name = "kpimtextedit-18.12.2.tar.xz";
     };
   };
   kpkpass = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kpkpass-18.12.1.tar.xz";
-      sha256 = "1sw3gpvai71lliq4y1snxrhzi9jhl1vxkimlxl2nmhg951nzd4xx";
-      name = "kpkpass-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kpkpass-18.12.2.tar.xz";
+      sha256 = "1mkqwxlfaascmsrcd8vvpgc2hydnjrg476l5bdvd4j1b9lri3mhd";
+      name = "kpkpass-18.12.2.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kqtquickcharts-18.12.1.tar.xz";
-      sha256 = "0i8qww267q797pxk3k66d09b0dp7ixbxf92p5bsqf7z4p2graayl";
-      name = "kqtquickcharts-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kqtquickcharts-18.12.2.tar.xz";
+      sha256 = "05rb0f1vgwm9bdnxxs52gfgnhagfwhbfbly1gagvxd9f62xkxsj7";
+      name = "kqtquickcharts-18.12.2.tar.xz";
     };
   };
   krdc = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/krdc-18.12.1.tar.xz";
-      sha256 = "1smdav92rfr92mxk8q7wcmmvrf746vn2xyw36hyszq561ycgwwrx";
-      name = "krdc-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/krdc-18.12.2.tar.xz";
+      sha256 = "0k8vj7mqnc12l33vkaqqqk3h221ivi0l2dl9i91zpmpy1mhzbyy1";
+      name = "krdc-18.12.2.tar.xz";
     };
   };
   kreversi = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kreversi-18.12.1.tar.xz";
-      sha256 = "171w76xv9dbhy7pxs9swq7xknrwkjk5ndgq4waj6m5dh0109qmx4";
-      name = "kreversi-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kreversi-18.12.2.tar.xz";
+      sha256 = "0mnsnzlafszx58wnmymcqfb0y3xfdavc8mb6x6r4s0v67dxjx4si";
+      name = "kreversi-18.12.2.tar.xz";
     };
   };
   krfb = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/krfb-18.12.1.tar.xz";
-      sha256 = "0bhhlp4ask2xqzq9igw0akxr0gb0iilaljwqrcw91fx36sxq46p4";
-      name = "krfb-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/krfb-18.12.2.tar.xz";
+      sha256 = "0jjng4wy6367ndixgpy3igd9lbgp0l4ppn149942rgdgf99idr5m";
+      name = "krfb-18.12.2.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kross-interpreters-18.12.1.tar.xz";
-      sha256 = "0k57qprmpspp9b8vb124h1whgyskmwd6q7l60vswqizc64xa2src";
-      name = "kross-interpreters-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kross-interpreters-18.12.2.tar.xz";
+      sha256 = "1c3706ynvy2iczshrxl0xjx3l0xxzi6fzawhabvk376qbjg7hs3i";
+      name = "kross-interpreters-18.12.2.tar.xz";
     };
   };
   kruler = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kruler-18.12.1.tar.xz";
-      sha256 = "1wfxapw6grx860wa6fyya8fnvlrpmdzsz64fnx64h0mky09j21r6";
-      name = "kruler-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kruler-18.12.2.tar.xz";
+      sha256 = "0cpnq2gfa8bd6il1kxx4dg3r52kwmjswn855svqpdarp7xa5w0dk";
+      name = "kruler-18.12.2.tar.xz";
     };
   };
   kshisen = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kshisen-18.12.1.tar.xz";
-      sha256 = "0wz4jfrqqvzz2p5f6hwyj7rpijsnhbzmm2m7jhjrljjl5lfdqd3x";
-      name = "kshisen-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kshisen-18.12.2.tar.xz";
+      sha256 = "0crv9j4r79i1l8420y10lzz4kl52nzi978cx7c3rkwm7k9n9aps7";
+      name = "kshisen-18.12.2.tar.xz";
     };
   };
   ksirk = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksirk-18.12.1.tar.xz";
-      sha256 = "108bw284jsff3qgg98vzs93m6dl8wjfkmbrkjgij03w00jb47bqf";
-      name = "ksirk-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksirk-18.12.2.tar.xz";
+      sha256 = "10niwmz16bky2vzpja1fj77kwijcaydpdx9h8jhndl1x0x5wnb5z";
+      name = "ksirk-18.12.2.tar.xz";
     };
   };
   ksmtp = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksmtp-18.12.1.tar.xz";
-      sha256 = "0zj4gpfz2njrdnfbjy7s9xci0il7qmmzargkszgj9jdzpm5qlaas";
-      name = "ksmtp-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksmtp-18.12.2.tar.xz";
+      sha256 = "1zvl2cqhyhrxywdnz98j67b4abalpl1cl3bcypycqad9x4d5q959";
+      name = "ksmtp-18.12.2.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksnakeduel-18.12.1.tar.xz";
-      sha256 = "1l0gfh5vfcfnk3sdl8wsqbc2vcmsdf9frpngfacv4ndm4xc371ql";
-      name = "ksnakeduel-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksnakeduel-18.12.2.tar.xz";
+      sha256 = "0x5fxqxfrp1fapkkz5y0q8fjgacxfrd7hk05pwc9wiz2ybnifzz4";
+      name = "ksnakeduel-18.12.2.tar.xz";
     };
   };
   kspaceduel = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kspaceduel-18.12.1.tar.xz";
-      sha256 = "01pcnqpzbrnwxavmfpdib78kc44am9in711012j2621cccx2r9cw";
-      name = "kspaceduel-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kspaceduel-18.12.2.tar.xz";
+      sha256 = "03b1dlwdjwy2yx2vr0zzcnin89g8gbb38rnh5m60j2bfa10m4jf0";
+      name = "kspaceduel-18.12.2.tar.xz";
     };
   };
   ksquares = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksquares-18.12.1.tar.xz";
-      sha256 = "1gyd7qipp821jzn94yrw4b0d46ays0hs26q17hxnbx07hyfj3kcb";
-      name = "ksquares-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksquares-18.12.2.tar.xz";
+      sha256 = "07qn66w0vmn5idiykj4s3s82lrjyx3b03h46k6svv53bf7v55y8q";
+      name = "ksquares-18.12.2.tar.xz";
     };
   };
   ksudoku = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksudoku-18.12.1.tar.xz";
-      sha256 = "1cm5r4fkc7ha0c3mbcank9h2fhym7qc8k1q69lpmzrbm9hw2kgrs";
-      name = "ksudoku-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksudoku-18.12.2.tar.xz";
+      sha256 = "0xyph96d7nhi1qs055zl2q88ciccmxlff351xqxalf9158sigd7i";
+      name = "ksudoku-18.12.2.tar.xz";
     };
   };
   ksystemlog = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ksystemlog-18.12.1.tar.xz";
-      sha256 = "1s5b4j67q6nm7r4b1ibvypsd5z9la7cri7z1r7hzihv4nry8pk5c";
-      name = "ksystemlog-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ksystemlog-18.12.2.tar.xz";
+      sha256 = "1nzi0491bgzcpxdrj48kqi5rcqyziz2c47cr970s8c5ggxraiqaj";
+      name = "ksystemlog-18.12.2.tar.xz";
     };
   };
   kteatime = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kteatime-18.12.1.tar.xz";
-      sha256 = "01p4d61d16k2pppf51sz52y0w4qc1dyqnmhjlnr5w75rfmwvvivg";
-      name = "kteatime-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kteatime-18.12.2.tar.xz";
+      sha256 = "0r6i50ijhnvhi29v6f26c8gr36pdlwaqxaf7ka191nxrlqrfw4s9";
+      name = "kteatime-18.12.2.tar.xz";
     };
   };
   ktimer = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktimer-18.12.1.tar.xz";
-      sha256 = "0wqkfvbdcnwh1jzn2ac7k4pa8amr51ajhljc95mvps03m9d92rsf";
-      name = "ktimer-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktimer-18.12.2.tar.xz";
+      sha256 = "0vzhwskbrsapj7p93jpgmwsmqwmwci325f0dpib6pm5d1n9kmf0p";
+      name = "ktimer-18.12.2.tar.xz";
     };
   };
   ktnef = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktnef-18.12.1.tar.xz";
-      sha256 = "0id7hkmgr5zc12zfrj5ydxyhgdrlx4ip1dsw301i27id104fqb69";
-      name = "ktnef-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktnef-18.12.2.tar.xz";
+      sha256 = "0s0a77452sf2sfyrxs6vah0zllfpf3aibh0i8ryhakhq3znxpcnw";
+      name = "ktnef-18.12.2.tar.xz";
     };
   };
   ktouch = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktouch-18.12.1.tar.xz";
-      sha256 = "0v3lhxx45l41bw14wi7n4k29d1c9xmacrscjyj84fmy09nlyyaa5";
-      name = "ktouch-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktouch-18.12.2.tar.xz";
+      sha256 = "03c2vv7c8nl1jy36zivfrggdna3lfjd2bqnpypdfvcw22sf2pk5x";
+      name = "ktouch-18.12.2.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-accounts-kcm-18.12.1.tar.xz";
-      sha256 = "1aswmp7504kpwlb37rvxx514ac5256h5lhwj9xl479vyxgaazxsn";
-      name = "ktp-accounts-kcm-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-accounts-kcm-18.12.2.tar.xz";
+      sha256 = "0s44inj7fliw8v2lvzg5nxvvn074fq4a9xsycharhphy3wsxi94w";
+      name = "ktp-accounts-kcm-18.12.2.tar.xz";
     };
   };
   ktp-approver = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-approver-18.12.1.tar.xz";
-      sha256 = "1jr5kxlj2229rknxhi5jsgdjgx9n0n5jx7lc4aa2c96kd843n2ah";
-      name = "ktp-approver-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-approver-18.12.2.tar.xz";
+      sha256 = "0ns387ayiy3az008lh1skmvii9mih519apbh9yfn7ryxxyns8613";
+      name = "ktp-approver-18.12.2.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-auth-handler-18.12.1.tar.xz";
-      sha256 = "1fwcibz8dh94xaprpyybn0dlh1fyd6rsx9zsx8cyxqhx96fq8v28";
-      name = "ktp-auth-handler-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-auth-handler-18.12.2.tar.xz";
+      sha256 = "1rjkkdjsn3pipcx30d5pbnzhcc27y3q359wfzpn9njspnsx808lg";
+      name = "ktp-auth-handler-18.12.2.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-call-ui-18.12.1.tar.xz";
-      sha256 = "1f63w374d9smz7147lax9zqfvikqhl2hllvnlb03zl49kh13s8h3";
-      name = "ktp-call-ui-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-call-ui-18.12.2.tar.xz";
+      sha256 = "0x22jfq260sf28gx7ikhch1dybsan2c6pfsr89c506rxcb68awm7";
+      name = "ktp-call-ui-18.12.2.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-common-internals-18.12.1.tar.xz";
-      sha256 = "1frnzsql9mk78bjfc2kpwmsf8nkx1ybhm1snq125kkzayqipvdkp";
-      name = "ktp-common-internals-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-common-internals-18.12.2.tar.xz";
+      sha256 = "1cqdrjavl8jl1643gibjjv70jlfihin31klg94pql6066gpbbrsj";
+      name = "ktp-common-internals-18.12.2.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-contact-list-18.12.1.tar.xz";
-      sha256 = "13aiy156372qapwddr2i3nf1jkzbj9905rvd55akwpa8sy70m3kw";
-      name = "ktp-contact-list-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-contact-list-18.12.2.tar.xz";
+      sha256 = "1f47pdawb7mgib4syhq13r9aw7awp6hh54cicdj92j44pp4q9pip";
+      name = "ktp-contact-list-18.12.2.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-contact-runner-18.12.1.tar.xz";
-      sha256 = "1grpgg3fgyzf97n60jmpjgviz5194awmrl6yfaal7hd1cdkfrs34";
-      name = "ktp-contact-runner-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-contact-runner-18.12.2.tar.xz";
+      sha256 = "0yxyz8s048m7hbmcnzdk8lj01876si2vwvdk8wb5l5psdw14bl8l";
+      name = "ktp-contact-runner-18.12.2.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-desktop-applets-18.12.1.tar.xz";
-      sha256 = "0iikcp7rvvrn7189kdzj1i4qzhkgh06gzr8hm49gy29qxqk36ykn";
-      name = "ktp-desktop-applets-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-desktop-applets-18.12.2.tar.xz";
+      sha256 = "1yscdyvsk5skz5ajriz8szfm7ma11hwjlq7dpr1iggs04gn8k9wx";
+      name = "ktp-desktop-applets-18.12.2.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-filetransfer-handler-18.12.1.tar.xz";
-      sha256 = "04dnh7yb0jajs79xh1wyq9d48nklvldc7lnk1lp194iz8yydvylx";
-      name = "ktp-filetransfer-handler-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-filetransfer-handler-18.12.2.tar.xz";
+      sha256 = "1mb4sz5fg9n4c3i35gx5xv260l7qy61ydghyxx4shjp3qajpk1qc";
+      name = "ktp-filetransfer-handler-18.12.2.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-kded-module-18.12.1.tar.xz";
-      sha256 = "0kmw8pifb4xry3zqpq671rh39ziaka8zx60p5xzs10rl17rmxwzs";
-      name = "ktp-kded-module-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-kded-module-18.12.2.tar.xz";
+      sha256 = "091v54kz1ncivanksjw7cb4ymz8aasmnb8klq9r2p54lw8ww27bc";
+      name = "ktp-kded-module-18.12.2.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-send-file-18.12.1.tar.xz";
-      sha256 = "01i059vsaydw410sv15vzwysgxcy2n9wm3qcnal4fx7wgw5xx163";
-      name = "ktp-send-file-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-send-file-18.12.2.tar.xz";
+      sha256 = "0xch1id3wvdxmymlda2b1lqg0mm60nsg32ga5idnfzg0y7gc549a";
+      name = "ktp-send-file-18.12.2.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktp-text-ui-18.12.1.tar.xz";
-      sha256 = "14smhdcvy0v1s1rbkss1g6jyzfm6y1nqjp8a9wcbygbzh88g0bjy";
-      name = "ktp-text-ui-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktp-text-ui-18.12.2.tar.xz";
+      sha256 = "0q3wqw31c9fnr852bjsrk30l36kvwpgb955k3a234bpqjmzccr4l";
+      name = "ktp-text-ui-18.12.2.tar.xz";
     };
   };
   ktuberling = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/ktuberling-18.12.1.tar.xz";
-      sha256 = "0h0w2knfs97bzxaja3dkc78fjfymic09b6zid41kxd4mi41lngkk";
-      name = "ktuberling-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/ktuberling-18.12.2.tar.xz";
+      sha256 = "0h68r55j6w0ns9vfzwzzcddxim241rv30m9mp6l9ngz01s4xvl7g";
+      name = "ktuberling-18.12.2.tar.xz";
     };
   };
   kturtle = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kturtle-18.12.1.tar.xz";
-      sha256 = "0b2505gmys2p11ryj7bqr60zgh0ydp16xidhkv6hhykmrmp2bsm1";
-      name = "kturtle-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kturtle-18.12.2.tar.xz";
+      sha256 = "0l78hxcvday3i7bvxx92snplklj837f4xkav0xh9x6drqdbb2lqi";
+      name = "kturtle-18.12.2.tar.xz";
     };
   };
   kubrick = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kubrick-18.12.1.tar.xz";
-      sha256 = "0vq8djk5xc00cz4a2inbw62x9pigxxjcxi92h8qayigi7cf9xrll";
-      name = "kubrick-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kubrick-18.12.2.tar.xz";
+      sha256 = "0xhy5qs2lkig3ff34sqg6phxxvacimicaanqgvk8hqirrqxizg01";
+      name = "kubrick-18.12.2.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kwalletmanager-18.12.1.tar.xz";
-      sha256 = "1d3kdxc53n2ss73r9ld6rr5w9zhvkglrcbw8whq2hsam79mh0vsn";
-      name = "kwalletmanager-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kwalletmanager-18.12.2.tar.xz";
+      sha256 = "1gv7gfmr6bwjr0n0rpqcj5r5vz67n4cc9dcb5vicw2gkb4jm6a3i";
+      name = "kwalletmanager-18.12.2.tar.xz";
     };
   };
   kwave = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kwave-18.12.1.tar.xz";
-      sha256 = "150lqffzzyb2ajyg97sprzbm6zq1iq4psl6vics51lw7sybwj4m3";
-      name = "kwave-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kwave-18.12.2.tar.xz";
+      sha256 = "1ab7kg0xc3dsczz97l1mfrb7q7lr6lycffn9p3sx3dl600bdqx7z";
+      name = "kwave-18.12.2.tar.xz";
     };
   };
   kwordquiz = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/kwordquiz-18.12.1.tar.xz";
-      sha256 = "1da9jjdk2avdmdm16s63h0hk5swml37afwdnsd777ilj2x8a5ndf";
-      name = "kwordquiz-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/kwordquiz-18.12.2.tar.xz";
+      sha256 = "05mw8ny08qc4z8q3j2vnsn4a52mddciiwnxqaanza8i0gc3swqlc";
+      name = "kwordquiz-18.12.2.tar.xz";
     };
   };
   libgravatar = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libgravatar-18.12.1.tar.xz";
-      sha256 = "1a7b46zqv5m7c9arfmcxhrcnrkcligz3ryygxv801zfa7277l8j6";
-      name = "libgravatar-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libgravatar-18.12.2.tar.xz";
+      sha256 = "12fhhy53dlpyybps517na0v6gfwakpxwwqfy42hjwyhql9rh0src";
+      name = "libgravatar-18.12.2.tar.xz";
     };
   };
   libkcddb = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkcddb-18.12.1.tar.xz";
-      sha256 = "1k9rbkf12g1hsn23nyhc65zrppkikk8xplm7l321kxpnq2prm155";
-      name = "libkcddb-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkcddb-18.12.2.tar.xz";
+      sha256 = "0ckxq72rplzphbmb64jk7k3jdn6b7561vag3m21m344y145cdcsf";
+      name = "libkcddb-18.12.2.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkcompactdisc-18.12.1.tar.xz";
-      sha256 = "0v7fh9s9qbljgfjyi3bd9w7wp69y4qjg0jj8cmn11snrsd8zzaac";
-      name = "libkcompactdisc-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkcompactdisc-18.12.2.tar.xz";
+      sha256 = "1y15i0lk23mq6ykqy6v7c4gjgnry6dpm958pps6wpb5cjfwjld5i";
+      name = "libkcompactdisc-18.12.2.tar.xz";
     };
   };
   libkdcraw = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkdcraw-18.12.1.tar.xz";
-      sha256 = "1g58cpzqzl6vl62lbrqd8fyscxspqypxq4lyj3d2k9b0b66hjc6c";
-      name = "libkdcraw-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkdcraw-18.12.2.tar.xz";
+      sha256 = "07rzvxmqw580kiw9basir2lgyb6r83dyvyph9i0x9nj9g038m3f1";
+      name = "libkdcraw-18.12.2.tar.xz";
     };
   };
   libkdegames = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkdegames-18.12.1.tar.xz";
-      sha256 = "0iksk5gnl860xcmpaj56wxaamhm9zhjnyszj4nssppssn8kr1r65";
-      name = "libkdegames-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkdegames-18.12.2.tar.xz";
+      sha256 = "0hsqkqd7z39nf9rs75ix75hf113cbn67q33xfgkqx6mbxrzfa87c";
+      name = "libkdegames-18.12.2.tar.xz";
     };
   };
   libkdepim = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkdepim-18.12.1.tar.xz";
-      sha256 = "1qvzj68p630mzafwyv7f3q1fd615yca7amc0q7kp2cs08fnv67fp";
-      name = "libkdepim-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkdepim-18.12.2.tar.xz";
+      sha256 = "14lmvv54lx7x8qq9m99k91qgms2j54b0flbwbwiy3s583iyzaibr";
+      name = "libkdepim-18.12.2.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkeduvocdocument-18.12.1.tar.xz";
-      sha256 = "0zgl0dw8sb5lffzv580nql04i0n31ma8569wrhh75kg12qb5yd7w";
-      name = "libkeduvocdocument-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkeduvocdocument-18.12.2.tar.xz";
+      sha256 = "1d2wgnfvhfvicyy8vi93vh6zm8bl53bsair41p0qn10xznndwfh7";
+      name = "libkeduvocdocument-18.12.2.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkexiv2-18.12.1.tar.xz";
-      sha256 = "1jgk14dgf30czsah0mjrs7lsll0s4aks2075pfmvrnsl71vfbsj3";
-      name = "libkexiv2-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkexiv2-18.12.2.tar.xz";
+      sha256 = "1jb8wlfcg21ijskcp8mrvxsg275mydzngxbbaw077m4zpjdgjjn9";
+      name = "libkexiv2-18.12.2.tar.xz";
     };
   };
   libkgapi = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkgapi-18.12.1.tar.xz";
-      sha256 = "1g5mzdw4mrlqhi9zby51m1sgkq1gjmkd7smja287kjf7whdx0sn3";
-      name = "libkgapi-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkgapi-18.12.2.tar.xz";
+      sha256 = "19wn8vhfny2cc5d3q511cphahwp07mf0s910ixn4s9by74ra06h4";
+      name = "libkgapi-18.12.2.tar.xz";
     };
   };
   libkgeomap = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkgeomap-18.12.1.tar.xz";
-      sha256 = "0ijf71ss8qirrgx45x4wnry049d2bllgnlzm8gll4mj1hv9jhjdz";
-      name = "libkgeomap-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkgeomap-18.12.2.tar.xz";
+      sha256 = "10nldh8yw1q1dywgvjg4a8jlbxr2snfnnsrw1v1gaz2pwwnjr6g2";
+      name = "libkgeomap-18.12.2.tar.xz";
     };
   };
   libkipi = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkipi-18.12.1.tar.xz";
-      sha256 = "1372kmqni0vb8bryv0h30pljikabjdq44v1fjpgg81f4v1n4pfxv";
-      name = "libkipi-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkipi-18.12.2.tar.xz";
+      sha256 = "1sdjlsp4mqjk0n9wcg9y1h3wpwgyp8lsah31n27g6f146frwrrs9";
+      name = "libkipi-18.12.2.tar.xz";
     };
   };
   libkleo = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkleo-18.12.1.tar.xz";
-      sha256 = "1p1bw0wzwg2zccgkqs50j92rzkpvcspjdj85zanmryg568mz9r1x";
-      name = "libkleo-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkleo-18.12.2.tar.xz";
+      sha256 = "02m60k8j4w1ammpbnadj7v6iib8vnh0lw37a4hjcbwsabzylk06q";
+      name = "libkleo-18.12.2.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkmahjongg-18.12.1.tar.xz";
-      sha256 = "1q590f7l10a1zjcg3dv3ns1003xrnr7zlmff03zg3a9zcqj11kwv";
-      name = "libkmahjongg-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkmahjongg-18.12.2.tar.xz";
+      sha256 = "0qd90ydlzgy3nhx60dbl60dbn59v0r7hmfcgwaw4hvk0p20yh707";
+      name = "libkmahjongg-18.12.2.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libkomparediff2-18.12.1.tar.xz";
-      sha256 = "0ik6bclbipp01gfy3zfkijvl5m0y3z2dfxr76jvzmi53ypm7g0xn";
-      name = "libkomparediff2-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libkomparediff2-18.12.2.tar.xz";
+      sha256 = "1i38xchmi9bf2gz5jg89gqbdyac6qrrsr8brdyynncd7f8yhddni";
+      name = "libkomparediff2-18.12.2.tar.xz";
     };
   };
   libksane = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libksane-18.12.1.tar.xz";
-      sha256 = "15dgc5dshs6yzv03wvc5xvqfz70gqy51a0r54qzbr5fc9s6pywr8";
-      name = "libksane-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libksane-18.12.2.tar.xz";
+      sha256 = "1lzqq6hmfvnnjmgkf7bvm09d33lmhfb7dhniq8iq6ajjmy21w00k";
+      name = "libksane-18.12.2.tar.xz";
     };
   };
   libksieve = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/libksieve-18.12.1.tar.xz";
-      sha256 = "0kcg94bsww3vlc3vpybw20c4iax0bfkamicy7hwyyyzwgx38dvd1";
-      name = "libksieve-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/libksieve-18.12.2.tar.xz";
+      sha256 = "05my6qld76j889w9b191qnkdrm9w14gqwpnniyrb6y26h3irwjq2";
+      name = "libksieve-18.12.2.tar.xz";
     };
   };
   lokalize = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/lokalize-18.12.1.tar.xz";
-      sha256 = "1spzi7zbckvxy3izmcqjnslmqf4vgr7zrwa0idmqi4q59dcsgw9g";
-      name = "lokalize-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/lokalize-18.12.2.tar.xz";
+      sha256 = "1nyhvyrkv6xdp4xir4xczwnk6n5l5f06b0vjvllriymlki8rihzf";
+      name = "lokalize-18.12.2.tar.xz";
     };
   };
   lskat = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/lskat-18.12.1.tar.xz";
-      sha256 = "0603lxw1fxz9vpawy59z3qga0f1bvvgv9yqk29b16fmp5hf5qgxm";
-      name = "lskat-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/lskat-18.12.2.tar.xz";
+      sha256 = "0wj26xs7whankkpga6xi4s60jmghry7l2kpw2vkks30hxpp92cns";
+      name = "lskat-18.12.2.tar.xz";
     };
   };
   mailcommon = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/mailcommon-18.12.1.tar.xz";
-      sha256 = "0l1b115vnxfl2ykwnj09ikv7vlfa5bvfzlii6jj2znkmspi9y7r2";
-      name = "mailcommon-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/mailcommon-18.12.2.tar.xz";
+      sha256 = "006q9l6xq79fm1zd6lf0q4q2znhwvv4qvh3kmacavc68gbsnbpcm";
+      name = "mailcommon-18.12.2.tar.xz";
     };
   };
   mailimporter = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/mailimporter-18.12.1.tar.xz";
-      sha256 = "1k8gqjabcvafcvsqwclvz58r15k1bpz52wnnnbwcp0y27ab08a98";
-      name = "mailimporter-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/mailimporter-18.12.2.tar.xz";
+      sha256 = "0mqan9xgyszvpjrs6wv4bpxq1sb2m09by1fqwc7an5hmnckxch36";
+      name = "mailimporter-18.12.2.tar.xz";
     };
   };
   marble = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/marble-18.12.1.tar.xz";
-      sha256 = "0hamj04ma9qycfisjv48myxj1427rz7g0lmw7pwanzghg610fgwy";
-      name = "marble-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/marble-18.12.2.tar.xz";
+      sha256 = "1xz3hlida3n672as9rn6nawbvjlfy0iy6n6hm3l0brbz06jrs29v";
+      name = "marble-18.12.2.tar.xz";
     };
   };
   mbox-importer = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/mbox-importer-18.12.1.tar.xz";
-      sha256 = "1h2abj7v6v3rmvsv9bb1wj7sabhh9f35bx1yfk2hhfzf6l4r5f2n";
-      name = "mbox-importer-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/mbox-importer-18.12.2.tar.xz";
+      sha256 = "00qnsj24xjvqpjhqagspz5i5xx6xv9mjv3hpdrsbasxjysplz6ac";
+      name = "mbox-importer-18.12.2.tar.xz";
     };
   };
   messagelib = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/messagelib-18.12.1.tar.xz";
-      sha256 = "1hfk54w0dhp82fxa4q19d4224pjnw5f8m7ap4gwlrqdj350liqd8";
-      name = "messagelib-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/messagelib-18.12.2.tar.xz";
+      sha256 = "1ynbf2jlx2abi7w7fk6jhiw7j41zjya5aqhd3vmfa7xn88b37fq3";
+      name = "messagelib-18.12.2.tar.xz";
     };
   };
   minuet = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/minuet-18.12.1.tar.xz";
-      sha256 = "160wq3j7vcf1k0ayd8axg37ghj5ymn56g7znaz4gzc8ar1q5nccz";
-      name = "minuet-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/minuet-18.12.2.tar.xz";
+      sha256 = "0pc4n831w2pid5nz4cwzmp3364xi9hv6q91vvmcp8miwrwgqia90";
+      name = "minuet-18.12.2.tar.xz";
     };
   };
   okular = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/okular-18.12.1.tar.xz";
-      sha256 = "1k1srr2434j665v6m89vl7x42361pqxaw45dc5b4bhw8q2xfipyl";
-      name = "okular-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/okular-18.12.2.tar.xz";
+      sha256 = "0zrdc5ah3rkhv6mw8fn6b7pwhna7fq4blbc7ii5f9zinfpayxxyv";
+      name = "okular-18.12.2.tar.xz";
     };
   };
   palapeli = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/palapeli-18.12.1.tar.xz";
-      sha256 = "0pwflnnnbfxf185m3r4vdw5jpd5jld0wm0qnwk2gl41v2ahb5pqd";
-      name = "palapeli-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/palapeli-18.12.2.tar.xz";
+      sha256 = "120549gz2sic53kbz6dk9n37xzgcs8nbx1s3yzjg4jx6m9jjynwi";
+      name = "palapeli-18.12.2.tar.xz";
     };
   };
   parley = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/parley-18.12.1.tar.xz";
-      sha256 = "1yv4m9f4jhc36ffnrxd6rq5117rj163hs6835mkkzja7z13csn6z";
-      name = "parley-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/parley-18.12.2.tar.xz";
+      sha256 = "1j1h24v2rrvyc8xz8szlmkzxrv5vri97wxkdy5ylihf2cmp3cppl";
+      name = "parley-18.12.2.tar.xz";
     };
   };
   picmi = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/picmi-18.12.1.tar.xz";
-      sha256 = "0dmhvxy0g4jjbxk53bz1g1r8vqdzhzbcwg0f1ck85gz7f5g67b7v";
-      name = "picmi-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/picmi-18.12.2.tar.xz";
+      sha256 = "1fiiqjisd13cp93wymw06y8qbwvqq4qmvpqnj78ivsd563s3m0is";
+      name = "picmi-18.12.2.tar.xz";
     };
   };
   pimcommon = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/pimcommon-18.12.1.tar.xz";
-      sha256 = "09av3zdr463gjc877ipa5vz84yf4qpj2ixs9x4ajmfmsmb5m6w7z";
-      name = "pimcommon-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/pimcommon-18.12.2.tar.xz";
+      sha256 = "1sfkmd2w85fqsggf6vfgd32mmak83zvyvkxczaymlp8r4myrrwq8";
+      name = "pimcommon-18.12.2.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/pim-data-exporter-18.12.1.tar.xz";
-      sha256 = "111n4l9z3dazz7qhv67k00s88p515r8ai2sm419pbyfdn6wxpzmb";
-      name = "pim-data-exporter-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/pim-data-exporter-18.12.2.tar.xz";
+      sha256 = "03271ddg2y9hrk3cylgq4529514f2mz4isg1v4173aw6xbir5sgx";
+      name = "pim-data-exporter-18.12.2.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/pim-sieve-editor-18.12.1.tar.xz";
-      sha256 = "0i0jrmz4cyjcpapga89ixfqx7xg0nyk3r75ymfzw891fyhm7ns67";
-      name = "pim-sieve-editor-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/pim-sieve-editor-18.12.2.tar.xz";
+      sha256 = "1xaiqkadp7610kmzih31jfjgfmambcl18vw57hpypjysv8bbqzz8";
+      name = "pim-sieve-editor-18.12.2.tar.xz";
     };
   };
   poxml = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/poxml-18.12.1.tar.xz";
-      sha256 = "0hrpvpsy3mbyrikj68lr2af9m162w3nzhcpdqgrhsv5ji3j0bpqb";
-      name = "poxml-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/poxml-18.12.2.tar.xz";
+      sha256 = "0lm79mc9p1fb4634r8w2k8pqwyv8zrr4jgkjgjrq2q0a8akmi879";
+      name = "poxml-18.12.2.tar.xz";
     };
   };
   print-manager = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/print-manager-18.12.1.tar.xz";
-      sha256 = "01kk592gi2rrqwaxmfd1fycnya0rvjafxxv6lrk3rs0nm4g9phxr";
-      name = "print-manager-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/print-manager-18.12.2.tar.xz";
+      sha256 = "0skrg7kyxiwpp1jbcbyhid9rbp95bh3zw8r16s2vmq0ghl4f2pgs";
+      name = "print-manager-18.12.2.tar.xz";
     };
   };
   rocs = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/rocs-18.12.1.tar.xz";
-      sha256 = "0d34bv8ya5lrdrbqqlc927x4cdfjwyr8q2xbmx4c1vaw8w29glw9";
-      name = "rocs-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/rocs-18.12.2.tar.xz";
+      sha256 = "0cafimwmydjp133535m4851asyasrv9chv04mi4ba81lp76jqd6s";
+      name = "rocs-18.12.2.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/signon-kwallet-extension-18.12.1.tar.xz";
-      sha256 = "018vyzd3rspfsqansxfbv4q0izgj7dfpmzjj04x8pffg1w0x902n";
-      name = "signon-kwallet-extension-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/signon-kwallet-extension-18.12.2.tar.xz";
+      sha256 = "000hw61xzz6ynjvabz2z1ihvmrjrsfpx7j8v3apmhjgy5hbymffg";
+      name = "signon-kwallet-extension-18.12.2.tar.xz";
     };
   };
   spectacle = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/spectacle-18.12.1.tar.xz";
-      sha256 = "1r9iapwi1lp1p7x0dimblpmsizv1ys9708vdlzrk8q4m8rwn7ld9";
-      name = "spectacle-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/spectacle-18.12.2.tar.xz";
+      sha256 = "0g426j2gqg5bp9f3g698r8hlkn7sf3knhik0cyy0lsw697g32pp8";
+      name = "spectacle-18.12.2.tar.xz";
     };
   };
   step = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/step-18.12.1.tar.xz";
-      sha256 = "1gn8l09r5rllz1mypsw2wfjhijy0i0bi4lspp271dinms6ryx6p4";
-      name = "step-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/step-18.12.2.tar.xz";
+      sha256 = "0x6n4dyk46q1hd6m5xvzpdhxqxfzn2n111hx20idgdnn9pc84c0j";
+      name = "step-18.12.2.tar.xz";
     };
   };
   svgpart = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/svgpart-18.12.1.tar.xz";
-      sha256 = "06rvbav94ysifha47lp52pvpc77y33p4zq4yfbmyh1pqkiw5db2s";
-      name = "svgpart-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/svgpart-18.12.2.tar.xz";
+      sha256 = "08bwqznzd1nnmpkf0nx7hwm29wl1bbsmy25xld0cnaksb9a2w6nr";
+      name = "svgpart-18.12.2.tar.xz";
     };
   };
   sweeper = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/sweeper-18.12.1.tar.xz";
-      sha256 = "0bp0my9gf4n5p7v3g0q390lf9q4lh42mg2zngwadqcvrsi2w4av4";
-      name = "sweeper-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/sweeper-18.12.2.tar.xz";
+      sha256 = "1jidwnkra0hy3ricqqpv9fv0lm9s3lb3m926qkwcj6avj89x1l4q";
+      name = "sweeper-18.12.2.tar.xz";
     };
   };
   umbrello = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/umbrello-18.12.1.tar.xz";
-      sha256 = "12kk04frx8fxcih22nv5c1765wawlf7wpiscaqmzlmrpa611x65r";
-      name = "umbrello-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/umbrello-18.12.2.tar.xz";
+      sha256 = "0w4n2kxi1spxldcrkg3pcnrisi246ixfk89sxpzfmnz0aglv0ghs";
+      name = "umbrello-18.12.2.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "18.12.1";
+    version = "18.12.2";
     src = fetchurl {
-      url = "${mirror}/stable/applications/18.12.1/src/zeroconf-ioslave-18.12.1.tar.xz";
-      sha256 = "1gzr50kqlwd2d47yc2k6yz2v0w2gp10c7glhb61jpdzsqy7r7cvp";
-      name = "zeroconf-ioslave-18.12.1.tar.xz";
+      url = "${mirror}/stable/applications/18.12.2/src/zeroconf-ioslave-18.12.2.tar.xz";
+      sha256 = "082p0zh7l7frbxcq8rpq5ff3m9vnhwrrpn8sry8c38ivj3gz181s";
+      name = "zeroconf-ioslave-18.12.2.tar.xz";
     };
   };
 }
