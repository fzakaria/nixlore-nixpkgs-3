From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5: 5.14.0 -> 5.14.3
Date: Mon, 29 Oct 2018 08:21:41 +0000
Message-ID: <49377.patch.e5534fa7607b@nixpkgs.nixlore.dev>
In-Reply-To: <49377@nixpkgs.nixlore.dev>
References: <49377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49377/commits/e5534fa7607bc37673623fa589181edd092da183
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 360 ++++++++++++++++----------------
 2 files changed, 181 insertions(+), 181 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 64907e6271d8..312691dcc7ef 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.14.0/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.14.3/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 690f5fafef27..a4d90aa7e3d7 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,363 +3,363 @@
 
 {
   bluedevil = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/bluedevil-5.14.0.tar.xz";
-      sha256 = "0d1bw6cp2vwhs17j0bgc3gysy3g2syb1z0zwg28sa889l8a3qyv9";
-      name = "bluedevil-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/bluedevil-5.14.3.tar.xz";
+      sha256 = "048iyzps89caw6dr1x767byj8a7gcg9vl1fvnndabkhm3d71cgxk";
+      name = "bluedevil-5.14.3.tar.xz";
     };
   };
   breeze = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/breeze-5.14.0.tar.xz";
-      sha256 = "0gd95a7km0pqc0qinn2p0kv72j0ihdl96vs14f5jr5n78a2r7r9a";
-      name = "breeze-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/breeze-5.14.3.tar.xz";
+      sha256 = "19wm6krcnyis1vgs655jynvgm93k776drvjra4ysy378d2n3f1w6";
+      name = "breeze-5.14.3.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/breeze-grub-5.14.0.tar.xz";
-      sha256 = "17kghx9qv7flm2019alqg1a6pnacgczj1hc9sc0bvj8znh9hhxvh";
-      name = "breeze-grub-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/breeze-grub-5.14.3.tar.xz";
+      sha256 = "1nkf4av6xdx7q8z6hq0gdsmm38z5xawh1awpcjwc61dd8n55bn8a";
+      name = "breeze-grub-5.14.3.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/breeze-gtk-5.14.0.tar.xz";
-      sha256 = "1zlhyv26k3zqm2bbd9mk7123q5xy5g2cp6ayavhglgxxb8n0zyx9";
-      name = "breeze-gtk-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/breeze-gtk-5.14.3.tar.xz";
+      sha256 = "000w368cvyi8whbrp500jjcrdivm2fl7kwcn81fj8ydk7wn5pmyn";
+      name = "breeze-gtk-5.14.3.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/breeze-plymouth-5.14.0.tar.xz";
-      sha256 = "1ilf3cp7cg3lpkxvd8n7h33wvsbbikrvd514gan2ns16j9d4ziz1";
-      name = "breeze-plymouth-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/breeze-plymouth-5.14.3.tar.xz";
+      sha256 = "0fd8d5hwkhrd3n9ahfw99anh43azi28n5wh47ncrwdy7m81v4lgx";
+      name = "breeze-plymouth-5.14.3.tar.xz";
     };
   };
   discover = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/discover-5.14.0.tar.xz";
-      sha256 = "1chkf5hjpnb4laq5sn7rr8f4fv90mg4brdsx71cz1b5xbvgyy1sf";
-      name = "discover-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/discover-5.14.3.tar.xz";
+      sha256 = "12zx6p68yq5mhv459wy7y2f90nmw3n0n9l7xpb6g7k5ssmr1jqk4";
+      name = "discover-5.14.3.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/drkonqi-5.14.0.tar.xz";
-      sha256 = "0i5zgafkdxw6wqqfw81ygdmg5fffy2gkf6sciq7f8nfxxglw6pkp";
-      name = "drkonqi-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/drkonqi-5.14.3.tar.xz";
+      sha256 = "11k8mf45rjrqxb3pny96x6pz50x9hglpaspsmjz9w19b2drxg79i";
+      name = "drkonqi-5.14.3.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kactivitymanagerd-5.14.0.tar.xz";
-      sha256 = "03jxvf4mgh0wmphykskc8ra49ghrjv5in4mgzpafswn7w8q8gyii";
-      name = "kactivitymanagerd-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kactivitymanagerd-5.14.3.tar.xz";
+      sha256 = "0ham0p2zrjx47g12fad2gci56jiq5x57vgnpr29pypqrc3hqwsn5";
+      name = "kactivitymanagerd-5.14.3.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kde-cli-tools-5.14.0.tar.xz";
-      sha256 = "1n51vaiy073jzs051wlpll7652bb7vwg5qmravndhl8ibqrv7qaz";
-      name = "kde-cli-tools-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kde-cli-tools-5.14.3.tar.xz";
+      sha256 = "1ld4rhmjbm6xz5xri8r1zs4lr2d443372h7pqjs1hc3r836aivwa";
+      name = "kde-cli-tools-5.14.3.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kdecoration-5.14.0.tar.xz";
-      sha256 = "01gkl0yqplm1l2qa4gfw7rzi5zfdxq7d3a25qicdwhas69hc8nzm";
-      name = "kdecoration-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kdecoration-5.14.3.tar.xz";
+      sha256 = "0sifflfdz3md5ymlpkzp2pvccfr0gzw8dx87j1s5qk1b04fx9vg8";
+      name = "kdecoration-5.14.3.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kde-gtk-config-5.14.0.tar.xz";
-      sha256 = "0mb1am14hd3x5gkmy3vcg3wb9g29c8y38ywhr0f93riphws0nhvh";
-      name = "kde-gtk-config-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kde-gtk-config-5.14.3.tar.xz";
+      sha256 = "1m0vhgwm5zrk7sg4j71qmn2gsm5qhhgvcdpgryc64kjdk24lss31";
+      name = "kde-gtk-config-5.14.3.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kdeplasma-addons-5.14.0.tar.xz";
-      sha256 = "0k98ms851z2naw4rjmxldy6pl9a51mmwvq6c4znm2pnrw04jz15d";
-      name = "kdeplasma-addons-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kdeplasma-addons-5.14.3.tar.xz";
+      sha256 = "1rw84wfym722z6cl127gwma9npjzy0yj65fzr9rqpplks8il6m4m";
+      name = "kdeplasma-addons-5.14.3.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kgamma5-5.14.0.tar.xz";
-      sha256 = "17vb1bb4glw6ccd1s1chjm07lvpkklcvny7rdjgmz2r00vk6mjqy";
-      name = "kgamma5-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kgamma5-5.14.3.tar.xz";
+      sha256 = "03r866icbnk5q11zpnkxg3azcgbr6fp16b8mmsw7j4jl820shv4q";
+      name = "kgamma5-5.14.3.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/khotkeys-5.14.0.tar.xz";
-      sha256 = "0b2q4s0j6wji8112l89347fc8ph9vrf2p8ngig0c4dn4ayk7hqd1";
-      name = "khotkeys-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/khotkeys-5.14.3.tar.xz";
+      sha256 = "1arsjvxw7q6434y3c8l458ilmynqbdb30sdvfzgrlk19m1dqmkym";
+      name = "khotkeys-5.14.3.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kinfocenter-5.14.0.tar.xz";
-      sha256 = "0pc1jc7d26w2asa2yj8rr04rgjvmavlyhw3wd0dqv08rhr0rl7pj";
-      name = "kinfocenter-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kinfocenter-5.14.3.tar.xz";
+      sha256 = "1kapxxb4f4lia7yr4jmx83y0vwn6m1hrij05p5d1axy90jwmcy37";
+      name = "kinfocenter-5.14.3.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kmenuedit-5.14.0.tar.xz";
-      sha256 = "0ld9q5jq7zc6kz72pg9qqg10rbargkwyks657cnv8id1pna17bsr";
-      name = "kmenuedit-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kmenuedit-5.14.3.tar.xz";
+      sha256 = "0yikz8v3gawkbn1vds7i9xj2j4p1y8nv0adrhr4vwdii2ar37jvd";
+      name = "kmenuedit-5.14.3.tar.xz";
     };
   };
   kscreen = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kscreen-5.14.0.tar.xz";
-      sha256 = "1y28a96kal2gziga2vr6vg5swv2ynfiv3804n06v9847rd7s3ixk";
-      name = "kscreen-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kscreen-5.14.3.tar.xz";
+      sha256 = "0jn2d5373agh5b47v7xd17apbkpbrvl5z7x3n83k4q4j30q7pgs3";
+      name = "kscreen-5.14.3.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kscreenlocker-5.14.0.tar.xz";
-      sha256 = "1nyd8jy4ngpg51nq46cx038i4w1qak9zi4d4v69blkhzd65gckj1";
-      name = "kscreenlocker-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kscreenlocker-5.14.3.tar.xz";
+      sha256 = "1zn99zsn07fm4npf7l6n243bnn970pb818pfpbw9kgwjlh0nyms8";
+      name = "kscreenlocker-5.14.3.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/ksshaskpass-5.14.0.tar.xz";
-      sha256 = "0nqvr3z7058hfymw8gglnfmcxx976km6sf0msyd3ykfpymxsmz74";
-      name = "ksshaskpass-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/ksshaskpass-5.14.3.tar.xz";
+      sha256 = "1gh5hakc2i7m2scvf8nyrl8inkh1fsrggdydiwb02mg763lkk9nc";
+      name = "ksshaskpass-5.14.3.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/ksysguard-5.14.0.tar.xz";
-      sha256 = "0hbcx20r57lfh566q2974rs2kzlq5ghxadnd1ghiwz5141xh02bm";
-      name = "ksysguard-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/ksysguard-5.14.3.tar.xz";
+      sha256 = "1aw8r4ngq00lv0d38iddwdhlmmv97qiwqjvgzy4m20dfm7ldaldp";
+      name = "ksysguard-5.14.3.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kwallet-pam-5.14.0.tar.xz";
-      sha256 = "0cw173wbf105p7028xik33lm38z82b1rlc7090l4khwsgmwgff97";
-      name = "kwallet-pam-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kwallet-pam-5.14.3.tar.xz";
+      sha256 = "109jzfwf9b0c1mm5rq4jgiaf4sxad1wx4j9pmwxr4m17nf3ys5pg";
+      name = "kwallet-pam-5.14.3.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kwayland-integration-5.14.0.tar.xz";
-      sha256 = "19xbqb7m6hxyg8s8jdbg1x9qcfia2ypm0z4k6zgva6mwqwhqcbw1";
-      name = "kwayland-integration-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kwayland-integration-5.14.3.tar.xz";
+      sha256 = "117wvplwxhphk3yiy61dlid5nf42m869qkcsx5mlnjdwxglwgwfj";
+      name = "kwayland-integration-5.14.3.tar.xz";
     };
   };
   kwin = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kwin-5.14.0.tar.xz";
-      sha256 = "0rd6hkyg6n0w2jnj648sp7gs7n624igraz8ajyrglfzvxkxvqi8i";
-      name = "kwin-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kwin-5.14.3.tar.xz";
+      sha256 = "0yv8sa96rnaabi29mny17vyxswj4b4rgny75kznqnk6n01wjm4xy";
+      name = "kwin-5.14.3.tar.xz";
     };
   };
   kwrited = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/kwrited-5.14.0.tar.xz";
-      sha256 = "0s9lgi5a945xzpl1j5gdn65n8bywqlwfnrig56x90550achbvmlq";
-      name = "kwrited-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/kwrited-5.14.3.tar.xz";
+      sha256 = "1lzbrifsb9qvn4622rd3b0p5jfr67ql5rsd1lkw1jpib9ckzlrph";
+      name = "kwrited-5.14.3.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/libkscreen-5.14.0.tar.xz";
-      sha256 = "1fsi9cb724kwr0cll60dl9qh67290r3gp8lcsmlyw30zk9mqwgdi";
-      name = "libkscreen-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/libkscreen-5.14.3.tar.xz";
+      sha256 = "14zfmycnzf30jgbf1gcyp8kpipvn1w2sd6inrylyyf089565r9ai";
+      name = "libkscreen-5.14.3.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/libksysguard-5.14.0.tar.xz";
-      sha256 = "00s1dkiqykw2drlmvzs3hkdrkbk8n86s751kl4xlvcbslbijzcv0";
-      name = "libksysguard-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/libksysguard-5.14.3.tar.xz";
+      sha256 = "099cn9hmz5k10ms3wgskcdps91wmw8r0g52jknnid4ggb7vkpvkr";
+      name = "libksysguard-5.14.3.tar.xz";
     };
   };
   milou = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/milou-5.14.0.tar.xz";
-      sha256 = "1k413zs70ggsamwxxidlfjdf8aqrcnzznar86z30q3ki1y14xf1l";
-      name = "milou-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/milou-5.14.3.tar.xz";
+      sha256 = "16xqshzc4q2c0h9ihgmcqvyh181qacqz7c3amczzf4yc14xcsgxl";
+      name = "milou-5.14.3.tar.xz";
     };
   };
   oxygen = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/oxygen-5.14.0.tar.xz";
-      sha256 = "0kbafhzjkm61dpznx1w713jwyicj7qq76vk7zf6vz2g90b8c47na";
-      name = "oxygen-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/oxygen-5.14.3.tar.xz";
+      sha256 = "1q6xsk9aha6sxq98r28g6wg93ml6hcqd3b73ygrwgncx1rhia446";
+      name = "oxygen-5.14.3.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-browser-integration-5.14.0.tar.xz";
-      sha256 = "1s8cxlfyp8crq2j4appffnhc3cgx9igmqhxyyk9pr4jbb4cwv42b";
-      name = "plasma-browser-integration-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-browser-integration-5.14.3.tar.xz";
+      sha256 = "1fzxmrijrwh75ni5g79cy2dj6g6mja9vkgd3hqrbir7hmmrqs8b3";
+      name = "plasma-browser-integration-5.14.3.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-desktop-5.14.0.tar.xz";
-      sha256 = "0qrqd78bp9n73rr142wxiynxij2i8cw41ckgd46iw8an550v8s80";
-      name = "plasma-desktop-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-desktop-5.14.3.tar.xz";
+      sha256 = "0kn2l5ca0pmpfjalnbc53h892hj9kr0xv9070a0i09fn6qn4pxcs";
+      name = "plasma-desktop-5.14.3.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-integration-5.14.0.tar.xz";
-      sha256 = "1dv43iwh6rp5ldn16jd6krkab6nmplav47j5qvngcp88src31k47";
-      name = "plasma-integration-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-integration-5.14.3.tar.xz";
+      sha256 = "0iwfkv32s97s459ksbmrk6w3p5qkmg99yiy3prclq73pa7i176x9";
+      name = "plasma-integration-5.14.3.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-nm-5.14.0.tar.xz";
-      sha256 = "1pr4dg90vw22jzsrbhzx3rycyj9by8r4239ypprw0i5d9795mian";
-      name = "plasma-nm-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-nm-5.14.3.tar.xz";
+      sha256 = "0sgqb5izlfpk95vjyn65jg9mwidvlranzrdjq5nyyl47pf8nfigf";
+      name = "plasma-nm-5.14.3.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-pa-5.14.0.tar.xz";
-      sha256 = "1b95vyirgxfpjrccnl81bynlk3zdxz0bf7czsap0bnwhal0mcp2w";
-      name = "plasma-pa-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-pa-5.14.3.tar.xz";
+      sha256 = "1s1csabc6w9vmi0klckq5kvrfbkv2qn9jv7x8r3v6nx6wibc5y7r";
+      name = "plasma-pa-5.14.3.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-sdk-5.14.0.tar.xz";
-      sha256 = "0b5h7qvan0f5afdf4d19dmpalgbd9gyxgkq3r5h7axqdfdanz38f";
-      name = "plasma-sdk-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-sdk-5.14.3.tar.xz";
+      sha256 = "0sx7a24fzw15dwnlm574z8643sy4kqzcqai1v6l8078smqz4kdqc";
+      name = "plasma-sdk-5.14.3.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-tests-5.14.0.tar.xz";
-      sha256 = "01li04p44f1yajnjhvhhqd8mjwv8si5d02749p5dn0x80fkxgh9d";
-      name = "plasma-tests-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-tests-5.14.3.tar.xz";
+      sha256 = "0y975sv202gg68fnv3wycisx642vmb177zl7x9gkk66wdi5958gb";
+      name = "plasma-tests-5.14.3.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-vault-5.14.0.tar.xz";
-      sha256 = "1kclryjld7lanimr6n7r1b9y8wqgyjvcsky9cfq3ql1ssfc0ncm3";
-      name = "plasma-vault-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-vault-5.14.3.tar.xz";
+      sha256 = "05l96lnfni2vc92vsxjvzlwh0vd8kacmn1ywp3rwzklwdyzwwbw5";
+      name = "plasma-vault-5.14.3.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-workspace-5.14.0.tar.xz";
-      sha256 = "1fgz06dnszrrq5kqa3zn22cj93adz8vwg9n9vdihgi6c77rqlxyf";
-      name = "plasma-workspace-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-workspace-5.14.3.tar.xz";
+      sha256 = "0mrhlsgckin6n2njr9lmpd84qm515wfdvr4lbhs64dllmqa9c77f";
+      name = "plasma-workspace-5.14.3.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plasma-workspace-wallpapers-5.14.0.tar.xz";
-      sha256 = "10j006wc1l2hjw9s9w7sxwimpahrnlpidnrrdgwjp0fswmnyqj5c";
-      name = "plasma-workspace-wallpapers-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plasma-workspace-wallpapers-5.14.3.tar.xz";
+      sha256 = "09cwydr45bh367jqi31fax459pj0w4cia6y752869hcm0x55m4jb";
+      name = "plasma-workspace-wallpapers-5.14.3.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/plymouth-kcm-5.14.0.tar.xz";
-      sha256 = "0smjnh3adhsbp2ds8gvi5k3jq21i85zvaf9pvr0ih4nqpn4plalk";
-      name = "plymouth-kcm-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/plymouth-kcm-5.14.3.tar.xz";
+      sha256 = "0srv7ph43hcyly69d0jydrxncc2hq8xxy0ppm6g8pdyl06q06iag";
+      name = "plymouth-kcm-5.14.3.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.14.0";
+    version = "1-5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/polkit-kde-agent-1-5.14.0.tar.xz";
-      sha256 = "0bzz2qmxslmms7mrs4l8myg9byx0w7dz6xrmvi8v11wyk2lngsb0";
-      name = "polkit-kde-agent-1-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/polkit-kde-agent-1-5.14.3.tar.xz";
+      sha256 = "05qvwmbaj79m5myb8ah7873diflnqri2j3cwsr4y1i9wyjq2l5bw";
+      name = "polkit-kde-agent-1-5.14.3.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/powerdevil-5.14.0.tar.xz";
-      sha256 = "057hj7c3pq5a064ydx2r6kkf0q8lj7rl0jfrzcpr72s0yri3wcjr";
-      name = "powerdevil-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/powerdevil-5.14.3.tar.xz";
+      sha256 = "0css6lrb7bfm4l2piqi6cc28blw45kfxdxrn6q3d30nwb9jhsfj6";
+      name = "powerdevil-5.14.3.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/sddm-kcm-5.14.0.tar.xz";
-      sha256 = "0dz6iz0qf4ycfic1ad99cqxj05pa4m92m5l74as8pkqviv8mm33d";
-      name = "sddm-kcm-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/sddm-kcm-5.14.3.tar.xz";
+      sha256 = "0f25lyqrjq5kbqjh3bgxlgmfbii0nzgdf3pza8gnbmq8jfx58i5w";
+      name = "sddm-kcm-5.14.3.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/systemsettings-5.14.0.tar.xz";
-      sha256 = "0gywcc1zcqp7613gd7m9811plmmk8hr9frd2v0ari69ppm1ndmpj";
-      name = "systemsettings-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/systemsettings-5.14.3.tar.xz";
+      sha256 = "1ks6ib4n1gcmrac9q1cdas1c7xl86cvcz278anrw3ch2dfr7xppc";
+      name = "systemsettings-5.14.3.tar.xz";
     };
   };
   user-manager = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/user-manager-5.14.0.tar.xz";
-      sha256 = "17qdpdq1j53h49i71ri8f91fby9m47ngpd7gn6qp7gzsfcyqky3j";
-      name = "user-manager-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/user-manager-5.14.3.tar.xz";
+      sha256 = "043nc8nlxs6y9fqb2g574l2pjzdlklar9n5v1clrzqmxdrqva0ba";
+      name = "user-manager-5.14.3.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.14.0";
+    version = "5.14.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.14.0/xdg-desktop-portal-kde-5.14.0.tar.xz";
-      sha256 = "0xziyrrccv0jjjf8h8p5w2wx0qz745ilib1i2l50amy6dwy0k0s9";
-      name = "xdg-desktop-portal-kde-5.14.0.tar.xz";
+      url = "${mirror}/stable/plasma/5.14.3/xdg-desktop-portal-kde-5.14.3.tar.xz";
+      sha256 = "0g0b73ylhl6y7afdk2mxnsd809v6aby7vbw86zf82ymx23lmwg83";
+      name = "xdg-desktop-portal-kde-5.14.3.tar.xz";
     };
   };
 }
