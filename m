From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] plasma5: 5.12.5 -> 5.12.6
Date: Wed, 04 Jul 2018 18:50:45 +0000
Message-ID: <43033.patch.b4f107def3b9@nixpkgs.nixlore.dev>
In-Reply-To: <43033@nixpkgs.nixlore.dev>
References: <43033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43033/commits/b4f107def3b9224c1c5ad80f0839cc626c3eabfa
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 356 ++++++++++++++++----------------
 2 files changed, 179 insertions(+), 179 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index c73598f03d02..783b6d0eddf1 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.12.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.12.6/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index cc1fdb889207..e6da894d7b48 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,355 +3,355 @@
 
 {
   bluedevil = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/bluedevil-5.12.5.tar.xz";
-      sha256 = "0rjxvvg64g4panri4f09fgm571igdijfh92jp616pcqw8v1xqp2a";
-      name = "bluedevil-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/bluedevil-5.12.6.tar.xz";
+      sha256 = "17kf14a44kw19kmv5hm89zk260yhgzr1gdy8cqylg5xc5z2vkmi4";
+      name = "bluedevil-5.12.6.tar.xz";
     };
   };
   breeze = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/breeze-5.12.5.tar.xz";
-      sha256 = "1xxgyq3lhliv6p54akgpclficbcs2xdv15a92jkl8a2s9wbisk3n";
-      name = "breeze-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/breeze-5.12.6.tar.xz";
+      sha256 = "0fwzni9vjppvnp24aikq3dlrdqa0az5bx81k34mmcvkqrb6463b9";
+      name = "breeze-5.12.6.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/breeze-grub-5.12.5.tar.xz";
-      sha256 = "1w9f2xm4abqcqk2pdb7hi7d4hd1krkhrs9j3zlncxahfvf67ljad";
-      name = "breeze-grub-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/breeze-grub-5.12.6.tar.xz";
+      sha256 = "1wlkp9wksq9l7jwv6n1k32a2nv1h2s3rpa7rflzfvdkyavqxbxqj";
+      name = "breeze-grub-5.12.6.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/breeze-gtk-5.12.5.tar.xz";
-      sha256 = "0040z43r69kk8l90mvkk8xxzhaw35xm7z2w097sp8xd053y3pdqd";
-      name = "breeze-gtk-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/breeze-gtk-5.12.6.tar.xz";
+      sha256 = "1nf8canb485fnn08ppzi9z7xsam63bbrfpchzh97acsn099ybpq7";
+      name = "breeze-gtk-5.12.6.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/breeze-plymouth-5.12.5.tar.xz";
-      sha256 = "15204zqk81rwmdq07jzaiv2aninbbgqmg76dhzcz43lckjfhczq9";
-      name = "breeze-plymouth-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/breeze-plymouth-5.12.6.tar.xz";
+      sha256 = "0a9ys13m2zd1dyxn4i1pl4y1l2mqw5qinqmcn3r2dqkckmhxaiyz";
+      name = "breeze-plymouth-5.12.6.tar.xz";
     };
   };
   discover = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/discover-5.12.5.tar.xz";
-      sha256 = "02fjs016825l35gc173mblii2x9ys5cisqw8niyyvllsls4rp27m";
-      name = "discover-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/discover-5.12.6.tar.xz";
+      sha256 = "0896b36l5bwh3fp3mwhyhpd25p5ggsjby6gw49j33z419930q6sv";
+      name = "discover-5.12.6.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/drkonqi-5.12.5.tar.xz";
-      sha256 = "0av0rqgc5a9c8lvpdphp3ifw56qc10qkbjhajlslagxswys73cfq";
-      name = "drkonqi-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/drkonqi-5.12.6.tar.xz";
+      sha256 = "03b6bia5b9rwpav8wmldr5hz1wfnra9g362al4x6vwqavl3y2ign";
+      name = "drkonqi-5.12.6.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kactivitymanagerd-5.12.5.tar.xz";
-      sha256 = "1mpldy47fklm9d91wjj734yw3j3pkfrj377b9c5d8l07agwnk2j1";
-      name = "kactivitymanagerd-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kactivitymanagerd-5.12.6.tar.xz";
+      sha256 = "12xjgcw63piabpkv4x61lkj6qym420gf1icrkyik8r1na3ixznz3";
+      name = "kactivitymanagerd-5.12.6.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kde-cli-tools-5.12.5.tar.xz";
-      sha256 = "0gs0d9p2x3q6pvjj6l7f9xq741rfqgzhbxwvz1s3cx385b85lplh";
-      name = "kde-cli-tools-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kde-cli-tools-5.12.6.tar.xz";
+      sha256 = "15zfnvk754w3li574xd5174qhaaivmz02rgl8knchm2fn5yi35h0";
+      name = "kde-cli-tools-5.12.6.tar.xz";
     };
   };
-  kdecoration = {
-    version = "5.12.5";
+  kde-gtk-config = {
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kdecoration-5.12.5.tar.xz";
-      sha256 = "0qd5pqm3s1wcmy49mry2plzivg6dhmdp521yahx0mmlk2bssxc3d";
-      name = "kdecoration-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kde-gtk-config-5.12.6.tar.xz";
+      sha256 = "0g54zjzi357wgqcx39kqgbplsnq2143yx7irvl6826iqkzh0x17l";
+      name = "kde-gtk-config-5.12.6.tar.xz";
     };
   };
-  kde-gtk-config = {
-    version = "5.12.5";
+  kdecoration = {
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kde-gtk-config-5.12.5.tar.xz";
-      sha256 = "1p5vpk85v50dkm787ljf77xa7f25lamxf5jn2qc31r8dnlc25dnh";
-      name = "kde-gtk-config-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kdecoration-5.12.6.tar.xz";
+      sha256 = "0cs6s4f3s4zabaiq08qj8fz6mr2fhp9m0c5r4nfzh1fcgdk3f0gh";
+      name = "kdecoration-5.12.6.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kdeplasma-addons-5.12.5.tar.xz";
-      sha256 = "1339sapqi0b6pzbsdyhpfssrvfg9sfc3amlfijxsn63swkjvbw2s";
-      name = "kdeplasma-addons-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kdeplasma-addons-5.12.6.tar.xz";
+      sha256 = "0vzkvmr11rii28q5dqk9mvj2prhcxdf09h67ls78lfkjr5kjn17z";
+      name = "kdeplasma-addons-5.12.6.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kgamma5-5.12.5.tar.xz";
-      sha256 = "0p4x8vzjngw7xxnnviiqw89lzs23nrq007211dprnfzgay9c571c";
-      name = "kgamma5-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kgamma5-5.12.6.tar.xz";
+      sha256 = "1yn8np0d6b87jxlzndfhsb8n09skl5b2z3mrm5gf82vxsks3fxca";
+      name = "kgamma5-5.12.6.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/khotkeys-5.12.5.tar.xz";
-      sha256 = "1yivh10g66h9dmnabnxx1i26rpg8wf9ibpmc7jcmh7j4h5q0lkzg";
-      name = "khotkeys-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/khotkeys-5.12.6.tar.xz";
+      sha256 = "1pixx67p62ak7jdip37mmwjmnw1j9zf4n8wnciji9n4j5bfri6di";
+      name = "khotkeys-5.12.6.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kinfocenter-5.12.5.tar.xz";
-      sha256 = "1g42hk49fjg4rvgvy5phshk8mna3idh55gn4cy1w0q2rl8f0y6b5";
-      name = "kinfocenter-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kinfocenter-5.12.6.tar.xz";
+      sha256 = "1d2vfznp8a3i4nlp03a23bpgq40r061mmi9xi6ry8a8i4nk5mmhy";
+      name = "kinfocenter-5.12.6.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kmenuedit-5.12.5.tar.xz";
-      sha256 = "0vbq2s1ibqna19njw421ai4qwq4apww74qcfgk7gwd6p75k37lkw";
-      name = "kmenuedit-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kmenuedit-5.12.6.tar.xz";
+      sha256 = "116wdkjdpjm4bwmsq7v46gy07pwbnl8lvda83ix8p87zy1issm6p";
+      name = "kmenuedit-5.12.6.tar.xz";
     };
   };
   kscreen = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kscreen-5.12.5.tar.xz";
-      sha256 = "1cscy7vimznwy29qr0x11wqxlxcwxvybdhw703mj44bq1szw8s0l";
-      name = "kscreen-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kscreen-5.12.6.tar.xz";
+      sha256 = "0frixh0mn4albr92ya6i4i2xkclh5zpvwfk172ijshnf2nlm77j8";
+      name = "kscreen-5.12.6.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kscreenlocker-5.12.5.tar.xz";
-      sha256 = "08l8knfvhrd3h8z70xq1jiq02bg56jdddxx0ml6jbd8ja9r1svdq";
-      name = "kscreenlocker-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kscreenlocker-5.12.6.tar.xz";
+      sha256 = "1bwzs64fzwqgpbi0i5qvwh4x4yqirw78j196iy78yknpjsncf26y";
+      name = "kscreenlocker-5.12.6.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/ksshaskpass-5.12.5.tar.xz";
-      sha256 = "0vgqp09cfdlf22xxi0pdzdv0i4hrgvbfj3yrxrfqhfh9zlc3q6y4";
-      name = "ksshaskpass-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/ksshaskpass-5.12.6.tar.xz";
+      sha256 = "040nnijp33q5l4h1m2jpak25w3vhvnbjg88lr7igmfd0q9br12d9";
+      name = "ksshaskpass-5.12.6.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/ksysguard-5.12.5.tar.xz";
-      sha256 = "11wh4skx3vjjrdfaa85a8ijdvsw3fnk02s1n9g6yv0c8h74q2nqv";
-      name = "ksysguard-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/ksysguard-5.12.6.tar.xz";
+      sha256 = "0fws9xas5mq2nkj95zjmjg79zr33hp2b67gdrvix77vxhih9n9nn";
+      name = "ksysguard-5.12.6.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kwallet-pam-5.12.5.tar.xz";
-      sha256 = "18pbsmc44pqbdylczqsx6cargzkkp4vcd44yk7mwjhniw8pi6x33";
-      name = "kwallet-pam-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kwallet-pam-5.12.6.tar.xz";
+      sha256 = "04930j70yg1miqfkjvnnr6b6h0ikfyf5ji9sswbxij6kaqzk3gs7";
+      name = "kwallet-pam-5.12.6.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kwayland-integration-5.12.5.tar.xz";
-      sha256 = "05qcsqyw2n1hpdsiqjvg98i77kwgcdpsr0096nqr62pzf36bsqz3";
-      name = "kwayland-integration-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kwayland-integration-5.12.6.tar.xz";
+      sha256 = "0yfqhvm1h0ngxkgg9wvslx718cwgkqadhnp68bjw3n7rvhi0kdwv";
+      name = "kwayland-integration-5.12.6.tar.xz";
     };
   };
   kwin = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kwin-5.12.5.tar.xz";
-      sha256 = "1mkmh90pl4pz1bb3n9zl6x6lxvr8xkj7r795qj70s9jxavl40fj3";
-      name = "kwin-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kwin-5.12.6.tar.xz";
+      sha256 = "1npid0z2ww6k3s0nrj6inff1hzvwjmxsa89lv9d3dbh56mpp6qx2";
+      name = "kwin-5.12.6.tar.xz";
     };
   };
   kwrited = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/kwrited-5.12.5.tar.xz";
-      sha256 = "0vvlkr4w4vwgkl9sili63cwlp0lsxlnzwfwmhpa5nrwcjgbyfbmz";
-      name = "kwrited-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/kwrited-5.12.6.tar.xz";
+      sha256 = "1gnadnaa0b7fxzw0dri3ckl2306afx7qyqysbbysrn74alyvmv9z";
+      name = "kwrited-5.12.6.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/libkscreen-5.12.5.tar.xz";
-      sha256 = "0hzdchkxlv5l3zx7lxzj0x44kn3086gxnhmas9w1n9b6qrf0sjb4";
-      name = "libkscreen-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/libkscreen-5.12.6.tar.xz";
+      sha256 = "0iwpfg15cvzcrcgc7m856xlw3xznz0p4kxgdhdq9xf57s9xbb3cd";
+      name = "libkscreen-5.12.6.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/libksysguard-5.12.5.tar.xz";
-      sha256 = "0dbf3xx52xqyzaxvybmjra0z1lc3qcbb0aqmsga8rjj77bmj3kx9";
-      name = "libksysguard-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/libksysguard-5.12.6.tar.xz";
+      sha256 = "0fnv9rysyqa3fnlnvdr2c6i7mp8icrnzfc9g0hdl8n1rhnkpxzrm";
+      name = "libksysguard-5.12.6.tar.xz";
     };
   };
   milou = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/milou-5.12.5.tar.xz";
-      sha256 = "0v0zkwmh7rzqbgw1ypqz18bd3gn3x8iag0q9lrk6zzpd66j2r1fc";
-      name = "milou-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/milou-5.12.6.tar.xz";
+      sha256 = "02yy9qdz41mbwmsjhdhsm2yz03mnlpza232r3kd4qy67iav2bw98";
+      name = "milou-5.12.6.tar.xz";
     };
   };
   oxygen = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/oxygen-5.12.5.tar.xz";
-      sha256 = "0336bkvn8mqrbswnhg87ah7k3w7i99c8rfpfvhw5qq3mm6jvbi4l";
-      name = "oxygen-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/oxygen-5.12.6.tar.xz";
+      sha256 = "183mp2zk69cdgamv756bnl4srp6m56dp594l5abwldq5cajvxapq";
+      name = "oxygen-5.12.6.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-desktop-5.12.5.tar.xz";
-      sha256 = "0rm7j8n3yflzl6wpivmjsgrhc5arrnmzfg81arfs06gjdnvwnmd6";
-      name = "plasma-desktop-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-desktop-5.12.6.tar.xz";
+      sha256 = "1lqw6xdbvqw3h72c2krxgf1p1sz05qzk3f76xd7lv7w2a1q61wmr";
+      name = "plasma-desktop-5.12.6.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-integration-5.12.5.tar.xz";
-      sha256 = "14iciz6zjxrvig58hpqa51cj5r949xq9xgqvs8glzldzg34928sm";
-      name = "plasma-integration-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-integration-5.12.6.tar.xz";
+      sha256 = "1p38vz69p2kgcrl3r8qi1v8badlsrn0rz2kpqkcsnbamav7anvr6";
+      name = "plasma-integration-5.12.6.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-nm-5.12.5.tar.xz";
-      sha256 = "1awnd9gdciwrwyl2xs9h778fizhnbw8wm8ddbqr8050v7fkc7fs6";
-      name = "plasma-nm-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-nm-5.12.6.tar.xz";
+      sha256 = "0ipjhfcyy1kddhz6kqi4fjbb4l198qpx8wvs9zjxp0d96xhswnwv";
+      name = "plasma-nm-5.12.6.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-pa-5.12.5.tar.xz";
-      sha256 = "13z9shlnprbjgqy1w8lf3brjcvmh76fpl0xv3q2r7kvcgm1ndjdd";
-      name = "plasma-pa-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-pa-5.12.6.tar.xz";
+      sha256 = "07n8ysvcacphqd59yf3fwl332vzpaibahmp3hykvjk5cjkc9hiz4";
+      name = "plasma-pa-5.12.6.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-sdk-5.12.5.tar.xz";
-      sha256 = "0rrwis63khq1b6shxrp5cj6dgz9lhrccs7752f7j73pi5fpmbz0g";
-      name = "plasma-sdk-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-sdk-5.12.6.tar.xz";
+      sha256 = "0ncywgj01zq19dczpq607m7l7m66cwh46m4q3yp7mphl2gfli3kx";
+      name = "plasma-sdk-5.12.6.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-tests-5.12.5.tar.xz";
-      sha256 = "1rq8li7y3qf1ipyhy869lw3znmssf5grbh522qla4sn08d1lhxij";
-      name = "plasma-tests-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-tests-5.12.6.tar.xz";
+      sha256 = "1ghyp1n9mzd3alz5imb4iw4wrhdkd74rjhkd2sw0h3169d1bzyjl";
+      name = "plasma-tests-5.12.6.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-vault-5.12.5.tar.xz";
-      sha256 = "0zrwsqcpkssrfhy2xgg4y2k2w6l7vyn7mqani9lw18i13vp2fh1d";
-      name = "plasma-vault-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-vault-5.12.6.tar.xz";
+      sha256 = "0y9bm2rhxg8px7pd4f9rasznbbravs4wwhy2fakwq8sipqsj0g3v";
+      name = "plasma-vault-5.12.6.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-workspace-5.12.5.tar.xz";
-      sha256 = "1vy5p22y6jckhm09171pjacdrndl7vak6grwvzg8bmhqk1ahzdwk";
-      name = "plasma-workspace-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-workspace-5.12.6.tar.xz";
+      sha256 = "0pmpj9x400n6ggw3yj18pjv3icjny0jc8x1cv4vr47vpcxvw0g0h";
+      name = "plasma-workspace-5.12.6.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plasma-workspace-wallpapers-5.12.5.tar.xz";
-      sha256 = "1p6kcakdw020pjwdfdhh1v8bha8r6j9934nid7vv7ldp388mq6a7";
-      name = "plasma-workspace-wallpapers-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plasma-workspace-wallpapers-5.12.6.tar.xz";
+      sha256 = "0irv4qwpzd3x0rwkq2q1mkivcd3gwq951gq3713l2n5b78dzl82z";
+      name = "plasma-workspace-wallpapers-5.12.6.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/plymouth-kcm-5.12.5.tar.xz";
-      sha256 = "1fv2b792d7bg5vdix823fks8capgbnda94fc8z91nsffa894p0i9";
-      name = "plymouth-kcm-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/plymouth-kcm-5.12.6.tar.xz";
+      sha256 = "0p5ca6nw33s8v2ayvsyg0nkn2nhh6d30az0rj7sfgaycgw2xybq2";
+      name = "plymouth-kcm-5.12.6.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.12.5";
+    version = "1-5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/polkit-kde-agent-1-5.12.5.tar.xz";
-      sha256 = "01plpzhj2fc2i3hjqb75skmyiy9dg3mw2h1sxsl7hxmbvm9fv9if";
-      name = "polkit-kde-agent-1-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/polkit-kde-agent-1-5.12.6.tar.xz";
+      sha256 = "1m8x28fsm5f4hbi42rmvvvdj6qp9m9rymxc3mhvscz7s9fxmckz3";
+      name = "polkit-kde-agent-1-5.12.6.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/powerdevil-5.12.5.tar.xz";
-      sha256 = "07f3kqvfqgqpz50fk8dwyr5z1hylli0k4ndlcp5mkybiraz1rdjk";
-      name = "powerdevil-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/powerdevil-5.12.6.tar.xz";
+      sha256 = "0y1rg8n4pbhjzydz9962r1y968lxp4xfshsy515z1k3qa7ffi686";
+      name = "powerdevil-5.12.6.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/sddm-kcm-5.12.5.tar.xz";
-      sha256 = "13qqyvq7rk7h65krjaqgil2rxjj7073arxp4bij5g534ckpwkz3h";
-      name = "sddm-kcm-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/sddm-kcm-5.12.6.tar.xz";
+      sha256 = "0ps1a4hmw1h5a0ai2w6bg6xkm3ixbqd8pq78aiss5zvdbc4z8pjv";
+      name = "sddm-kcm-5.12.6.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/systemsettings-5.12.5.tar.xz";
-      sha256 = "0ackzdyfmssq6lh9dranc8nv6bhk633zq1mixibqhswl3pz8n4h8";
-      name = "systemsettings-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/systemsettings-5.12.6.tar.xz";
+      sha256 = "07k6wkl081xn6b8h3a3qhrxzcdggpqsgjwcx0pl9sqds1dkksq3r";
+      name = "systemsettings-5.12.6.tar.xz";
     };
   };
   user-manager = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/user-manager-5.12.5.tar.xz";
-      sha256 = "1566scbw6f02gskwdc2kk6xcbbf7hq6jkz3ka1avkwmyi3xhh010";
-      name = "user-manager-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/user-manager-5.12.6.tar.xz";
+      sha256 = "0cdzkah3jvphgdihq54j0ndvfwhdsridn832qqkxjg3hax47gf21";
+      name = "user-manager-5.12.6.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.12.5";
+    version = "5.12.6";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.12.5/xdg-desktop-portal-kde-5.12.5.tar.xz";
-      sha256 = "1rmjwjx7x481607vp0pjxsabbjhm7qfqa0ax4ciqqlv676hcr5cv";
-      name = "xdg-desktop-portal-kde-5.12.5.tar.xz";
+      url = "${mirror}/stable/plasma/5.12.6/xdg-desktop-portal-kde-5.12.6.tar.xz";
+      sha256 = "0ddxp2wfriiwfhs4azqhj0n29w6k46q415kfrzlbkilqpajbbi4c";
+      name = "xdg-desktop-portal-kde-5.12.6.tar.xz";
     };
   };
 }
