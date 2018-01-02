From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma: 5.11.4 -> 5.11.5
Date: Tue, 02 Jan 2018 22:37:15 +0000
Message-ID: <33356.patch.8aafa8383874@nixpkgs.nixlore.dev>
In-Reply-To: <33356@nixpkgs.nixlore.dev>
References: <33356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33356/commits/8aafa83838748f73409588e6d79692dce422e705
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 352 ++++++++++++++++----------------
 2 files changed, 177 insertions(+), 177 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 0469589e48cf..921441c02922 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.11.4/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.11.5/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 4b71e314fba9..ee605bdba8a2 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -3,355 +3,355 @@
 
 {
   bluedevil = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/bluedevil-5.11.4.tar.xz";
-      sha256 = "1xjvx5w2pkwj63hdxjkh4fdqyydxvc2sqg1pwkwqnw58z78lhq20";
-      name = "bluedevil-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/bluedevil-5.11.5.tar.xz";
+      sha256 = "0xzdf1qrf2nlpvn2hr9zk72hw027i318s9pnzgmqg1lwhdr276h5";
+      name = "bluedevil-5.11.5.tar.xz";
     };
   };
   breeze = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/breeze-5.11.4.tar.xz";
-      sha256 = "0nxp13x5326ahkrb37rbrsn7xhl9gbrrpnbhhflmr9zdx2af7700";
-      name = "breeze-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/breeze-5.11.5.tar.xz";
+      sha256 = "0xxwnhxpkdf4nyc1rvsjrnqsv1cgzs3a88mwfwpvci4snfva8jp1";
+      name = "breeze-5.11.5.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/breeze-grub-5.11.4.tar.xz";
-      sha256 = "1yz31j3dgzkliz8sk80d6fs0afnd45nw6xkhrws2aar2rnn9d1w4";
-      name = "breeze-grub-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/breeze-grub-5.11.5.tar.xz";
+      sha256 = "1l3dv1acgs6ssydg985d90136p9n4h0xry3xlx12g5wg07i8s89g";
+      name = "breeze-grub-5.11.5.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/breeze-gtk-5.11.4.tar.xz";
-      sha256 = "0n9fn3jp610g617561c8pr7i9v4k6cdpyqi7kl4f56h6cwq6b0ga";
-      name = "breeze-gtk-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/breeze-gtk-5.11.5.tar.xz";
+      sha256 = "0mkd1gqih5irmabxly2y744sr1iwxy7r7hx68jrd452nbvqvyrqq";
+      name = "breeze-gtk-5.11.5.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/breeze-plymouth-5.11.4.tar.xz";
-      sha256 = "099hl3dfcc3n4yh94hdhgnwy01a74s6as2yma57idcqw2akf6d0v";
-      name = "breeze-plymouth-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/breeze-plymouth-5.11.5.tar.xz";
+      sha256 = "0ydfrrsqvzn71j9x1f26771x99yiq59h745k476dcqajj2m0ari3";
+      name = "breeze-plymouth-5.11.5.tar.xz";
     };
   };
   discover = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/discover-5.11.4.tar.xz";
-      sha256 = "1n6s52n8ynsymcwjckkfxrnzsj15f10if8r3ka5qhd7w6nb2x2iz";
-      name = "discover-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/discover-5.11.5.tar.xz";
+      sha256 = "0yxsp4jimyrsxf72hinqa51ycg4hmfxrxdicm9n8qfz47srcgkml";
+      name = "discover-5.11.5.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/drkonqi-5.11.4.tar.xz";
-      sha256 = "0vnfx8sha9mdsdb5baw5xwlswm32wmd96kv8yzm3zr67fkz95n3s";
-      name = "drkonqi-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/drkonqi-5.11.5.tar.xz";
+      sha256 = "1kngafr1hdq6r02mpd4bj5lgbgzk2cd10f5zqsvdfgsirz91vfsf";
+      name = "drkonqi-5.11.5.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kactivitymanagerd-5.11.4.tar.xz";
-      sha256 = "10942fzaai30agzmbldwiwycpb7198qhgk3jr2p5wlfrawl1sl4q";
-      name = "kactivitymanagerd-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kactivitymanagerd-5.11.5.tar.xz";
+      sha256 = "11nnmqpw4kq96912rys2a539yzgncc5vp7b52wgc4is9i5czsr50";
+      name = "kactivitymanagerd-5.11.5.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kde-cli-tools-5.11.4.tar.xz";
-      sha256 = "07415ssr25lnr9klv6r7jclf9l5mca6dxf6xskwgixcap1fl5vdg";
-      name = "kde-cli-tools-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kde-cli-tools-5.11.5.tar.xz";
+      sha256 = "0d4d360pq6winykjp6lgq77k9yc435d5g71dj7bivkyilqc4cp8c";
+      name = "kde-cli-tools-5.11.5.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kdecoration-5.11.4.tar.xz";
-      sha256 = "0vvhhdd3jlb7x9zdc3bjalchhvjkg411ip379rifn9z7zxbrsq9m";
-      name = "kdecoration-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kdecoration-5.11.5.tar.xz";
+      sha256 = "0hl9mqwyfkh1r5nbl46g5axi446fdf7fw09b7v6l3jg9c5xbx89d";
+      name = "kdecoration-5.11.5.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kde-gtk-config-5.11.4.tar.xz";
-      sha256 = "08s5z7lck37cyzkkg5v9qrnlfxjrpfd565y2i1ng9k6vm9m39172";
-      name = "kde-gtk-config-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kde-gtk-config-5.11.5.tar.xz";
+      sha256 = "1y9ji82qlvp2z00xw0l32zj8asbg85n6azw8ringg2l6376r01l6";
+      name = "kde-gtk-config-5.11.5.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kdeplasma-addons-5.11.4.tar.xz";
-      sha256 = "19ywc3ryjax7g7wg969j256n4cr3n51lzxsw4gklf4n0px4pk2pi";
-      name = "kdeplasma-addons-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kdeplasma-addons-5.11.5.tar.xz";
+      sha256 = "1vp9r7ia5wriw5srpyq89nqdp82akz3jnh7dcbh2h0gdagw7hb94";
+      name = "kdeplasma-addons-5.11.5.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kgamma5-5.11.4.tar.xz";
-      sha256 = "1njzb06hk0lpj3s6i2hmlww0k7122dca9mi0rbr0ilfwha36ib2s";
-      name = "kgamma5-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kgamma5-5.11.5.tar.xz";
+      sha256 = "16vlx51n52j5q1nfsz4ji6bz4x6sfagxzn6q3r6ckj41rkwmp9gg";
+      name = "kgamma5-5.11.5.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/khotkeys-5.11.4.tar.xz";
-      sha256 = "0wszl7bzjl6gszvg9n4p8x3m6h0x5xx3qz3yi1y6g5mplfg7h0c6";
-      name = "khotkeys-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/khotkeys-5.11.5.tar.xz";
+      sha256 = "051yjqkf5bigz6cz2qbq0lggw9i6ydfaxrvy4xh40mw2c6x3xmvh";
+      name = "khotkeys-5.11.5.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kinfocenter-5.11.4.tar.xz";
-      sha256 = "0ff3v90fj187glb22rvp27kp1b83br71vshcq2cpfzrbv97wrqf4";
-      name = "kinfocenter-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kinfocenter-5.11.5.tar.xz";
+      sha256 = "0ym7i64k48x8dcln0lajj0379blp3c3a0axfcjibp3ya2xcaqdif";
+      name = "kinfocenter-5.11.5.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kmenuedit-5.11.4.tar.xz";
-      sha256 = "0kbqrri7mnnarfw45k7j3ckxdpkasc25prvn1zlhci0acqhz0skk";
-      name = "kmenuedit-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kmenuedit-5.11.5.tar.xz";
+      sha256 = "0wh4hk51k2mz1gqm9brvdy16gp2ap2iz5b6yjiqbkpz6giy88kwc";
+      name = "kmenuedit-5.11.5.tar.xz";
     };
   };
   kscreen = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kscreen-5.11.4.tar.xz";
-      sha256 = "0rjy594qj9825gan3r4iw4qphnksnrfn2f1dgyvd63ds70xm272h";
-      name = "kscreen-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kscreen-5.11.5.tar.xz";
+      sha256 = "0qa23qs8v8hm91190ssdnlg7dyljra7csgykb7d8la30yxa9vzc7";
+      name = "kscreen-5.11.5.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kscreenlocker-5.11.4.tar.xz";
-      sha256 = "0r2438s7gs39qbkprx90smvb8mlgqm486qgv34ljx9vi0zm4kq47";
-      name = "kscreenlocker-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kscreenlocker-5.11.5.tar.xz";
+      sha256 = "0qrby8jxmvmnr1abkry8h5xapdswabj27n35s9l71d9lp9p96naz";
+      name = "kscreenlocker-5.11.5.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/ksshaskpass-5.11.4.tar.xz";
-      sha256 = "1wqzwvlimw5mkq1hfzjjw9az3g9bdqkiw9m7vrxfb67asgmmbrbx";
-      name = "ksshaskpass-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/ksshaskpass-5.11.5.tar.xz";
+      sha256 = "08jf6f1i9xn0zsz2j2czgdzcr203wrlj1nlam26dakrphhaj8vm2";
+      name = "ksshaskpass-5.11.5.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/ksysguard-5.11.4.tar.xz";
-      sha256 = "1dl5q6k2ipdwlg8i5bh2xsz20wg5dwn8401rba9jzp3la97id2sc";
-      name = "ksysguard-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/ksysguard-5.11.5.tar.xz";
+      sha256 = "161bcmsw4bjlsgkr3izfsqbiwambmm3za8mln3m96nf70gpqpa6i";
+      name = "ksysguard-5.11.5.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kwallet-pam-5.11.4.tar.xz";
-      sha256 = "0xkgm0i0x1kcw4rcsv762pqs1vk2gxi09n421whq9ibmj8cm2ky2";
-      name = "kwallet-pam-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kwallet-pam-5.11.5.tar.xz";
+      sha256 = "0wqnaszvwclz2gn74nmhqmci39525hwvpc3igxzjhdccnkfb5ac4";
+      name = "kwallet-pam-5.11.5.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kwayland-integration-5.11.4.tar.xz";
-      sha256 = "03azlds5iv3mq7g1livrqca4k30znac088qllzl4rh0mfmw4bmcy";
-      name = "kwayland-integration-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kwayland-integration-5.11.5.tar.xz";
+      sha256 = "0xisgzymlhmbngvmv3dkh6a51dqnhcwrjj2480f0yxsmhvknxrps";
+      name = "kwayland-integration-5.11.5.tar.xz";
     };
   };
   kwin = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kwin-5.11.4.tar.xz";
-      sha256 = "0lfp2nyh28mlqbm3qjhd9adgp8w8j2gfn6xzw8ckxmkrzpdv52gr";
-      name = "kwin-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kwin-5.11.5.tar.xz";
+      sha256 = "06bz2vm78i1x0i0ljdqd2a0bnnrfwz9zvlg7r86qlmhkzn2dpc4z";
+      name = "kwin-5.11.5.tar.xz";
     };
   };
   kwrited = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/kwrited-5.11.4.tar.xz";
-      sha256 = "16l280dh3fw0sn3h9yprb74wmc0adsqq092s4dyka55md06qzqif";
-      name = "kwrited-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/kwrited-5.11.5.tar.xz";
+      sha256 = "0sx5v1apambb8w6mndkkp2lvwlqwzbpxxp5d5zsz96lxndjx6sbv";
+      name = "kwrited-5.11.5.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/libkscreen-5.11.4.tar.xz";
-      sha256 = "0sv3q6zmplm0iz6ax87763mg771zvk1dfdh2gmiz2dn2lnxbkrzd";
-      name = "libkscreen-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/libkscreen-5.11.5.tar.xz";
+      sha256 = "03cnr7z74j2kjwbg1ddavmj0l8hpxg7bg2ipglirnzvp2ihv1wzg";
+      name = "libkscreen-5.11.5.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/libksysguard-5.11.4.tar.xz";
-      sha256 = "1ry4478fv7blp80zyhz0xr3qragsddrkzjzmxkdarh01f4p987aq";
-      name = "libksysguard-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/libksysguard-5.11.5.tar.xz";
+      sha256 = "0f2py4zkqzpxxf3mqaij0q8ka0v3nschj17dv6rbzzmr5mjv825f";
+      name = "libksysguard-5.11.5.tar.xz";
     };
   };
   milou = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/milou-5.11.4.tar.xz";
-      sha256 = "1zq6gcmjc4wa23b2c94nwsxranpangl2b3apj56qpl68bjfvlrbq";
-      name = "milou-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/milou-5.11.5.tar.xz";
+      sha256 = "0ja7a668wv67vb3mgsd2nbjdcp0lm7aix5dpc496wr1jy47pxv8a";
+      name = "milou-5.11.5.tar.xz";
     };
   };
   oxygen = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/oxygen-5.11.4.tar.xz";
-      sha256 = "0vfs220w6rc0vf5y2qshqby1jmd5kgm0gqkzg9ckgvjm0skbk75z";
-      name = "oxygen-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/oxygen-5.11.5.tar.xz";
+      sha256 = "1n2xr3a0002xfiy99gjqlny76nxjlss1d3sgcj8adpza44j91228";
+      name = "oxygen-5.11.5.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-desktop-5.11.4.tar.xz";
-      sha256 = "0adc9fi582x7gkxsxz3xhs0h6ardxbcxsl5xxzi3y2bmhd4f7vrq";
-      name = "plasma-desktop-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-desktop-5.11.5.tar.xz";
+      sha256 = "0djzs80mr0radmhai3k7jnlwlp76maf7vvrgkfckzs63n1jhdhb3";
+      name = "plasma-desktop-5.11.5.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-integration-5.11.4.tar.xz";
-      sha256 = "0wialbswpgf03paxfr4473sgb11fymxw34xvwdql6wwks86xyf6k";
-      name = "plasma-integration-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-integration-5.11.5.tar.xz";
+      sha256 = "1rmq8i0flrvqcl21fnn94d58zyw55scagrzbjw92p34i1mllhif1";
+      name = "plasma-integration-5.11.5.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-nm-5.11.4.tar.xz";
-      sha256 = "1kjbad69s3dfqgv1zyfzq7bmfyhr0hd4xwhf6bljad8d2l5azydi";
-      name = "plasma-nm-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-nm-5.11.5.tar.xz";
+      sha256 = "11lw26nd1rp2wbmqlf37wgk8qzv4fcc5x04g1i1h7c6hmjf5svqv";
+      name = "plasma-nm-5.11.5.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-pa-5.11.4.tar.xz";
-      sha256 = "0zg34xs3fbxig63i1lf0hyfsmsis3d5gmlgyqc0vkdbwg6l2qpbw";
-      name = "plasma-pa-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-pa-5.11.5.tar.xz";
+      sha256 = "1gdkz9yx21skg3c95nwh1mwacvrklgpfl0cspsmyyfnbnv93cz94";
+      name = "plasma-pa-5.11.5.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-sdk-5.11.4.tar.xz";
-      sha256 = "0vis5psn2zyglkd6gcgqsnf99b38dcjpq3rwbyhj8rfjcakdg4nx";
-      name = "plasma-sdk-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-sdk-5.11.5.tar.xz";
+      sha256 = "013dc8dg0nhgdjlflgpqi28jsyparnwrj5am8lzvc0kkd9f69yhk";
+      name = "plasma-sdk-5.11.5.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-tests-5.11.4.tar.xz";
-      sha256 = "1kifka84csqsm3qjycagwx093hv3n5wsxl8p6xpa44cxjg4xjqfa";
-      name = "plasma-tests-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-tests-5.11.5.tar.xz";
+      sha256 = "00n1i6s1811w5h37i2iyy924495d2w24vfsl348cxplfxpxhcqf0";
+      name = "plasma-tests-5.11.5.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-vault-5.11.4.tar.xz";
-      sha256 = "1pymr6hiz0j4x98dchrzsq17ddlbcj5f9dggzr0fiw4sm5yvyxz0";
-      name = "plasma-vault-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-vault-5.11.5.tar.xz";
+      sha256 = "1pg891fahslnjn5jdsjjlw8i2l71ddznxjg96l9wycvh6nn7k0v6";
+      name = "plasma-vault-5.11.5.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-workspace-5.11.4.tar.xz";
-      sha256 = "1qin68zcczgf3rwa8gg4i3rcsy6i8na9z8kk4bm9q3mfagbzqfx8";
-      name = "plasma-workspace-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-workspace-5.11.5.tar.xz";
+      sha256 = "1ipklc6v2ml095sy80rgq4123vkk3famjwf8s3rgkk172s76qm98";
+      name = "plasma-workspace-5.11.5.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plasma-workspace-wallpapers-5.11.4.tar.xz";
-      sha256 = "09q63i85d82fdq9vafv55wiflndil048ryn9n3kpa4v9s0yjklkh";
-      name = "plasma-workspace-wallpapers-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plasma-workspace-wallpapers-5.11.5.tar.xz";
+      sha256 = "0zhcpbb74phnmr24kxcp0k6gr7gjzdfbrrv4xjjb2qpg2d00l3pm";
+      name = "plasma-workspace-wallpapers-5.11.5.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/plymouth-kcm-5.11.4.tar.xz";
-      sha256 = "17jyg6133xb0f1dm1c0cpys2008aa65k1y1ap4b3y29xyv1p79rd";
-      name = "plymouth-kcm-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/plymouth-kcm-5.11.5.tar.xz";
+      sha256 = "152fyg5hc3rzvqw0z88pgapnhc64jx34vcqgsslsfja8mwk9h0ql";
+      name = "plymouth-kcm-5.11.5.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.11.4";
+    version = "1-5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/polkit-kde-agent-1-5.11.4.tar.xz";
-      sha256 = "004ra4nb6dh3b1lmpfg303fg7201d2sm9f4glkj0mk3a0s9fkfcw";
-      name = "polkit-kde-agent-1-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/polkit-kde-agent-1-5.11.5.tar.xz";
+      sha256 = "0bwv567czi9h3rxgn19aw10nq5c674zd8wgk9nj006km1yyxrgy6";
+      name = "polkit-kde-agent-1-5.11.5.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/powerdevil-5.11.4.tar.xz";
-      sha256 = "0cncn8xv5sqv1wqmnmhmqn2jznzy7yik4hvq0vadsrh4blyzwyrj";
-      name = "powerdevil-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/powerdevil-5.11.5.tar.xz";
+      sha256 = "0jqf85bain8vj5plxvvbdwiwc2jyb1r6idajhr6igcpjryfa75hj";
+      name = "powerdevil-5.11.5.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/sddm-kcm-5.11.4.tar.xz";
-      sha256 = "1jhm5gbz296hk1dc7476kw23v73l7s939baln5v5pax349w40l23";
-      name = "sddm-kcm-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/sddm-kcm-5.11.5.tar.xz";
+      sha256 = "1ln1h4r614rg4w6b7g5l7yqqijkaaj04s4g4m41d8rg8z5ywq4v0";
+      name = "sddm-kcm-5.11.5.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/systemsettings-5.11.4.tar.xz";
-      sha256 = "1j555f505hbc2zmg7biv05llzd2bb58z5ccspdgcvmskkwm2rlb3";
-      name = "systemsettings-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/systemsettings-5.11.5.tar.xz";
+      sha256 = "0ycdfl585853481bjix63nnj7qvg767qpbyr015k32c1v3vllx8y";
+      name = "systemsettings-5.11.5.tar.xz";
     };
   };
   user-manager = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/user-manager-5.11.4.tar.xz";
-      sha256 = "0mz6kaqwns57bwp2gl7qzm7mwq3w2qh6kyp7m5qqh96wgq133c55";
-      name = "user-manager-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/user-manager-5.11.5.tar.xz";
+      sha256 = "1r4q411g2r6cz4z6bm5jwygfbvrfrl8dawdd69s6h93ixs7697s4";
+      name = "user-manager-5.11.5.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.11.4";
+    version = "5.11.5";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.11.4/xdg-desktop-portal-kde-5.11.4.tar.xz";
-      sha256 = "162gc6bfsxlj5rc4yz94sv41p75gf2kgayxa534gw3zhvry1jb52";
-      name = "xdg-desktop-portal-kde-5.11.4.tar.xz";
+      url = "${mirror}/stable/plasma/5.11.5/xdg-desktop-portal-kde-5.11.5.tar.xz";
+      sha256 = "07xwb4zbf0cp4a672vs631dh9cqyvn0j9wwlknc21jzr619mnkap";
+      name = "xdg-desktop-portal-kde-5.11.5.tar.xz";
     };
   };
 }
