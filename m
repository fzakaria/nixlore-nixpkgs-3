From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Plasma: 5.10.4 -> 5.10.5
Date: Wed, 23 Aug 2017 09:00:08 +0000
Message-ID: <28495.patch.b7d1b3214d83@nixpkgs.nixlore.dev>
In-Reply-To: <28495@nixpkgs.nixlore.dev>
References: <28495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28495/commits/b7d1b3214d8320ab6ee711ce06fc5b7e4e63902d
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 336 ++++++++++++++++----------------
 2 files changed, 169 insertions(+), 169 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 1b82b4c38fc7..7513c83c107c 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.10.4/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.10.5/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index c7b83ebc51d9..4e582bcef10a 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,339 +3,339 @@
 
 {
   bluedevil = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/bluedevil-5.10.4.tar.xz";
-      sha256 = "1q1mhblrcsz55fjjgw9xd49w2whxcbvwvr7w5rb99jbgixiijmxi";
-      name = "bluedevil-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/bluedevil-5.10.5.tar.xz";
+      sha256 = "01nhfggikkygfzyjbm7zqszhq2x1fhc619wskwjb7hm9p35laj9r";
+      name = "bluedevil-5.10.5.tar.xz";
     };
   };
   breeze = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/breeze-5.10.4.tar.xz";
-      sha256 = "075iq5nr112la2zfmpkz0x7v1720zkil5b074g5p6yl058nfbg1d";
-      name = "breeze-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/breeze-5.10.5.tar.xz";
+      sha256 = "0rmc3nn9b63jyij814hqx1zg38iphvd03pg7qybkp61zw40ng90v";
+      name = "breeze-5.10.5.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/breeze-grub-5.10.4.tar.xz";
-      sha256 = "110d8jkgn6b28w4piwgl0lvkz7kkhx10948i8sb7dahyxilz57l2";
-      name = "breeze-grub-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/breeze-grub-5.10.5.tar.xz";
+      sha256 = "0am1hldqyrsryda907q2qwfc09xcsxrv7bq9v23ig0xmylcsq3if";
+      name = "breeze-grub-5.10.5.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/breeze-gtk-5.10.4.tar.xz";
-      sha256 = "0r0q5i24vqqaf9lyi7ac9i650ha6b3pv0js3r2vj0kivj1kh9wz5";
-      name = "breeze-gtk-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/breeze-gtk-5.10.5.tar.xz";
+      sha256 = "0i5ddrq9h1www5362qyfwpqpspn3brr43mbsv7ax7gk30san6w0a";
+      name = "breeze-gtk-5.10.5.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/breeze-plymouth-5.10.4.tar.xz";
-      sha256 = "16nvp2078py6gqwhi23rz0li6d1zv5i669q6whrpwd1xvb489xlg";
-      name = "breeze-plymouth-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/breeze-plymouth-5.10.5.tar.xz";
+      sha256 = "197g84mvh8s3f163zx24y1mmzk26fg3ni19pw21njdj2j813hd35";
+      name = "breeze-plymouth-5.10.5.tar.xz";
     };
   };
   discover = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/discover-5.10.4.tar.xz";
-      sha256 = "08bxk03jknbdyk1lsw59ml4d6p66shn6kijcsw44pkfiwxv4k7a8";
-      name = "discover-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/discover-5.10.5.tar.xz";
+      sha256 = "085lq0y9a6r12jbx2ik7zqp4r9bjw332ykfh2gbzzz4s7l7rj4xf";
+      name = "discover-5.10.5.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kactivitymanagerd-5.10.4.tar.xz";
-      sha256 = "0z33r8iysd69a76fwid46rywpvqa63pc5p7bgi2vy6aw7py5x2r2";
-      name = "kactivitymanagerd-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kactivitymanagerd-5.10.5.tar.xz";
+      sha256 = "19c297iyaq54vxc6xmvqsa1qlj5vr8071ydmkkfx3fa3lijp34v7";
+      name = "kactivitymanagerd-5.10.5.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kde-cli-tools-5.10.4.tar.xz";
-      sha256 = "1d9bp2yi4i5g4lk4y51yhmixkhjfjz9g0nlg6l22p37rnwr416h6";
-      name = "kde-cli-tools-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kde-cli-tools-5.10.5.tar.xz";
+      sha256 = "1i2frbxvzlqlv210w50ccxn8ksqxranc93v0wfjvnhd7f8p9c7vk";
+      name = "kde-cli-tools-5.10.5.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kdecoration-5.10.4.tar.xz";
-      sha256 = "15m62a0wwvssrr2k065kqmxj00fc4pvfmnxx6aakvnf11jwzs0r5";
-      name = "kdecoration-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kdecoration-5.10.5.tar.xz";
+      sha256 = "0g24gisbnp92niff36bcnjk5pp84qc8cwmx283b887fzcn8v4mf3";
+      name = "kdecoration-5.10.5.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kde-gtk-config-5.10.4.tar.xz";
-      sha256 = "0r5kkvxf29mi45h0snsvjw9xkc02k9b2gai687sci7n8iwkjdc9j";
-      name = "kde-gtk-config-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kde-gtk-config-5.10.5.tar.xz";
+      sha256 = "1a5q8skykhvr5mixi59db2w1qsh8nj2dqncw4nmsh5nlh2ldmgm5";
+      name = "kde-gtk-config-5.10.5.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kdeplasma-addons-5.10.4.tar.xz";
-      sha256 = "19rd7lsxbjw9sr96jfis8hfdrpmm1djwi8cr2yw683zv5kjqzigf";
-      name = "kdeplasma-addons-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kdeplasma-addons-5.10.5.tar.xz";
+      sha256 = "1xdsa38i60x24p6xiv4x1cqd7f2xijs15c19qsjv594lnmbizbr5";
+      name = "kdeplasma-addons-5.10.5.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kgamma5-5.10.4.tar.xz";
-      sha256 = "04kfigplrhcc01dap9a7l43dh2ig3ihyc01vwsrik73l026vm2im";
-      name = "kgamma5-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kgamma5-5.10.5.tar.xz";
+      sha256 = "0rci4v5amhfiwawf2sj5f6cmcyq3lrx68mn8id279bpq35mr23v1";
+      name = "kgamma5-5.10.5.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/khotkeys-5.10.4.tar.xz";
-      sha256 = "16apzdf2g42sr349jdjjal0lv2bpginb72f1c5p8cs14nvg0cnys";
-      name = "khotkeys-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/khotkeys-5.10.5.tar.xz";
+      sha256 = "1ixxb18nz3f4i2qqr1lvss7b662sgj78kzqjs0gd9mf5ylhqj5is";
+      name = "khotkeys-5.10.5.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kinfocenter-5.10.4.tar.xz";
-      sha256 = "1r0a4z6wzzkb30y76xx4x1gfbka7h3qn1j0fxyf2h97vd362g8zr";
-      name = "kinfocenter-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kinfocenter-5.10.5.tar.xz";
+      sha256 = "0flfjypp6v2k99h11srigyc0ahy23869wz3ljbqbm3b0pgqs69sm";
+      name = "kinfocenter-5.10.5.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kmenuedit-5.10.4.tar.xz";
-      sha256 = "1kvspljbzrbglyq1l69r7gdlqww674hxdbvrhq1v95sh33i3l29w";
-      name = "kmenuedit-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kmenuedit-5.10.5.tar.xz";
+      sha256 = "0b786l5gm093dq1hvxcn97yg9fr0jmjhfl7sfd0cdn4pkg6almam";
+      name = "kmenuedit-5.10.5.tar.xz";
     };
   };
   kscreen = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kscreen-5.10.4.tar.xz";
-      sha256 = "0rahpg14raqngk8a63qh2bnqgga43dyzqfzd9ys94iqkxkmlsasw";
-      name = "kscreen-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kscreen-5.10.5.tar.xz";
+      sha256 = "1a8bqa4wqnjav2w0s39dh7hmb3mqxjnhqwsw6mycgaxicl0h37vf";
+      name = "kscreen-5.10.5.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kscreenlocker-5.10.4.tar.xz";
-      sha256 = "17sykdkd43z2x9ccvninbhgypysqr1p052cp1aj2wbvl54hhiznp";
-      name = "kscreenlocker-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kscreenlocker-5.10.5.tar.xz";
+      sha256 = "07c8x4pj9adwwm5036wbrrw2sj8xi9d8b6d7qya6bam9xrq0mxkb";
+      name = "kscreenlocker-5.10.5.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/ksshaskpass-5.10.4.tar.xz";
-      sha256 = "1nz6pw10k9r7y4h9wl4b5jxbk10jkdj8fymkzx94dcvgasia52jf";
-      name = "ksshaskpass-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/ksshaskpass-5.10.5.tar.xz";
+      sha256 = "194ca18kclwmg7j9kcl02hm01cidy0hh2r68j6gxkafnlmn1cjjw";
+      name = "ksshaskpass-5.10.5.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/ksysguard-5.10.4.tar.xz";
-      sha256 = "02p6c9lvgpcaszl5zigyjhcarjmp12hhhhfbkd448nmaklrw4qnl";
-      name = "ksysguard-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/ksysguard-5.10.5.tar.xz";
+      sha256 = "0ywz0ax29y0gm7c3lxwdkn5xvzpkd82a313wb3cz4iphqqga3jqn";
+      name = "ksysguard-5.10.5.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kwallet-pam-5.10.4.tar.xz";
-      sha256 = "1si9fyg4n7kxn2kff15r8ph6m5hipyb3fwif9hc0x5v8iwf7a9q2";
-      name = "kwallet-pam-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kwallet-pam-5.10.5.tar.xz";
+      sha256 = "0ws0835a0j3wqia85hcdsgfn48d71v96dmmvc2y5pp45ki648bn4";
+      name = "kwallet-pam-5.10.5.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kwayland-integration-5.10.4.tar.xz";
-      sha256 = "02d4sy3fzh45r2j13m8fr3p3xkd98j40mnzwf54ljb9irvm3fplc";
-      name = "kwayland-integration-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kwayland-integration-5.10.5.tar.xz";
+      sha256 = "0s1yhrvjgn455ayi368fkmdpmpyxl97c2pxy8rchfnk3g1ffhmdy";
+      name = "kwayland-integration-5.10.5.tar.xz";
     };
   };
   kwin = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kwin-5.10.4.tar.xz";
-      sha256 = "0p7yv3a1qsv87ymr7kz8ayp3zspak1qw8lp051qrnaabpz951r39";
-      name = "kwin-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kwin-5.10.5.tar.xz";
+      sha256 = "1nxyn31a00r9kh0aw5fmvxklw21b2l07y267m0q0n9w6bmn6nzyc";
+      name = "kwin-5.10.5.tar.xz";
     };
   };
   kwrited = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/kwrited-5.10.4.tar.xz";
-      sha256 = "1di7xlgszw8iy4w7722x9g9998q8y48j1s8qd6mryqryr9ryq9b3";
-      name = "kwrited-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/kwrited-5.10.5.tar.xz";
+      sha256 = "0wphhb4l6qb7lbklgxh2sc6wgqij4n3iwnhaarv2d17864r7ykc9";
+      name = "kwrited-5.10.5.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/libkscreen-5.10.4.tar.xz";
-      sha256 = "0zpybykj6s547j53a7x4flj45qhpk3z0d3sfp6wgi88gybnffj8g";
-      name = "libkscreen-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/libkscreen-5.10.5.tar.xz";
+      sha256 = "0a2lrrp8wp7ndgdvnh48781isin868ndsqw0xr21rn78n90580n6";
+      name = "libkscreen-5.10.5.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/libksysguard-5.10.4.tar.xz";
-      sha256 = "01w0laywva0p0ar2lvr1k5000bhjikjfxsb4f6p30qswrchrmrh3";
-      name = "libksysguard-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/libksysguard-5.10.5.tar.xz";
+      sha256 = "0ldcpjxy10cnwwc82ihy8xqjkavycrmv6wlbn0rwhnfs04n2rryn";
+      name = "libksysguard-5.10.5.tar.xz";
     };
   };
   milou = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/milou-5.10.4.tar.xz";
-      sha256 = "105fyrh5n90ih93b9lq21y6s2ckdgb7lf9624y13gii674yv9xhb";
-      name = "milou-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/milou-5.10.5.tar.xz";
+      sha256 = "06kq9s9lij66vy5024aps03pzpcz1ixf0b79a7ii1px2h1s7z4gz";
+      name = "milou-5.10.5.tar.xz";
     };
   };
   oxygen = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/oxygen-5.10.4.tar.xz";
-      sha256 = "0hip9vkp33dg51xr1v46i0w7fs6cqwx3lssw82qyzf042zipyikd";
-      name = "oxygen-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/oxygen-5.10.5.tar.xz";
+      sha256 = "0p1isrb8v0dkd27jnz6nbq44py7y3zzsjljn9xbv3d02vg802ym9";
+      name = "oxygen-5.10.5.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-desktop-5.10.4.tar.xz";
-      sha256 = "0g1cynvm58fg99n9ir0lwbsg3c4jh1fr330n12bx6ccgw66i1mgf";
-      name = "plasma-desktop-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-desktop-5.10.5.tar.xz";
+      sha256 = "1sxy2k2p15ag5pcy36lpn83nz8d1jb1iyq2nihf4yrc9jlxx9gqm";
+      name = "plasma-desktop-5.10.5.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-integration-5.10.4.tar.xz";
-      sha256 = "0rf50yr97if7i8ghjsladw9krkcjn45qnpq86siph2hnn784x2q6";
-      name = "plasma-integration-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-integration-5.10.5.tar.xz";
+      sha256 = "15cxwsdp78kx55py0wkwqpv4w8cf130hadmdvdw64lwr4gssvhjn";
+      name = "plasma-integration-5.10.5.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-nm-5.10.4.tar.xz";
-      sha256 = "0lxg2x73n353p69l4qgxm759f6vxl2z2rff60864yj80ija6i58c";
-      name = "plasma-nm-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-nm-5.10.5.tar.xz";
+      sha256 = "004nmkfy74qaba6hslv2cyb52l7q6ihpavi5j5ax8k66n5zx00bi";
+      name = "plasma-nm-5.10.5.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-pa-5.10.4.tar.xz";
-      sha256 = "0nxn1vhylpy91kz4xihhrxagjlwdm5xi10blgkfkq98npg7g1had";
-      name = "plasma-pa-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-pa-5.10.5.tar.xz";
+      sha256 = "0300x3w7mhyb5wpsj47qsfm73fc90iw1vxrgzl9014pxc3h14np1";
+      name = "plasma-pa-5.10.5.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-sdk-5.10.4.tar.xz";
-      sha256 = "0m1q39gxrjk5fmz5dkwxz0wjngv9xib6xiw3k8rscjbby5q2x4g0";
-      name = "plasma-sdk-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-sdk-5.10.5.tar.xz";
+      sha256 = "0mjndw132rn46sqjw5jdin8hn6lbrx5955h05jawk95sncr3d0yb";
+      name = "plasma-sdk-5.10.5.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-tests-5.10.4.tar.xz";
-      sha256 = "0l8f0p3z1xfc5ki4696yr4ckdpcfswg53f9bbwfzgwg54h109zs9";
-      name = "plasma-tests-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-tests-5.10.5.tar.xz";
+      sha256 = "0mfh35zdc4n52q01jbagxgr51hsvjlyfmnj6x4l2zpif0fpqpxh8";
+      name = "plasma-tests-5.10.5.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-workspace-5.10.4.tar.xz";
-      sha256 = "08d18swivlysh535fkkfc256rkl1p6b93y934w21bdyihs0mf18w";
-      name = "plasma-workspace-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-workspace-5.10.5.tar.xz";
+      sha256 = "1n12vzjnrhndkzki7dh9kzrwrvll5xqq0y02srb9bg3gyjbp54jl";
+      name = "plasma-workspace-5.10.5.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plasma-workspace-wallpapers-5.10.4.tar.xz";
-      sha256 = "04jp14y8k5bchs80hj3r2h3qi17q3i4fbq6g09457qv7i195xgr2";
-      name = "plasma-workspace-wallpapers-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plasma-workspace-wallpapers-5.10.5.tar.xz";
+      sha256 = "1z7mqk9nxh232dxl5jg20zbc5nkq5srks4f8b02va6wzfjhwhc88";
+      name = "plasma-workspace-wallpapers-5.10.5.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/plymouth-kcm-5.10.4.tar.xz";
-      sha256 = "0l0b2jpgz22f50i7zwmq5mij3p9ym6d059qvy35j96cyn69947nx";
-      name = "plymouth-kcm-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/plymouth-kcm-5.10.5.tar.xz";
+      sha256 = "11vfaaqd3mxbnq16rv7xsmfcj33i2cmdljdxib1sg5minybd072y";
+      name = "plymouth-kcm-5.10.5.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.10.4";
+    version = "1-5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/polkit-kde-agent-1-5.10.4.tar.xz";
-      sha256 = "1kk1g40pgzdwbpxymyf5f0m474g273nq7knkzz41jp7yqi7dh9jw";
-      name = "polkit-kde-agent-1-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/polkit-kde-agent-1-5.10.5.tar.xz";
+      sha256 = "158lkf76fz65nr0lx14skkcsk2p3xw98nh43z00wvm2c5qqzmnp2";
+      name = "polkit-kde-agent-1-5.10.5.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/powerdevil-5.10.4.tar.xz";
-      sha256 = "1qlxdn7w6grwpqlwfwwsh0ag5bshi8m9mz2s1zvrfgk09wvl6mr2";
-      name = "powerdevil-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/powerdevil-5.10.5.tar.xz";
+      sha256 = "0dghlgva8fybvhc09y1avzhgak246n4ad2njjvfnxpazpi2laxv7";
+      name = "powerdevil-5.10.5.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/sddm-kcm-5.10.4.tar.xz";
-      sha256 = "1sljbd57nn1n26jdrbyj8dgrjdz3rfq8vacvx96a2nj3csnf0qlk";
-      name = "sddm-kcm-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/sddm-kcm-5.10.5.tar.xz";
+      sha256 = "13hld5bndxhs6j3lja08zrc6czvpl4k385i8lb3g9zvn9vrk29sw";
+      name = "sddm-kcm-5.10.5.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/systemsettings-5.10.4.tar.xz";
-      sha256 = "05rchi657px3qizqq82z4k0wsjc4cm2w5wb1mb9ayg287cdrsnjy";
-      name = "systemsettings-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/systemsettings-5.10.5.tar.xz";
+      sha256 = "0b3wpmfjj2zmi7ickppz32i63dpn4jja3nnjrxn912yw47z4bri2";
+      name = "systemsettings-5.10.5.tar.xz";
     };
   };
   user-manager = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/user-manager-5.10.4.tar.xz";
-      sha256 = "16swrdmf0b26zy5qipb89smh3cps1fvcxkz12sxd8i92m6cxa903";
-      name = "user-manager-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/user-manager-5.10.5.tar.xz";
+      sha256 = "1fiih72jafshxgwfq4q9csv1i62mgj35qr87lh6lyady6aghajnq";
+      name = "user-manager-5.10.5.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.10.4";
+    version = "5.10.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.10.4/xdg-desktop-portal-kde-5.10.4.tar.xz";
-      sha256 = "01snfdj73r0hby9h32k7258r65ip62wk4p78qxibvffxm4ixw04l";
-      name = "xdg-desktop-portal-kde-5.10.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.10.5/xdg-desktop-portal-kde-5.10.5.tar.xz";
+      sha256 = "0rgv4nqkrwjzvhg8cmkin348n0i6sd4v444bk6j83y4m0lxdi1ba";
+      name = "xdg-desktop-portal-kde-5.10.5.tar.xz";
     };
   };
 }
