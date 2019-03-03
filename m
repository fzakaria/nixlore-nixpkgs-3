From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/75] plasma-5: 5.15.1 -> 5.15.2
Date: Sun, 03 Mar 2019 08:37:08 +0000
Message-ID: <56772.patch.d82448f51143@nixpkgs.nixlore.dev>
In-Reply-To: <56772@nixpkgs.nixlore.dev>
References: <56772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56772/commits/d82448f51143fd9653354dbb3220a18dbb8583ca
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://kde.org/announcements/plasma-5.15.2.php
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 360 ++++++++++++++++----------------
 2 files changed, 181 insertions(+), 181 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index c4b43cf2e4bc..510ebf69fffa 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.15.1/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.15.2/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 618f5423fc50..0a0a9015de3e 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,363 +3,363 @@
 
 {
   bluedevil = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/bluedevil-5.15.1.tar.xz";
-      sha256 = "1h67yj055s345vy9yjdndr43fw5wnhnnyrr5bwxp7c4cg1z3m82r";
-      name = "bluedevil-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/bluedevil-5.15.2.tar.xz";
+      sha256 = "1d6dq7kgxni7hj5cdfqlb2ff3ddy30a82w80nxfwshzp1xbdljzw";
+      name = "bluedevil-5.15.2.tar.xz";
     };
   };
   breeze = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/breeze-5.15.1.tar.xz";
-      sha256 = "105d8031nks39p66mfxaw1xdq0q6giww2b381phrp590b69941fh";
-      name = "breeze-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/breeze-5.15.2.tar.xz";
+      sha256 = "0m2fpcbi3fsj9a3j3ry7l7f38whm38mpprap86v40m4zcv3wcav8";
+      name = "breeze-5.15.2.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/breeze-grub-5.15.1.tar.xz";
-      sha256 = "04xrvsgjw57vxs18d286amfbr8cwpknrl615yk7ws849c9jlyvlm";
-      name = "breeze-grub-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/breeze-grub-5.15.2.tar.xz";
+      sha256 = "18rm4h395w8x3yrirl53402qiiz7yc4i3iw5ncmd0184jhl6n7z5";
+      name = "breeze-grub-5.15.2.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/breeze-gtk-5.15.1.tar.xz";
-      sha256 = "1fjgabvgz4vkz3zyj9r95gr0f4m8dhbhagw0qjcw943ac85sbvmp";
-      name = "breeze-gtk-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/breeze-gtk-5.15.2.tar.xz";
+      sha256 = "0fbxfsjyxjk9shrjiz5w9x3v5jk3f4csw2rryk7kdk5q1m5ppfjw";
+      name = "breeze-gtk-5.15.2.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/breeze-plymouth-5.15.1.tar.xz";
-      sha256 = "18yg9lhbz5m50w4f24fb9vdv70hhfd7y17bcrz90yl9fr4m6sf41";
-      name = "breeze-plymouth-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/breeze-plymouth-5.15.2.tar.xz";
+      sha256 = "0n6pr4k9jc3ivi0dhrrfv9xhf0p4irxbpghx3m3b860jwmm5d4zh";
+      name = "breeze-plymouth-5.15.2.tar.xz";
     };
   };
   discover = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/discover-5.15.1.tar.xz";
-      sha256 = "12j5jv54yl158x6w5xc07qdxpm9k5ljgh9yd0q2br0khkywkpmng";
-      name = "discover-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/discover-5.15.2.tar.xz";
+      sha256 = "0v9wnsgqxa4vbvgdsgpm54hnw8dsxahapl42vkf0xjfx101f3y62";
+      name = "discover-5.15.2.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/drkonqi-5.15.1.tar.xz";
-      sha256 = "1bg4ih99p5rcxs0cq8xrbm7rkk19z4sif6zsbd71k6hymq2myjgy";
-      name = "drkonqi-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/drkonqi-5.15.2.tar.xz";
+      sha256 = "085dv4ga7gvycs470v594i5j8s55aygalx52fcbbncji8r1x0zdv";
+      name = "drkonqi-5.15.2.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kactivitymanagerd-5.15.1.tar.xz";
-      sha256 = "1cnvbplsw18fb6yq4hkcsngfy52p4r0c4qyygriwrla9dwpikr76";
-      name = "kactivitymanagerd-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kactivitymanagerd-5.15.2.tar.xz";
+      sha256 = "1bldpay46gww1m0087bdrl64paw2466mnnr10w3qv1c2g3w4aiky";
+      name = "kactivitymanagerd-5.15.2.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kde-cli-tools-5.15.1.tar.xz";
-      sha256 = "0bj71nlmns5pr3bi7rxlr3wxw8y46x3rp8ax2n8v6v2la6hsmvyb";
-      name = "kde-cli-tools-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kde-cli-tools-5.15.2.tar.xz";
+      sha256 = "1b178szx0ansd9srkj1rzqcc1ijfvs92vg870plzqy4ygg94yc32";
+      name = "kde-cli-tools-5.15.2.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kdecoration-5.15.1.tar.xz";
-      sha256 = "03lxnjbhlnyiw2znflp0f2w77a5pzv5yvsbngvwgp89ig9mansi1";
-      name = "kdecoration-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kdecoration-5.15.2.tar.xz";
+      sha256 = "1gyy55j0bs1adglqq8wjy284pdp3vm9bj51q7h7q7yz2khk8kc3r";
+      name = "kdecoration-5.15.2.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kde-gtk-config-5.15.1.tar.xz";
-      sha256 = "1cb78bg0w2slyi1jyclzd34rn055m86rfp6hi4fhbyglg5ci3arh";
-      name = "kde-gtk-config-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kde-gtk-config-5.15.2.tar.xz";
+      sha256 = "07ng7nynmfn23zssbawn4xjnj8sqkqsdv1nv29pkhda82bpji5a4";
+      name = "kde-gtk-config-5.15.2.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kdeplasma-addons-5.15.1.tar.xz";
-      sha256 = "0477aaj6nynckm5zah09l6nfn320kwislgw0qrz7giygwyy0gxvy";
-      name = "kdeplasma-addons-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kdeplasma-addons-5.15.2.tar.xz";
+      sha256 = "0c1j9830n5vyqjmyclljkxhgmgyhhzm4ck9zm5cnjf1s5x9hqdly";
+      name = "kdeplasma-addons-5.15.2.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kgamma5-5.15.1.tar.xz";
-      sha256 = "1yvpg86jzkdw6al7a6xi5r15rnprj0d8vx7z1ip23pf5l9xcjs8w";
-      name = "kgamma5-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kgamma5-5.15.2.tar.xz";
+      sha256 = "06qp20dnvqg0bcf09iwhwcqbkyz85z27cp811vg72nq6vqpd98sy";
+      name = "kgamma5-5.15.2.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/khotkeys-5.15.1.tar.xz";
-      sha256 = "1v9cvlqgwyfq5jdvg3alvc63vjdvkvk60j8jba7ls0p1i5hq38xn";
-      name = "khotkeys-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/khotkeys-5.15.2.tar.xz";
+      sha256 = "18hjlvvbnid6j77pnr515kglllsidx8dgrx5sbvy9myvsd47wlki";
+      name = "khotkeys-5.15.2.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kinfocenter-5.15.1.tar.xz";
-      sha256 = "1iscfi83fm2mpwi27ik0l5ll9cnpjfdxzqiqhwlcy12sjbhwk596";
-      name = "kinfocenter-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kinfocenter-5.15.2.tar.xz";
+      sha256 = "0wag0md22dvnz897s535qigsimmcis7i9fsngq1hbqz22rx7x5pw";
+      name = "kinfocenter-5.15.2.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kmenuedit-5.15.1.tar.xz";
-      sha256 = "17vja6zxvfbng9gmminnvsr0ybs8rb0ivj8phac9b1vpjs18h7j2";
-      name = "kmenuedit-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kmenuedit-5.15.2.tar.xz";
+      sha256 = "1xjnj40m86sdyna9xm5bj0m4mnmqrpkpg9gnhr1naqwqxaahvvyk";
+      name = "kmenuedit-5.15.2.tar.xz";
     };
   };
   kscreen = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kscreen-5.15.1.tar.xz";
-      sha256 = "1bypz921clk4cmfz59vgczblbhbgc0wilrldjwnw8cxapkppk9zy";
-      name = "kscreen-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kscreen-5.15.2.tar.xz";
+      sha256 = "1vzp98cjhpbp565rfa1id1pcyir4hagmrz020jjn0gb2dfk6wrsv";
+      name = "kscreen-5.15.2.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kscreenlocker-5.15.1.tar.xz";
-      sha256 = "1jp2z1wjsd99is31igkfnscs55h755cmp86ppkj596fcxv1krymq";
-      name = "kscreenlocker-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kscreenlocker-5.15.2.tar.xz";
+      sha256 = "09b3zb95psg3gwg1lcnqsrw6llg7bdlq97zsg373gs4ljlmdgwms";
+      name = "kscreenlocker-5.15.2.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/ksshaskpass-5.15.1.tar.xz";
-      sha256 = "04ln1vk4xifazc8ynxbpiy2wx8kya7i92rf3m873x1q10w5kgjqq";
-      name = "ksshaskpass-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/ksshaskpass-5.15.2.tar.xz";
+      sha256 = "1nf8s8vdgbak8sys9fw53xfcjpy1hnq1jjyxfyw22fhz2qnx4a7p";
+      name = "ksshaskpass-5.15.2.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/ksysguard-5.15.1.tar.xz";
-      sha256 = "11h5dxl6fsgcmf8lhlgrjdhx31vn20z38aj6762zij3m61g5qjpy";
-      name = "ksysguard-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/ksysguard-5.15.2.tar.xz";
+      sha256 = "1n38kc9m7jkimxrh0lqff9zz82jap0qv69l3490zsl70pgbhgwdn";
+      name = "ksysguard-5.15.2.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kwallet-pam-5.15.1.tar.xz";
-      sha256 = "0r45sxx49q0190l75nm56g2k4w9n9ij96894lp2s6yl753cs0bq3";
-      name = "kwallet-pam-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kwallet-pam-5.15.2.tar.xz";
+      sha256 = "12hjg6cwgh4h85hfyw3mdpci9p6s6h6z7i6s2hhnsvfr2zm6nq6z";
+      name = "kwallet-pam-5.15.2.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kwayland-integration-5.15.1.tar.xz";
-      sha256 = "1z4xncdd66zkvy9wbavyvyairmffv1qd1vza7cn919j40xzmz0nq";
-      name = "kwayland-integration-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kwayland-integration-5.15.2.tar.xz";
+      sha256 = "1j076lmkgm1m1ymrpkmzh7yq4sk8qv12ggrczb9ri2gimklghmav";
+      name = "kwayland-integration-5.15.2.tar.xz";
     };
   };
   kwin = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kwin-5.15.1.tar.xz";
-      sha256 = "1h991mfz6qs30m06ppl76l61kp9g1s6bxhhlf66183b4pa1cj7pr";
-      name = "kwin-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kwin-5.15.2.tar.xz";
+      sha256 = "112xysqgffw718272praaym86kbbq01rwjf9w1sv3b8i1lbrfjfy";
+      name = "kwin-5.15.2.tar.xz";
     };
   };
   kwrited = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/kwrited-5.15.1.tar.xz";
-      sha256 = "1l9da8srbp7cs56h8wsl91vzg8hww91vxic61grmc1qn37ag72a3";
-      name = "kwrited-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/kwrited-5.15.2.tar.xz";
+      sha256 = "0inm1ry62p23ivad0k3p5cwk8hwirrk7incpx8znd755pr5905hy";
+      name = "kwrited-5.15.2.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/libkscreen-5.15.1.tar.xz";
-      sha256 = "1zpzqafrb576al10f5873nl1z135gscjza6gd3ickfzlvd9qmr18";
-      name = "libkscreen-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/libkscreen-5.15.2.tar.xz";
+      sha256 = "051carpksbh3n25cvd6i504jjjzmqzh0dj9p5chqmyfcp7m0lvm4";
+      name = "libkscreen-5.15.2.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/libksysguard-5.15.1.tar.xz";
-      sha256 = "0ml106yq4q9qagkrcaafgcky18wk76px5a1r6j36wfjqdd6wpzvs";
-      name = "libksysguard-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/libksysguard-5.15.2.tar.xz";
+      sha256 = "058yajija7d7zvyv9vfyxbmj2y5amrv96mkbypqcdmzx69x5ig4c";
+      name = "libksysguard-5.15.2.tar.xz";
     };
   };
   milou = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/milou-5.15.1.tar.xz";
-      sha256 = "1c7vjsnmn35psdmpi8iw9dkrzjqi3fr3p4i9m71anaqjnzdc1pwi";
-      name = "milou-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/milou-5.15.2.tar.xz";
+      sha256 = "0y7dbjhwbk7gnjpxsn2rddp3i3a02hfwiyx9070lm6am3lvlj8r8";
+      name = "milou-5.15.2.tar.xz";
     };
   };
   oxygen = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/oxygen-5.15.1.tar.xz";
-      sha256 = "1vk4xqn7s608vc1j9zv2xkmcjhhm6g1xzyimk7d88pyvaaz44ydv";
-      name = "oxygen-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/oxygen-5.15.2.tar.xz";
+      sha256 = "1vrcdj61ii391swqxjbsfccmv854vg8zsbvjxb78a6fp6k11wivj";
+      name = "oxygen-5.15.2.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-browser-integration-5.15.1.tar.xz";
-      sha256 = "1sqzxzl0y2rpamalazahi192b2qvzj5l1ahl1h7661h2ldncfrra";
-      name = "plasma-browser-integration-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-browser-integration-5.15.2.tar.xz";
+      sha256 = "00mp7wwk0jz7wrkii5yq58amsw54dyjcprp3w58phvydam2d3n79";
+      name = "plasma-browser-integration-5.15.2.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-desktop-5.15.1.tar.xz";
-      sha256 = "13401nra145a7088yrrjgkwq21x4y4m4q0a5gqm0vx59nsd7cwpz";
-      name = "plasma-desktop-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-desktop-5.15.2.tar.xz";
+      sha256 = "1axlkjmgf3chg9wl13j91vmfik0va8lngq45y0xr15lc88w6qms0";
+      name = "plasma-desktop-5.15.2.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-integration-5.15.1.tar.xz";
-      sha256 = "0ksgsn4dlaz3b2ml98nm5bg43zpz03draibbh5whbsckwkp61nb9";
-      name = "plasma-integration-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-integration-5.15.2.tar.xz";
+      sha256 = "0glj6gsah96xbgcdijqjfpn7dj0yh05dvpvjhk6wmrb30z63hykx";
+      name = "plasma-integration-5.15.2.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-nm-5.15.1.tar.xz";
-      sha256 = "0z3vk2z0mljyxdak2kxbwk4nbwry7lkdqz5cpfhc8hicd0ql051s";
-      name = "plasma-nm-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-nm-5.15.2.tar.xz";
+      sha256 = "12fahsqs54k8b5g9ipzisvaq1lmmgmyh3xbdixn1bxqdfdc50jax";
+      name = "plasma-nm-5.15.2.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-pa-5.15.1.tar.xz";
-      sha256 = "1p5i32h5abqrw19g5zzv01g36q8r0sf80yd3zig0m69ywc0p6si0";
-      name = "plasma-pa-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-pa-5.15.2.tar.xz";
+      sha256 = "1cw3c84spl2y6fzp0mn986xl7j60z28acga95x5zr2xiaig1p1q3";
+      name = "plasma-pa-5.15.2.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-sdk-5.15.1.tar.xz";
-      sha256 = "0bvvfdd4i43zqrqcnikl6q9vd2z0nlgq0jl1b7b40f0av4ipyzpb";
-      name = "plasma-sdk-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-sdk-5.15.2.tar.xz";
+      sha256 = "0kq5h2zfg1f11cmfzmsn4vlfvj1jfkz1pnc67zgs7f70bap4k8zr";
+      name = "plasma-sdk-5.15.2.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-tests-5.15.1.tar.xz";
-      sha256 = "17cmxjrlziyndf70my4v6gv8kxqnqvfx4k34wawv7mqkxy5qrj2i";
-      name = "plasma-tests-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-tests-5.15.2.tar.xz";
+      sha256 = "1bsplrmvw73lsdiqwiznbxicyl36vf30mm34bfib8ii0rpx4cn2i";
+      name = "plasma-tests-5.15.2.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-vault-5.15.1.tar.xz";
-      sha256 = "072vij7jgmsm8z9wgcaw83n48z8bsh4hnhw0grdxxhcsrb7z4xdz";
-      name = "plasma-vault-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-vault-5.15.2.tar.xz";
+      sha256 = "0gmch0s9vy72qbxk0bshxd2hmx6dwdad0pk29glpq7l3av3nirlp";
+      name = "plasma-vault-5.15.2.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-workspace-5.15.1.tar.xz";
-      sha256 = "1dlskyjk2a6xagpsvn1mqal903ps3w82pk73vf0qbjdndkya526n";
-      name = "plasma-workspace-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-workspace-5.15.2.tar.xz";
+      sha256 = "1ncd0mc3y8j3r8m9hrq3b07lmcccq7xz76b19rilba1a7qyd03az";
+      name = "plasma-workspace-5.15.2.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plasma-workspace-wallpapers-5.15.1.tar.xz";
-      sha256 = "1h4526kawc3r4blldk9zcx6nqhq7yzpamjhbqpwbd7lhmcv2y97a";
-      name = "plasma-workspace-wallpapers-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plasma-workspace-wallpapers-5.15.2.tar.xz";
+      sha256 = "00c19b3clgcjcvafmiwb2mdkkzcq8dvwpaqaajr54c3xn9fa5vss";
+      name = "plasma-workspace-wallpapers-5.15.2.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/plymouth-kcm-5.15.1.tar.xz";
-      sha256 = "19dhfba54nm62lcgffx1q1131g3rm7h7ic0mx78avqsjm4yzq7q4";
-      name = "plymouth-kcm-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/plymouth-kcm-5.15.2.tar.xz";
+      sha256 = "1bkrkym2kjj7knhqzzcd6qhd1nmzvwah45hqvvnaja8kd82vjlzi";
+      name = "plymouth-kcm-5.15.2.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.15.1";
+    version = "1-5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/polkit-kde-agent-1-5.15.1.tar.xz";
-      sha256 = "1bj6zq693fzv215npwh2swbqxy1zn8hsd4ka5yj6w89z4j7j8mz7";
-      name = "polkit-kde-agent-1-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/polkit-kde-agent-1-5.15.2.tar.xz";
+      sha256 = "1i0hf77ms0k3q4r4cmfjcv2jnml5cig15biwfkh3jyafz8q8miha";
+      name = "polkit-kde-agent-1-5.15.2.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/powerdevil-5.15.1.tar.xz";
-      sha256 = "0qf6vz55cy76ann11glwanpwbv0la1rvwdy7sqy8qj2ldi7agqsh";
-      name = "powerdevil-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/powerdevil-5.15.2.tar.xz";
+      sha256 = "0gl5wh8s7bmjprbv9gph83qhviv87pmdadrlrnbm5n1nwb1h7kd9";
+      name = "powerdevil-5.15.2.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/sddm-kcm-5.15.1.tar.xz";
-      sha256 = "0lpz9a4qrraxss6avnghbf8ddlasg28c88pn8jdj12mzmqnamijf";
-      name = "sddm-kcm-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/sddm-kcm-5.15.2.tar.xz";
+      sha256 = "1l8ma0kpqq7hcg4addm2c47w33dc12q8inii0aw4yq0syhqgzq9s";
+      name = "sddm-kcm-5.15.2.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/systemsettings-5.15.1.tar.xz";
-      sha256 = "0522rmbp93li3zafw0ir5zck43pi55z54wf4p4zhfs61ifp1y0kh";
-      name = "systemsettings-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/systemsettings-5.15.2.tar.xz";
+      sha256 = "0rx3av1by04551y88y5f1lm1rvvxkxqjdjw04fjdnpx7qipv0l6l";
+      name = "systemsettings-5.15.2.tar.xz";
     };
   };
   user-manager = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/user-manager-5.15.1.tar.xz";
-      sha256 = "0i4drbl3q9m09js7p1rgggps7w33mfr6lksflcw7743bcyfaqz7a";
-      name = "user-manager-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/user-manager-5.15.2.tar.xz";
+      sha256 = "09xlnzdsk94p95s1zms8li0q0pv8z66hkla8ns27im21rrnrz6l0";
+      name = "user-manager-5.15.2.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.15.1";
+    version = "5.15.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.15.1/xdg-desktop-portal-kde-5.15.1.tar.xz";
-      sha256 = "1zsi2aa64zi4h53xkamiy6x622jy81qawfc66gv2gjdvapycbd3g";
-      name = "xdg-desktop-portal-kde-5.15.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.15.2/xdg-desktop-portal-kde-5.15.2.tar.xz";
+      sha256 = "1zzy01lgznc7z3hz9yhbspx3zg8lala7zzcsxsly4jwx4666ixp4";
+      name = "xdg-desktop-portal-kde-5.15.2.tar.xz";
     };
   };
 }
