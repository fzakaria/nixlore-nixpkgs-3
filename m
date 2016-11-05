From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] kde5.plasma: 5.8.2 -> 5.8.3
Date: Sat, 05 Nov 2016 19:53:29 +0000
Message-ID: <20197.patch.03b0810cc706@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/03b0810cc7069bd64fe819af0025436c5ca936a5
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39f0404fdbc3efe3bab2931c65b82b3381ff0ce3)
---
 pkgs/desktops/kde-5/plasma/fetch.sh |   2 +-
 pkgs/desktops/kde-5/plasma/srcs.nix | 320 ++++++++++++++--------------
 2 files changed, 161 insertions(+), 161 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/fetch.sh b/pkgs/desktops/kde-5/plasma/fetch.sh
index a5ddcf356771..0809f2d66930 100644
--- a/pkgs/desktops/kde-5/plasma/fetch.sh
+++ b/pkgs/desktops/kde-5/plasma/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.2/ -A '*.tar.xz' )
+WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.3/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/kde-5/plasma/srcs.nix b/pkgs/desktops/kde-5/plasma/srcs.nix
index 5fc836f10a8b..08daf740183d 100644
--- a/pkgs/desktops/kde-5/plasma/srcs.nix
+++ b/pkgs/desktops/kde-5/plasma/srcs.nix
@@ -3,323 +3,323 @@
 
 {
   bluedevil = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/bluedevil-5.8.2.tar.xz";
-      sha256 = "1m8bhvh27af8hwqyicsrqbxsfl6mmwlyc9y9cv5fh4rkf0lkcsnd";
-      name = "bluedevil-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/bluedevil-5.8.3.tar.xz";
+      sha256 = "1d05bzy1za7s9mlsh1drhlgjbb7z78jayhqml3zym05igs517la6";
+      name = "bluedevil-5.8.3.tar.xz";
     };
   };
   breeze = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/breeze-5.8.2.tar.xz";
-      sha256 = "1n87n2vaxgb7wpg5jmb6x6l1z6gwl8jh9kjrgaq0blm1qkhac3k8";
-      name = "breeze-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/breeze-5.8.3.tar.xz";
+      sha256 = "0apim1byibkbqkxb1f5ra53wfr4cwmrkdsx4ls7mph4iknr5wdwp";
+      name = "breeze-5.8.3.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/breeze-grub-5.8.2.tar.xz";
-      sha256 = "1q4i87xvxajz67lkdf9k9z6vy6l0wlirz31n043fyy32gw0mrmf1";
-      name = "breeze-grub-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/breeze-grub-5.8.3.tar.xz";
+      sha256 = "01yyhwccxrkmxi95rsg9645fd0i2ca97j425q0pxci9fg93bwl8k";
+      name = "breeze-grub-5.8.3.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/breeze-gtk-5.8.2.tar.xz";
-      sha256 = "1vdn7nh1vn8cjxd6cvaj12imd523g7qjc7rlhih6q76ly6h9hv7k";
-      name = "breeze-gtk-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/breeze-gtk-5.8.3.tar.xz";
+      sha256 = "1wm8v4fav9crk3wn3azsylymvcg67cgncv4zx1fy8rmblikp080g";
+      name = "breeze-gtk-5.8.3.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/breeze-plymouth-5.8.2.tar.xz";
-      sha256 = "1dkp0h3idzpfbvwrmjzn5sbq0077ndr36qh087yyhdjwj1mlk98r";
-      name = "breeze-plymouth-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/breeze-plymouth-5.8.3.tar.xz";
+      sha256 = "0gdl603kjxfrvcardinfq710j5gzzc6ky8ypzmr7myk5kl4i9gf3";
+      name = "breeze-plymouth-5.8.3.tar.xz";
     };
   };
   discover = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/discover-5.8.2.tar.xz";
-      sha256 = "00zmdr6di37rcqncss4z51557a8zzli7n01imjjv8h784vkn0p04";
-      name = "discover-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/discover-5.8.3.tar.xz";
+      sha256 = "18fqr15jw3hfbpq6ma3md89lqzmlilfbic6zd0pm9mvpmwawbjxh";
+      name = "discover-5.8.3.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kactivitymanagerd-5.8.2.tar.xz";
-      sha256 = "1dgdxpdxkdz0l498sadgfbp21by8d73r11ibb6mvxwmrba6q4lsc";
-      name = "kactivitymanagerd-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kactivitymanagerd-5.8.3.tar.xz";
+      sha256 = "18nkg64i7znyk29km8clcmpg5wrd60a0nbgdb6n0cnjjyra2ljfj";
+      name = "kactivitymanagerd-5.8.3.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kde-cli-tools-5.8.2.tar.xz";
-      sha256 = "1gwp6hkpfaijxxc1v4km6kcwrzvwagkn5dgl181xghra26ar0bca";
-      name = "kde-cli-tools-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kde-cli-tools-5.8.3.tar.xz";
+      sha256 = "02sa4l6mx6bfys44wcaf9mpfk3vrw65zzd1jx466xy0dda43kw9b";
+      name = "kde-cli-tools-5.8.3.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kdecoration-5.8.2.tar.xz";
-      sha256 = "0wbi6z3k9s18fi1vc7larnhwcdzrxrc13plpcnl365la8zrnp766";
-      name = "kdecoration-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kdecoration-5.8.3.tar.xz";
+      sha256 = "0d7q16ms3vrsrwc7fql3ly7hmbyx0v35llj9z8h1k642j3ci8jca";
+      name = "kdecoration-5.8.3.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kde-gtk-config-5.8.2.tar.xz";
-      sha256 = "16kn6wy71x1zjpfppiwpmj6skw97ni5pyg2b2af733spfbkx0ca7";
-      name = "kde-gtk-config-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kde-gtk-config-5.8.3.tar.xz";
+      sha256 = "0y3xykz8db3y92mnhbwld2wcsh4sqxacnmx899ig5xy08chqym3d";
+      name = "kde-gtk-config-5.8.3.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kdeplasma-addons-5.8.2.tar.xz";
-      sha256 = "18d9a2iwvr4klgm10yvsjjhszkc6zk26kmsay4c2q4pqbsvq7nqq";
-      name = "kdeplasma-addons-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kdeplasma-addons-5.8.3.tar.xz";
+      sha256 = "1ssk70rvfzi3a9mx514qsh5hld2v12kz3m4n7vpl9sq1fc5hq8k3";
+      name = "kdeplasma-addons-5.8.3.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kgamma5-5.8.2.tar.xz";
-      sha256 = "0l73w2arpvv7x4yawp044j781pwmwpijr23mwhfcmnw7bmc7g5vn";
-      name = "kgamma5-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kgamma5-5.8.3.tar.xz";
+      sha256 = "038i3dm6lxvlb5s6faxr5h6cw6xhymq71fnbphhbcbc1v08sa065";
+      name = "kgamma5-5.8.3.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/khotkeys-5.8.2.tar.xz";
-      sha256 = "17cmlny98ip0ckdafhlqm97p0rkrr9w2d18xf0hdxcypj13q4ba5";
-      name = "khotkeys-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/khotkeys-5.8.3.tar.xz";
+      sha256 = "0lqwsdbr38qhz79sgdg3m3wx70f6ys4bv8mhnczfs06mchzm6zy9";
+      name = "khotkeys-5.8.3.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kinfocenter-5.8.2.tar.xz";
-      sha256 = "1j1l3fczw7sy43dff0mcwpvyvfz4r7ja7zg7x8vq5v2hi3c3f865";
-      name = "kinfocenter-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kinfocenter-5.8.3.tar.xz";
+      sha256 = "1hs9yg15rhhm2lra472wq9f1ca7aj6wsd6drb538mdma53mz21pv";
+      name = "kinfocenter-5.8.3.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kmenuedit-5.8.2.tar.xz";
-      sha256 = "0r214s2pqm925l1mpzj4cwk73xvsf00wbm4g495dc63kwxpamx21";
-      name = "kmenuedit-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kmenuedit-5.8.3.tar.xz";
+      sha256 = "06zji52iw8d18nda87xh54d7q94aqddrfgp3i9lsir50bgabqnc7";
+      name = "kmenuedit-5.8.3.tar.xz";
     };
   };
   kscreen = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kscreen-5.8.2.tar.xz";
-      sha256 = "03i2zwpalq4d1y38bkwacvkqfanzdsdpafpqw17qjcan3jgxkkwr";
-      name = "kscreen-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kscreen-5.8.3.tar.xz";
+      sha256 = "07mldxxxna1y8ngam8l2h3bs1plvfgqhzj95ryprsfypls7pj1ny";
+      name = "kscreen-5.8.3.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kscreenlocker-5.8.2.tar.xz";
-      sha256 = "0may2h54yamzzd3jfv50skcxsws2liw36vb4smvyv9j8nvqvwyp1";
-      name = "kscreenlocker-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kscreenlocker-5.8.3.tar.xz";
+      sha256 = "039i01c48g3grfm6vn5zmgaazlv4lln8w3rx8d107rlfqslfq4gv";
+      name = "kscreenlocker-5.8.3.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/ksshaskpass-5.8.2.tar.xz";
-      sha256 = "1wk8jrwlr7lndsbhngkffvpjrqwi88x19vrxivb18gcr28m6403s";
-      name = "ksshaskpass-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/ksshaskpass-5.8.3.tar.xz";
+      sha256 = "0kvfnzbq6y9vs1a9yn3hf0cxbwdfs0mw440gsgjgbpmamnv4xpkj";
+      name = "ksshaskpass-5.8.3.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/ksysguard-5.8.2.tar.xz";
-      sha256 = "1myg260bn7bjv18wadwzfwns9jc63r5plk3psdf6w727hcmizvnn";
-      name = "ksysguard-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/ksysguard-5.8.3.tar.xz";
+      sha256 = "0a1mfm0gfsi1b79c7m62rk8pp6fsbvrqhv5b07rasapn53zwr6zd";
+      name = "ksysguard-5.8.3.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kwallet-pam-5.8.2.tar.xz";
-      sha256 = "1iw8cyr44kwjfqhf1ybnjy0pjv4yk87w3vir8j91an4mxhdcc2sb";
-      name = "kwallet-pam-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kwallet-pam-5.8.3.tar.xz";
+      sha256 = "1lbmzi0pimp2pw4g0dmrw0vpb2mmm64akzjzv0l72i6f4sylsqpd";
+      name = "kwallet-pam-5.8.3.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kwayland-integration-5.8.2.tar.xz";
-      sha256 = "12zmf11117y5zp307ymfy5gsjpcf97sqw1n3nzk55p9kzlfln1pa";
-      name = "kwayland-integration-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kwayland-integration-5.8.3.tar.xz";
+      sha256 = "1w717601ivpnfvjprlyh0qvcj61m8nh9qpsqmhsy7993jvm8wal4";
+      name = "kwayland-integration-5.8.3.tar.xz";
     };
   };
   kwin = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kwin-5.8.2.tar.xz";
-      sha256 = "04c9bvbd487pgf4l7a7vxaydjr9hwdjg149mzcxzm5y1nx7ll08y";
-      name = "kwin-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kwin-5.8.3.tar.xz";
+      sha256 = "0a3z17f1ma6yspbs4wyj1cp17hglf4xj1pmwya6nbf08d6gbxq1w";
+      name = "kwin-5.8.3.tar.xz";
     };
   };
   kwrited = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/kwrited-5.8.2.tar.xz";
-      sha256 = "1659783rca0hcisrhxz1bnimn0q17825sbs6zlwxlwsh2qq8fq23";
-      name = "kwrited-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/kwrited-5.8.3.tar.xz";
+      sha256 = "0s2fsxyw6x664pirbvkd5zf0zazhx9yxzv2xk8d8cb8gfbj32cc9";
+      name = "kwrited-5.8.3.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/libkscreen-5.8.2.tar.xz";
-      sha256 = "0p2nhgvr3cxq0js6zkcnhglwqffnrnws8vdi7lyl069y9r8lvp7c";
-      name = "libkscreen-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/libkscreen-5.8.3.tar.xz";
+      sha256 = "09jakk3yrnp0vf2dihalm08lndcvp18c6c4qjr1bg65cjij9fvx7";
+      name = "libkscreen-5.8.3.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/libksysguard-5.8.2.tar.xz";
-      sha256 = "158n30wbpsgbw3axhhsc58hnwhwdd02j3zc9hhcybmnbkfl5c96l";
-      name = "libksysguard-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/libksysguard-5.8.3.tar.xz";
+      sha256 = "11601hlrm6lm0vrw2icx2778g6yzd9fsgpa8s8rdwr0qw9i0wacy";
+      name = "libksysguard-5.8.3.tar.xz";
     };
   };
   milou = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/milou-5.8.2.tar.xz";
-      sha256 = "0ikba2xk2d4v66rhdln97d89avrkbhpjh1zir5ds3s103yyrj4q9";
-      name = "milou-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/milou-5.8.3.tar.xz";
+      sha256 = "03vr8ndr14ak111gq0hwlq4b5g1hwhbh3vk5b3xrk13bhxg6nfsl";
+      name = "milou-5.8.3.tar.xz";
     };
   };
   oxygen = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/oxygen-5.8.2.tar.xz";
-      sha256 = "1n0gfgn7m0953dd69nvl0ikp97zmcn3hjm01s43nxjma3gp8pqar";
-      name = "oxygen-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/oxygen-5.8.3.tar.xz";
+      sha256 = "0ircd8v5khgmpigazxy7pykiqk8maah28ypsh3z66aim0ni4h3jg";
+      name = "oxygen-5.8.3.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-desktop-5.8.2.tar.xz";
-      sha256 = "0023wb3fnk0cap7v2zwig6h3vqvykrwwq9vyl0xbsj5vzx3f8yqj";
-      name = "plasma-desktop-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-desktop-5.8.3.tar.xz";
+      sha256 = "0pkjkhwqgin203dkl5clnvc9l9jnk7dqaxh7h7rbc8d5bfjiwzg7";
+      name = "plasma-desktop-5.8.3.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-integration-5.8.2.tar.xz";
-      sha256 = "1z7pd5j7llac1iv4w4q4r9wysqi4shc65fcg6bh637gxqjgyq4rf";
-      name = "plasma-integration-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-integration-5.8.3.tar.xz";
+      sha256 = "196gxymfbrdjravgqk2ia2fpanim4l08a0vh5r13ppm7q7vzwz23";
+      name = "plasma-integration-5.8.3.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-nm-5.8.2.tar.xz";
-      sha256 = "035nhs8z977gp3d041ywnam1y4vk7458mx81f2qrx2bv8g6znq22";
-      name = "plasma-nm-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-nm-5.8.3.tar.xz";
+      sha256 = "1rsj0gl9plza7ykkp161ipvxlax67vdvns0fnq34sk9hg7s5ckb7";
+      name = "plasma-nm-5.8.3.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-pa-5.8.2.tar.xz";
-      sha256 = "1j55q4brjh77i1imr7pb9gp9a8vaynnr2ljdsm4jqsijwcjj1yhi";
-      name = "plasma-pa-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-pa-5.8.3.tar.xz";
+      sha256 = "1l3xdcrkvjpmmbzvyhqrs6y8xhkz5k1xkxlm3d3bx4x0mn24qmq4";
+      name = "plasma-pa-5.8.3.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-sdk-5.8.2.tar.xz";
-      sha256 = "0h6393qxwms0xdq69nyzs18kbyl6amzff26l20fqpp49xrqpq95y";
-      name = "plasma-sdk-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-sdk-5.8.3.tar.xz";
+      sha256 = "1jgv6yf7m9x2869cprbg2r9ka56ypmprvvznagb4zrjnjfdnqrm7";
+      name = "plasma-sdk-5.8.3.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-tests-5.8.2.tar.xz";
-      sha256 = "0ls8mxabvw39xb8nrl89n1jn0bkgykzx7hcv45q17aw5jm8s0wy5";
-      name = "plasma-tests-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-tests-5.8.3.tar.xz";
+      sha256 = "1aidrc3wi3z7lap5m193xqcahl0p2pdg9hddygzq6dr46r1ipbi4";
+      name = "plasma-tests-5.8.3.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-workspace-5.8.2.tar.xz";
-      sha256 = "1dxvxz9qvkg1h79j997qgs573l730w1g0n1dy78n344bnvn8zx44";
-      name = "plasma-workspace-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-workspace-5.8.3.tar.xz";
+      sha256 = "16h5flf346lwrdl35clkq0qv3i0fa4clxyyn3dvpsp9mvxdlabwb";
+      name = "plasma-workspace-5.8.3.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/plasma-workspace-wallpapers-5.8.2.tar.xz";
-      sha256 = "0wkkpl1n6ggicgj6lszmb661wrmddhq9wx3djr3hyvvi5r586rxi";
-      name = "plasma-workspace-wallpapers-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/plasma-workspace-wallpapers-5.8.3.tar.xz";
+      sha256 = "0dy3w60d4wbm571kbv6qshmrqf6r30j53hz92kkyiwgqja18ysg2";
+      name = "plasma-workspace-wallpapers-5.8.3.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.8.2";
+    version = "1-5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/polkit-kde-agent-1-5.8.2.tar.xz";
-      sha256 = "1ipli3xq4dc8lnyamqfzsjcfh3808gbw3qaaqksng2ki0i84aw8f";
-      name = "polkit-kde-agent-1-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/polkit-kde-agent-1-5.8.3.tar.xz";
+      sha256 = "04llryjkjzkzccfjwdhwcbkvp8wfgjfw4yabbq4kl1i2girimw0z";
+      name = "polkit-kde-agent-1-5.8.3.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/powerdevil-5.8.2.tar.xz";
-      sha256 = "0bjk08f3bliy4cz3pcs77qhsc3l82fqk3q0djiwgmsr77ksabj7x";
-      name = "powerdevil-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/powerdevil-5.8.3.tar.xz";
+      sha256 = "1im9sxzb4c3cplplzizfxdlyg1knm94y2hj9ssllxfggy5d38ps1";
+      name = "powerdevil-5.8.3.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/sddm-kcm-5.8.2.tar.xz";
-      sha256 = "1n3r2hjwrsxiwzzgkpf4xgp2645kzzdl49i91qcsqznhiqp7kjx3";
-      name = "sddm-kcm-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/sddm-kcm-5.8.3.tar.xz";
+      sha256 = "1cs29rb259zz06qwfhnjxzy2xzzqvfwpphz4whbyl5kn07bzah8d";
+      name = "sddm-kcm-5.8.3.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/systemsettings-5.8.2.tar.xz";
-      sha256 = "157knafprh4b689jjr8w4bqrh9kp92ggvf40s4ny8cfyjr2bzcvi";
-      name = "systemsettings-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/systemsettings-5.8.3.tar.xz";
+      sha256 = "0shac5659h928p2kq053kllw66j3sw6a06kczgck5lq28kxwh3mm";
+      name = "systemsettings-5.8.3.tar.xz";
     };
   };
   user-manager = {
-    version = "5.8.2";
+    version = "5.8.3";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.2/user-manager-5.8.2.tar.xz";
-      sha256 = "1344qvzrlswc69wvnaqic300wxra6ix6w6iczj29sprxsa5ycf91";
-      name = "user-manager-5.8.2.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.3/user-manager-5.8.3.tar.xz";
+      sha256 = "0kh9knr2rfrhakzdyf94cap19v21ciglammdp4svyql7drwfvq8v";
+      name = "user-manager-5.8.3.tar.xz";
     };
   };
 }
