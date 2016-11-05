From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] kde5.plasma: 5.8.1 -> 5.8.2
Date: Sat, 05 Nov 2016 19:53:28 +0000
Message-ID: <20197.patch.8dce606c72a2@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/8dce606c72a2d36f7d7c59180a0750413c79da84
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9cd8b4e2d7846d897787963d5a2e11d3c12f30e1)
---
 pkgs/desktops/kde-5/plasma/fetch.sh |   2 +-
 pkgs/desktops/kde-5/plasma/srcs.nix | 320 ++++++++++++++--------------
 2 files changed, 161 insertions(+), 161 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/fetch.sh b/pkgs/desktops/kde-5/plasma/fetch.sh
index 5a19edffe9b7..a5ddcf356771 100644
--- a/pkgs/desktops/kde-5/plasma/fetch.sh
+++ b/pkgs/desktops/kde-5/plasma/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.1/ -A '*.tar.xz' )
+WGET_ARGS=( http://download.kde.org/stable/plasma/5.8.2/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/kde-5/plasma/srcs.nix b/pkgs/desktops/kde-5/plasma/srcs.nix
index 8ff8f210315b..5fc836f10a8b 100644
--- a/pkgs/desktops/kde-5/plasma/srcs.nix
+++ b/pkgs/desktops/kde-5/plasma/srcs.nix
@@ -3,323 +3,323 @@
 
 {
   bluedevil = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/bluedevil-5.8.1.tar.xz";
-      sha256 = "0j2mrx2qchcl1s13j3bhqrbgx7myq901clb20x4v9bfdcv1j9cp1";
-      name = "bluedevil-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/bluedevil-5.8.2.tar.xz";
+      sha256 = "1m8bhvh27af8hwqyicsrqbxsfl6mmwlyc9y9cv5fh4rkf0lkcsnd";
+      name = "bluedevil-5.8.2.tar.xz";
     };
   };
   breeze = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/breeze-5.8.1.tar.xz";
-      sha256 = "1s9z8j4jzs951yv1742lq5yh4pz82rkc1d80d7q2yh6964ck733p";
-      name = "breeze-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/breeze-5.8.2.tar.xz";
+      sha256 = "1n87n2vaxgb7wpg5jmb6x6l1z6gwl8jh9kjrgaq0blm1qkhac3k8";
+      name = "breeze-5.8.2.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/breeze-grub-5.8.1.tar.xz";
-      sha256 = "1d3skcj2yg82f5nqghpz9nbz1yb0b5kps3lf28hsq2k2vpqrp4mc";
-      name = "breeze-grub-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/breeze-grub-5.8.2.tar.xz";
+      sha256 = "1q4i87xvxajz67lkdf9k9z6vy6l0wlirz31n043fyy32gw0mrmf1";
+      name = "breeze-grub-5.8.2.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/breeze-gtk-5.8.1.tar.xz";
-      sha256 = "0nmf6h9kvq5l73yqri3xvldyw669a3rgbjmjizzq1qisri3y0qsz";
-      name = "breeze-gtk-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/breeze-gtk-5.8.2.tar.xz";
+      sha256 = "1vdn7nh1vn8cjxd6cvaj12imd523g7qjc7rlhih6q76ly6h9hv7k";
+      name = "breeze-gtk-5.8.2.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/breeze-plymouth-5.8.1.tar.xz";
-      sha256 = "149af4ja38h9sln7sfi05zxwnd8whhmp849zyxgbvdrjc3xxsvcz";
-      name = "breeze-plymouth-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/breeze-plymouth-5.8.2.tar.xz";
+      sha256 = "1dkp0h3idzpfbvwrmjzn5sbq0077ndr36qh087yyhdjwj1mlk98r";
+      name = "breeze-plymouth-5.8.2.tar.xz";
     };
   };
   discover = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/discover-5.8.1.tar.xz";
-      sha256 = "01njqp15qlqvkppn83m2y0yf64v53378f7l2zkzcyxx00pvq2ivk";
-      name = "discover-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/discover-5.8.2.tar.xz";
+      sha256 = "00zmdr6di37rcqncss4z51557a8zzli7n01imjjv8h784vkn0p04";
+      name = "discover-5.8.2.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kactivitymanagerd-5.8.1.tar.xz";
-      sha256 = "0pdr4m9qm62v7qansax1jl8va9j4iarmw0iw4cm60m7g6z1aaf4m";
-      name = "kactivitymanagerd-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kactivitymanagerd-5.8.2.tar.xz";
+      sha256 = "1dgdxpdxkdz0l498sadgfbp21by8d73r11ibb6mvxwmrba6q4lsc";
+      name = "kactivitymanagerd-5.8.2.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kde-cli-tools-5.8.1.tar.xz";
-      sha256 = "1bvirh2cbp8cmqrm9h1kdpjdrzbbl9nxsgwh3fw7374k3lsiry01";
-      name = "kde-cli-tools-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kde-cli-tools-5.8.2.tar.xz";
+      sha256 = "1gwp6hkpfaijxxc1v4km6kcwrzvwagkn5dgl181xghra26ar0bca";
+      name = "kde-cli-tools-5.8.2.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kdecoration-5.8.1.tar.xz";
-      sha256 = "09d59f10jsvhsh8dwnz9vd4ngiy22si5wcpj0idml4xvkq1sn1gj";
-      name = "kdecoration-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kdecoration-5.8.2.tar.xz";
+      sha256 = "0wbi6z3k9s18fi1vc7larnhwcdzrxrc13plpcnl365la8zrnp766";
+      name = "kdecoration-5.8.2.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kde-gtk-config-5.8.1.tar.xz";
-      sha256 = "1yz9abniqjsp8xc4dndcsbvjigff10787fflwczz4f48is611s3f";
-      name = "kde-gtk-config-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kde-gtk-config-5.8.2.tar.xz";
+      sha256 = "16kn6wy71x1zjpfppiwpmj6skw97ni5pyg2b2af733spfbkx0ca7";
+      name = "kde-gtk-config-5.8.2.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kdeplasma-addons-5.8.1.tar.xz";
-      sha256 = "1148kxdkrdyspy5y3wbs4l7asig4imjjlmssn5g0p8h3q8ag8lbx";
-      name = "kdeplasma-addons-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kdeplasma-addons-5.8.2.tar.xz";
+      sha256 = "18d9a2iwvr4klgm10yvsjjhszkc6zk26kmsay4c2q4pqbsvq7nqq";
+      name = "kdeplasma-addons-5.8.2.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kgamma5-5.8.1.tar.xz";
-      sha256 = "1v390jlfd56v2pins903yx3z4i32dkjf4cg48ah66shxqp2lr55g";
-      name = "kgamma5-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kgamma5-5.8.2.tar.xz";
+      sha256 = "0l73w2arpvv7x4yawp044j781pwmwpijr23mwhfcmnw7bmc7g5vn";
+      name = "kgamma5-5.8.2.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/khotkeys-5.8.1.tar.xz";
-      sha256 = "1g3qd9v2mxi8a9556x8hrj30d0wcv0bqr414zxl631c8sm0rwami";
-      name = "khotkeys-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/khotkeys-5.8.2.tar.xz";
+      sha256 = "17cmlny98ip0ckdafhlqm97p0rkrr9w2d18xf0hdxcypj13q4ba5";
+      name = "khotkeys-5.8.2.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kinfocenter-5.8.1.tar.xz";
-      sha256 = "0iarh97wpq0l5llasb2ikd2f53v41rilj4f6qj1flmxligs4pwdd";
-      name = "kinfocenter-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kinfocenter-5.8.2.tar.xz";
+      sha256 = "1j1l3fczw7sy43dff0mcwpvyvfz4r7ja7zg7x8vq5v2hi3c3f865";
+      name = "kinfocenter-5.8.2.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kmenuedit-5.8.1.tar.xz";
-      sha256 = "128cqnxw6rkb378p05s33i7yyz6yydnfdbf462ngiq628n6aqvrp";
-      name = "kmenuedit-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kmenuedit-5.8.2.tar.xz";
+      sha256 = "0r214s2pqm925l1mpzj4cwk73xvsf00wbm4g495dc63kwxpamx21";
+      name = "kmenuedit-5.8.2.tar.xz";
     };
   };
   kscreen = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kscreen-5.8.1.tar.xz";
-      sha256 = "0m9ddmp4vi38vkzik8bi5mir1mw66il2dfrf77h7amwfsnkicvfi";
-      name = "kscreen-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kscreen-5.8.2.tar.xz";
+      sha256 = "03i2zwpalq4d1y38bkwacvkqfanzdsdpafpqw17qjcan3jgxkkwr";
+      name = "kscreen-5.8.2.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kscreenlocker-5.8.1.tar.xz";
-      sha256 = "08ibp746w1xp6p5ccyl0p16giwcfrvq3nakwhwvhlwh0lirgvlrh";
-      name = "kscreenlocker-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kscreenlocker-5.8.2.tar.xz";
+      sha256 = "0may2h54yamzzd3jfv50skcxsws2liw36vb4smvyv9j8nvqvwyp1";
+      name = "kscreenlocker-5.8.2.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/ksshaskpass-5.8.1.tar.xz";
-      sha256 = "0yma28axv91zl0zjanrnwjjws9l187l6m4cjshy4ai77prcyzlqn";
-      name = "ksshaskpass-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/ksshaskpass-5.8.2.tar.xz";
+      sha256 = "1wk8jrwlr7lndsbhngkffvpjrqwi88x19vrxivb18gcr28m6403s";
+      name = "ksshaskpass-5.8.2.tar.xz";
     };
   };
   ksysguard = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/ksysguard-5.8.1.tar.xz";
-      sha256 = "1msrxhlln561y78gi6rdqzkv9sc0pk3w0znca9fjlsnacl7dbcn9";
-      name = "ksysguard-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/ksysguard-5.8.2.tar.xz";
+      sha256 = "1myg260bn7bjv18wadwzfwns9jc63r5plk3psdf6w727hcmizvnn";
+      name = "ksysguard-5.8.2.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kwallet-pam-5.8.1.tar.xz";
-      sha256 = "1nl0lb71s2sqhdplyfn5xl01q8zrqj544vlmjd2vc1a18p6qlkcy";
-      name = "kwallet-pam-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kwallet-pam-5.8.2.tar.xz";
+      sha256 = "1iw8cyr44kwjfqhf1ybnjy0pjv4yk87w3vir8j91an4mxhdcc2sb";
+      name = "kwallet-pam-5.8.2.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kwayland-integration-5.8.1.tar.xz";
-      sha256 = "1qwdlv7k6r7rzzihvmfhp4bsnz0nlfbi70fxxkdxdr49k1wqhxih";
-      name = "kwayland-integration-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kwayland-integration-5.8.2.tar.xz";
+      sha256 = "12zmf11117y5zp307ymfy5gsjpcf97sqw1n3nzk55p9kzlfln1pa";
+      name = "kwayland-integration-5.8.2.tar.xz";
     };
   };
   kwin = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kwin-5.8.1.tar.xz";
-      sha256 = "0b1p6vz87ffy30ja5nz9n1q0i1nhjllcr0rfqnwa1b6wkiv7dabl";
-      name = "kwin-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kwin-5.8.2.tar.xz";
+      sha256 = "04c9bvbd487pgf4l7a7vxaydjr9hwdjg149mzcxzm5y1nx7ll08y";
+      name = "kwin-5.8.2.tar.xz";
     };
   };
   kwrited = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/kwrited-5.8.1.tar.xz";
-      sha256 = "0sk7lwrwl7h174x7bips9a4nzb4wrfqyby0whp8qjpxq891cxbgy";
-      name = "kwrited-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/kwrited-5.8.2.tar.xz";
+      sha256 = "1659783rca0hcisrhxz1bnimn0q17825sbs6zlwxlwsh2qq8fq23";
+      name = "kwrited-5.8.2.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/libkscreen-5.8.1.tar.xz";
-      sha256 = "1pgpn49vgjx9ydqvnvvrs87sjc7zkfcyddw00270m6pk76zcxvc4";
-      name = "libkscreen-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/libkscreen-5.8.2.tar.xz";
+      sha256 = "0p2nhgvr3cxq0js6zkcnhglwqffnrnws8vdi7lyl069y9r8lvp7c";
+      name = "libkscreen-5.8.2.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/libksysguard-5.8.1.tar.xz";
-      sha256 = "1l9gwirs6b3iingq6fcv3yfhkqifjwwg0vwpz9041rj4rry4h73p";
-      name = "libksysguard-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/libksysguard-5.8.2.tar.xz";
+      sha256 = "158n30wbpsgbw3axhhsc58hnwhwdd02j3zc9hhcybmnbkfl5c96l";
+      name = "libksysguard-5.8.2.tar.xz";
     };
   };
   milou = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/milou-5.8.1.tar.xz";
-      sha256 = "0znxcmm0h3ghzy22bpcca3jkxypq9zhlwbka4a7skw7ckl55xszm";
-      name = "milou-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/milou-5.8.2.tar.xz";
+      sha256 = "0ikba2xk2d4v66rhdln97d89avrkbhpjh1zir5ds3s103yyrj4q9";
+      name = "milou-5.8.2.tar.xz";
     };
   };
   oxygen = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/oxygen-5.8.1.tar.xz";
-      sha256 = "0fbj96614f59xkl7ia3k810in793jkmqmzb5csmng19qw1qjg5wk";
-      name = "oxygen-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/oxygen-5.8.2.tar.xz";
+      sha256 = "1n0gfgn7m0953dd69nvl0ikp97zmcn3hjm01s43nxjma3gp8pqar";
+      name = "oxygen-5.8.2.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-desktop-5.8.1.tar.xz";
-      sha256 = "1da96cy3pkryhff6f5cnyvvicz8brjjjh17k0rg5vbrd53zgsz4r";
-      name = "plasma-desktop-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-desktop-5.8.2.tar.xz";
+      sha256 = "0023wb3fnk0cap7v2zwig6h3vqvykrwwq9vyl0xbsj5vzx3f8yqj";
+      name = "plasma-desktop-5.8.2.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-integration-5.8.1.tar.xz";
-      sha256 = "1xfc7nn5gcfccmby7ivwh7clrk1z4k8m1qag14r1rxfv8gnswm67";
-      name = "plasma-integration-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-integration-5.8.2.tar.xz";
+      sha256 = "1z7pd5j7llac1iv4w4q4r9wysqi4shc65fcg6bh637gxqjgyq4rf";
+      name = "plasma-integration-5.8.2.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-nm-5.8.1.tar.xz";
-      sha256 = "0v34nvc004zini3i3ya9xw6cvyyh3r7i7z2kijjaqi70vnhx1dp6";
-      name = "plasma-nm-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-nm-5.8.2.tar.xz";
+      sha256 = "035nhs8z977gp3d041ywnam1y4vk7458mx81f2qrx2bv8g6znq22";
+      name = "plasma-nm-5.8.2.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-pa-5.8.1.tar.xz";
-      sha256 = "1dhqljwn1ihr4wj4785ggja6gvjm5cwfyc5gvmkvb2ls226k2ihb";
-      name = "plasma-pa-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-pa-5.8.2.tar.xz";
+      sha256 = "1j55q4brjh77i1imr7pb9gp9a8vaynnr2ljdsm4jqsijwcjj1yhi";
+      name = "plasma-pa-5.8.2.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-sdk-5.8.1.tar.xz";
-      sha256 = "0gav6b7bnxl9myf440lygiaymj8jmj6b5mf2nr4vnibymiiq6asm";
-      name = "plasma-sdk-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-sdk-5.8.2.tar.xz";
+      sha256 = "0h6393qxwms0xdq69nyzs18kbyl6amzff26l20fqpp49xrqpq95y";
+      name = "plasma-sdk-5.8.2.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-tests-5.8.1.tar.xz";
-      sha256 = "1g5cx7vbghw2av7c943whgmsasgw612ccb9nl5kdfb0g0icpxalk";
-      name = "plasma-tests-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-tests-5.8.2.tar.xz";
+      sha256 = "0ls8mxabvw39xb8nrl89n1jn0bkgykzx7hcv45q17aw5jm8s0wy5";
+      name = "plasma-tests-5.8.2.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-workspace-5.8.1.tar.xz";
-      sha256 = "0p7d9a612qqhfm296gg2qda4cqnqy51znbapddyra5dq9ywkhnn0";
-      name = "plasma-workspace-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-workspace-5.8.2.tar.xz";
+      sha256 = "1dxvxz9qvkg1h79j997qgs573l730w1g0n1dy78n344bnvn8zx44";
+      name = "plasma-workspace-5.8.2.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/plasma-workspace-wallpapers-5.8.1.tar.xz";
-      sha256 = "17xz75pfpgyzynjy7n1bdm2cnbqyrqhi0d7b4ghpvygg0m1iba9s";
-      name = "plasma-workspace-wallpapers-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/plasma-workspace-wallpapers-5.8.2.tar.xz";
+      sha256 = "0wkkpl1n6ggicgj6lszmb661wrmddhq9wx3djr3hyvvi5r586rxi";
+      name = "plasma-workspace-wallpapers-5.8.2.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.8.1";
+    version = "1-5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/polkit-kde-agent-1-5.8.1.tar.xz";
-      sha256 = "1q5wfr308ayqarvq0fr049aqfwz36hyx8wl7pirllralnz2wmvgv";
-      name = "polkit-kde-agent-1-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/polkit-kde-agent-1-5.8.2.tar.xz";
+      sha256 = "1ipli3xq4dc8lnyamqfzsjcfh3808gbw3qaaqksng2ki0i84aw8f";
+      name = "polkit-kde-agent-1-5.8.2.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/powerdevil-5.8.1.tar.xz";
-      sha256 = "0qkmdnck3im0wd1v9a24p8pxwxi38x7kx1a4z8zddsd8pd8d8sjv";
-      name = "powerdevil-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/powerdevil-5.8.2.tar.xz";
+      sha256 = "0bjk08f3bliy4cz3pcs77qhsc3l82fqk3q0djiwgmsr77ksabj7x";
+      name = "powerdevil-5.8.2.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/sddm-kcm-5.8.1.tar.xz";
-      sha256 = "0kflarcq3q1gbd1blxpspq918cyxxwyigwv8jsmr29yfx947ik17";
-      name = "sddm-kcm-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/sddm-kcm-5.8.2.tar.xz";
+      sha256 = "1n3r2hjwrsxiwzzgkpf4xgp2645kzzdl49i91qcsqznhiqp7kjx3";
+      name = "sddm-kcm-5.8.2.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/systemsettings-5.8.1.tar.xz";
-      sha256 = "04f0z4gq7zyyljb84na184q1wn6mkr9mg06mfv9zkbamsfaiazd8";
-      name = "systemsettings-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/systemsettings-5.8.2.tar.xz";
+      sha256 = "157knafprh4b689jjr8w4bqrh9kp92ggvf40s4ny8cfyjr2bzcvi";
+      name = "systemsettings-5.8.2.tar.xz";
     };
   };
   user-manager = {
-    version = "5.8.1";
+    version = "5.8.2";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.8.1/user-manager-5.8.1.tar.xz";
-      sha256 = "1bccibypnv58gkmh895w1b9lnmhwda1kypxbd34b9hcldq1dgag7";
-      name = "user-manager-5.8.1.tar.xz";
+      url = "${mirror}/stable/plasma/5.8.2/user-manager-5.8.2.tar.xz";
+      sha256 = "1344qvzrlswc69wvnaqic300wxra6ix6w6iczj29sprxsa5ycf91";
+      name = "user-manager-5.8.2.tar.xz";
     };
   };
 }
