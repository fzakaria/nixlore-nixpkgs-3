From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde5.applications: 16.08.2 -> 16.08.3
Date: Tue, 15 Nov 2016 13:23:41 +0000
Message-ID: <20432.patch.ec63ae31eb15@nixpkgs.nixlore.dev>
In-Reply-To: <20432@nixpkgs.nixlore.dev>
References: <20432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20432/commits/ec63ae31eb15a938bbf1f891fc16cb4ff1a5eaba
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/fetch.sh |    2 +-
 pkgs/desktops/kde-5/applications/srcs.nix | 2064 ++++++++++-----------
 2 files changed, 1033 insertions(+), 1033 deletions(-)

diff --git a/pkgs/desktops/kde-5/applications/fetch.sh b/pkgs/desktops/kde-5/applications/fetch.sh
index 666acf1a8cb4..845548c4f5bc 100644
--- a/pkgs/desktops/kde-5/applications/fetch.sh
+++ b/pkgs/desktops/kde-5/applications/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://ftp.ussg.iu.edu/kde/stable/applications/16.08.2/ --cut-dirs=1 -A '*.tar.xz' )
+WGET_ARGS=( http://ftp.ussg.iu.edu/kde/stable/applications/16.08.3/ --cut-dirs=1 -A '*.tar.xz' )
diff --git a/pkgs/desktops/kde-5/applications/srcs.nix b/pkgs/desktops/kde-5/applications/srcs.nix
index a8c984ad6457..f6f13a2f2e5e 100644
--- a/pkgs/desktops/kde-5/applications/srcs.nix
+++ b/pkgs/desktops/kde-5/applications/srcs.nix
@@ -3,2067 +3,2067 @@
 
 {
   akonadi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-16.08.2.tar.xz";
-      sha256 = "141da3xj9d5gwksh9lz93s4zsvpadf314345ai6lirhhi99683g6";
-      name = "akonadi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-16.08.3.tar.xz";
+      sha256 = "1k967l551r4kzj2hyfikr7ky8n77rhcniscw7f8a42vmdxnr5jvy";
+      name = "akonadi-16.08.3.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-calendar-16.08.2.tar.xz";
-      sha256 = "0jpmh5051mxcndaf1clldz7zzfhfyi8qxz87lj20s0d4gzrf6cpw";
-      name = "akonadi-calendar-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-calendar-16.08.3.tar.xz";
+      sha256 = "1wh69vns5aw2av1hfcrz0gymqv8884xl0ss0yvcg9s478l550yj9";
+      name = "akonadi-calendar-16.08.3.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-contacts-16.08.2.tar.xz";
-      sha256 = "0d3cjyq4i778zvy13wm2gfpzkibsr17wgxydqm5ac5wkl30wb07l";
-      name = "akonadi-contacts-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-contacts-16.08.3.tar.xz";
+      sha256 = "12cdqkx7i7wahqf5zb4dxmbvzidvxw77imsjqaw0qw7jd5hnybmd";
+      name = "akonadi-contacts-16.08.3.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-mime-16.08.2.tar.xz";
-      sha256 = "0q1g6g1dyj82ya8dfnq87asx9qnmqypsmb873y20i8x3pkzjwzld";
-      name = "akonadi-mime-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-mime-16.08.3.tar.xz";
+      sha256 = "1jlsqlfyr1rl1ny2nyccwiqzs72fi2qzim3qg4j6749y3imi8rvx";
+      name = "akonadi-mime-16.08.3.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-notes-16.08.2.tar.xz";
-      sha256 = "0ryw21y25iq28rn75gibfxlwgyx0fz1y37lkgnqfcl3mwj16gcb4";
-      name = "akonadi-notes-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-notes-16.08.3.tar.xz";
+      sha256 = "1fmpsqywpv4p65kdlisy5z57zba34h70djcdh3ch5rmmsxz75c0s";
+      name = "akonadi-notes-16.08.3.tar.xz";
     };
   };
   akonadi-search = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/akonadi-search-16.08.2.tar.xz";
-      sha256 = "063y170nfdi279pbh9zdyhrga2hf0xsb20bn2p210vhmwhi7l51r";
-      name = "akonadi-search-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/akonadi-search-16.08.3.tar.xz";
+      sha256 = "1whj5vzg33nlh756n5jcw2fj6yqf7wmq4lpvsj8k7hs9gnw7vqzd";
+      name = "akonadi-search-16.08.3.tar.xz";
     };
   };
   analitza = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/analitza-16.08.2.tar.xz";
-      sha256 = "1rh58dfpnxyahpqz49p935pa01mxci9bbqddayv1807my2i5kz2h";
-      name = "analitza-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/analitza-16.08.3.tar.xz";
+      sha256 = "0q9336z6468qsw1rqlifagwppwanrnpr23srqqgifwi4wh25ky7q";
+      name = "analitza-16.08.3.tar.xz";
     };
   };
   ark = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ark-16.08.2.tar.xz";
-      sha256 = "043nl64g6374diczkrq7prid4fr8ll625df2nhqnaz79fnh1ysv8";
-      name = "ark-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ark-16.08.3.tar.xz";
+      sha256 = "021cjgw25zryjwmbslbnm5vg5ddgl5knxvqldrwjjhkqw2pzc4y7";
+      name = "ark-16.08.3.tar.xz";
     };
   };
   artikulate = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/artikulate-16.08.2.tar.xz";
-      sha256 = "1pcpwqpd7xk796bc5gyydqqrvqm592jhyh8swvlsdqadczlqnn9h";
-      name = "artikulate-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/artikulate-16.08.3.tar.xz";
+      sha256 = "0g5ya2cyjpnrzsccdqja1z6x5hh49a9r9m6c8408hv8bssigyvd1";
+      name = "artikulate-16.08.3.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/audiocd-kio-16.08.2.tar.xz";
-      sha256 = "0m85j4lrdas47l501f20i44q7w7qwxvpdy754zp4nf5wzm7nvjdv";
-      name = "audiocd-kio-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/audiocd-kio-16.08.3.tar.xz";
+      sha256 = "1d7qxp6v1g9rpjfh457hzi7h67d9550wa3fm4d4xja227zqqx63q";
+      name = "audiocd-kio-16.08.3.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/baloo-widgets-16.08.2.tar.xz";
-      sha256 = "1r784qd1j3y1ff6y494m8qyfdjsz626agwdj05h6igngvw1ywff2";
-      name = "baloo-widgets-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/baloo-widgets-16.08.3.tar.xz";
+      sha256 = "04zm0jfpvnq821kcjylac7g0zlwldkvxadmrvj9qy28vh4k8wi3m";
+      name = "baloo-widgets-16.08.3.tar.xz";
     };
   };
   blinken = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/blinken-16.08.2.tar.xz";
-      sha256 = "0nqkw6abnzbx80d25ba0b6bix1ngr3wfrxlfjqdk4gmb1m34dkcm";
-      name = "blinken-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/blinken-16.08.3.tar.xz";
+      sha256 = "0r71s877dhf3ib3hwhfl3k3ldz671dw6ym3jjnavp2pl6h0wc6hv";
+      name = "blinken-16.08.3.tar.xz";
     };
   };
   bomber = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/bomber-16.08.2.tar.xz";
-      sha256 = "1zcqxkfy57lw03v6fpf44asbdf8q9ivn323li9ks0kwzzc2nk7f9";
-      name = "bomber-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/bomber-16.08.3.tar.xz";
+      sha256 = "1cqdv36s1y92hk9ghvm3ha67b1j7h7srv6cig6m5rvyaxpy2gw4f";
+      name = "bomber-16.08.3.tar.xz";
     };
   };
   bovo = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/bovo-16.08.2.tar.xz";
-      sha256 = "0clbhcg6bw8nrjw3nynlhcglgxasxw2b15ski25cf9cvrq3cahn7";
-      name = "bovo-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/bovo-16.08.3.tar.xz";
+      sha256 = "0z6ij7p0vckni0aa412ap8agcqrid98qif3c655m69hmw3arf6k9";
+      name = "bovo-16.08.3.tar.xz";
     };
   };
   calendarsupport = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/calendarsupport-16.08.2.tar.xz";
-      sha256 = "1h9w8mk2gwnfbm9520bfmqbzjjg1211lpvzbq8ba4jg3l99d69j6";
-      name = "calendarsupport-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/calendarsupport-16.08.3.tar.xz";
+      sha256 = "1r8v1sydragkf9gcvkc9rjlm9h7mah01ayw5pg8pjaxhbfsva8ad";
+      name = "calendarsupport-16.08.3.tar.xz";
     };
   };
   cantor = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/cantor-16.08.2.tar.xz";
-      sha256 = "1zi989fklw4qs0yj2zs0rpbaq1yfd9dax6ric376s2r85mrdfvjc";
-      name = "cantor-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/cantor-16.08.3.tar.xz";
+      sha256 = "0i2sd4vp7dvqjh41rr4wv9ij1jriyj9kn69z9i0iig389gwza0n7";
+      name = "cantor-16.08.3.tar.xz";
     };
   };
   cervisia = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/cervisia-16.08.2.tar.xz";
-      sha256 = "1pnjiww36689vzqg8aixn8q7jf9j295i18gr8ggck80ccxrrf7rd";
-      name = "cervisia-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/cervisia-16.08.3.tar.xz";
+      sha256 = "14p6j8nzdjn2s4v0h5yj8r3yl89sq93z7naq2bifg7nxalazbz27";
+      name = "cervisia-16.08.3.tar.xz";
     };
   };
   dolphin = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/dolphin-16.08.2.tar.xz";
-      sha256 = "1d6r7fi4cmdhxbrks8x0ar9s147zi4d6ap1pbxjmlxfa1v7jmmls";
-      name = "dolphin-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/dolphin-16.08.3.tar.xz";
+      sha256 = "0zqv75d06s7c59yx2w4dkr37mhafhwys4fqp44mpbf1x8yw1ijgx";
+      name = "dolphin-16.08.3.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/dolphin-plugins-16.08.2.tar.xz";
-      sha256 = "0cpcfgl77s02zi4hhsg9fnnmfrl0crk8vyacfis8j59zwcjf5n3d";
-      name = "dolphin-plugins-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/dolphin-plugins-16.08.3.tar.xz";
+      sha256 = "05rdq5zgp8px9gii4wnnf3qpwnv4h5i621q72ain0mpvapzb3q4v";
+      name = "dolphin-plugins-16.08.3.tar.xz";
     };
   };
   dragon = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/dragon-16.08.2.tar.xz";
-      sha256 = "0rv300ggjz4mclw5k406hjbg0a7jh5gkp9ycb897qaj4cfzw59x8";
-      name = "dragon-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/dragon-16.08.3.tar.xz";
+      sha256 = "0s94vnr9hz5gzgs555phwl9y9m9jw0ysimv56mh8n56f6ar9za5m";
+      name = "dragon-16.08.3.tar.xz";
     };
   };
   eventviews = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/eventviews-16.08.2.tar.xz";
-      sha256 = "1mphb53nl2y8z42m47prh9nm6s42z2xcsk3c0ssk5glyq52g3z00";
-      name = "eventviews-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/eventviews-16.08.3.tar.xz";
+      sha256 = "1qsjmym821b7v81rxb9af30idny4zw3czzkqx3370wa6hbsma9b2";
+      name = "eventviews-16.08.3.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ffmpegthumbs-16.08.2.tar.xz";
-      sha256 = "1q2gkbfy57r23k7wchlnxmcy0phw41rwz5hl7mi9hliz1dlvkhc0";
-      name = "ffmpegthumbs-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ffmpegthumbs-16.08.3.tar.xz";
+      sha256 = "0j9c65kl6gh3j5g5jvjjx3hb3s5hcyzy6hz1fswp2v9sihaf7jrc";
+      name = "ffmpegthumbs-16.08.3.tar.xz";
     };
   };
   filelight = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/filelight-16.08.2.tar.xz";
-      sha256 = "0jw6vpd6nnn9fbmfcas5g938ir7q3sk5b0x6advspci0asngnins";
-      name = "filelight-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/filelight-16.08.3.tar.xz";
+      sha256 = "07hc63cabv237nq38x8dnjqnfpicw6czliar0yc66k37vhdxvkjh";
+      name = "filelight-16.08.3.tar.xz";
     };
   };
   gpgmepp = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/gpgmepp-16.08.2.tar.xz";
-      sha256 = "0828qlhdi1i26n2xgyb01c0q77m6jlppbxv6mprryxq0ma88940a";
-      name = "gpgmepp-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/gpgmepp-16.08.3.tar.xz";
+      sha256 = "0sda2ib5ymyzsji2v7aqdgfy6mhhfs6s3wyngb2k3q8hshv4xi5z";
+      name = "gpgmepp-16.08.3.tar.xz";
     };
   };
   granatier = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/granatier-16.08.2.tar.xz";
-      sha256 = "0qx1rlgm9dznk387yv6ylvi2i97a652bi1nvr86syiwgydawb5ag";
-      name = "granatier-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/granatier-16.08.3.tar.xz";
+      sha256 = "07lhy7zbykhcnfyiymw6xhdpg8ng6xn0k3fca6afi16a0zk1hpnl";
+      name = "granatier-16.08.3.tar.xz";
     };
   };
   grantleetheme = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/grantleetheme-16.08.2.tar.xz";
-      sha256 = "0mviqfbzd8jb8ni4maydcdni034p52wm2ndms0r5f4az5mq1vs8i";
-      name = "grantleetheme-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/grantleetheme-16.08.3.tar.xz";
+      sha256 = "1s2rz8ahm0dxij8v9czb1qcasp1igr20ipb4hc34y5ds9vmwrc7i";
+      name = "grantleetheme-16.08.3.tar.xz";
     };
   };
   gwenview = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/gwenview-16.08.2.tar.xz";
-      sha256 = "0y2pk0a0wk2srfcyk401ymy2qmp413448r7larmgnw1yy0fbp8l2";
-      name = "gwenview-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/gwenview-16.08.3.tar.xz";
+      sha256 = "122nd5chwf6mcj3d7wz0jwz9wrzw1dk5c29nb7k8kbapsrhs27x3";
+      name = "gwenview-16.08.3.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/incidenceeditor-16.08.2.tar.xz";
-      sha256 = "1z25z2pc3m6lnw3hpcjrrpj0f8jfbjav4i9kz6f97cs1rrklabym";
-      name = "incidenceeditor-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/incidenceeditor-16.08.3.tar.xz";
+      sha256 = "03kfjkxmjjwb974gplqhwvjiw6cgvxziqzrn4jmk3di3nl954mxj";
+      name = "incidenceeditor-16.08.3.tar.xz";
     };
   };
   jovie = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/jovie-16.08.2.tar.xz";
-      sha256 = "1iia5ja90ypid2mm59njr2jg4hlsqz727fipa1v88c5nx31fqn9s";
-      name = "jovie-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/jovie-16.08.3.tar.xz";
+      sha256 = "1lb3qnhdc2prrbi07gwvgx0bca2w4w5zwllp547h4lgjjc69s1mv";
+      name = "jovie-16.08.3.tar.xz";
     };
   };
   juk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/juk-16.08.2.tar.xz";
-      sha256 = "0l0scc3706ap2jfyvhv0shp3l5jw5r5jma1y6ikv0r85h9sxv6lw";
-      name = "juk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/juk-16.08.3.tar.xz";
+      sha256 = "1c83nm0rr6d67666pd1fynxgsxkhlfz1y3dkfm8mvxd7hx7164x3";
+      name = "juk-16.08.3.tar.xz";
     };
   };
   kaccessible = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kaccessible-16.08.2.tar.xz";
-      sha256 = "1j7zm4qk0sfax3h85mljrh40ys0snmilj5fqbqv5cad8kna3v3gg";
-      name = "kaccessible-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kaccessible-16.08.3.tar.xz";
+      sha256 = "0p2w862dkzngmryfj46xnam50gcv516igdgs8skcj9jw19gr828q";
+      name = "kaccessible-16.08.3.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kaccounts-integration-16.08.2.tar.xz";
-      sha256 = "03k7h6lg39d6yvmz6b1i9a4cfakfncr91iw5bvy47xf4myp16dkr";
-      name = "kaccounts-integration-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kaccounts-integration-16.08.3.tar.xz";
+      sha256 = "03cf9nb2bxzx5kq0a94y1b1jj7ypidnpkcfbixdmkwfwwybrfm0w";
+      name = "kaccounts-integration-16.08.3.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kaccounts-providers-16.08.2.tar.xz";
-      sha256 = "1lz3wx78h0kpc218ngrgqnws89ar1cpra0h7dywswvh3ndnd1iiz";
-      name = "kaccounts-providers-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kaccounts-providers-16.08.3.tar.xz";
+      sha256 = "06ccw3ncliyhjwv2mv8yxmhxl161q51k740yilbgf3lz1qywn3bz";
+      name = "kaccounts-providers-16.08.3.tar.xz";
     };
   };
   kajongg = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kajongg-16.08.2.tar.xz";
-      sha256 = "08wz24z1rdqz3vkg0vwfm2w6mjl8psbs1c13x4h3ia2l456b2y73";
-      name = "kajongg-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kajongg-16.08.3.tar.xz";
+      sha256 = "0hkc50rd8yag9dlc27fp633fn1zf0g81d605d29n96kxj03shdah";
+      name = "kajongg-16.08.3.tar.xz";
     };
   };
   kalarmcal = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kalarmcal-16.08.2.tar.xz";
-      sha256 = "0h9xx2k78i0jyiqn4rcr79lcgqp7zsy980mbvv5zyddisjs5hd9x";
-      name = "kalarmcal-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kalarmcal-16.08.3.tar.xz";
+      sha256 = "06arrlsws3a3arsixd33dna2ghq4wywka3dmvgdl8g0cjrcm5c18";
+      name = "kalarmcal-16.08.3.tar.xz";
     };
   };
   kalgebra = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kalgebra-16.08.2.tar.xz";
-      sha256 = "02y4nrkf7dk8crmqdz7wg6gflm0zg3392m55zfsj6ad3vy78p1gg";
-      name = "kalgebra-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kalgebra-16.08.3.tar.xz";
+      sha256 = "0g5xqwbxmrhhxmhsi1d2sllnr9sg64pa3wrlhpwcag9l4rggl902";
+      name = "kalgebra-16.08.3.tar.xz";
     };
   };
   kalzium = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kalzium-16.08.2.tar.xz";
-      sha256 = "0jl77cr107gykfkdkxgnknlg1rhb9w6llwhva6863v57n6gq1hgh";
-      name = "kalzium-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kalzium-16.08.3.tar.xz";
+      sha256 = "1ywhn0rmqyl9cvzg4jybhl4bvllgbaj2j0cm2pd93ssnp2ispvnp";
+      name = "kalzium-16.08.3.tar.xz";
     };
   };
   kamera = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kamera-16.08.2.tar.xz";
-      sha256 = "1pghfxs3l20iv92dl39qh9rvdgqcrzmlrwjbmdjs8rdyb4cm0ivc";
-      name = "kamera-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kamera-16.08.3.tar.xz";
+      sha256 = "0lx0yqj0xd5878pb3nqfj0ibs3m78s1c3hx2hayny8i00nq2vm33";
+      name = "kamera-16.08.3.tar.xz";
     };
   };
   kanagram = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kanagram-16.08.2.tar.xz";
-      sha256 = "0q4v7g0a746qj62vjy09z5d50b6p6x3dfzciracz3jngsbngkkh6";
-      name = "kanagram-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kanagram-16.08.3.tar.xz";
+      sha256 = "0bci8h83jww94yqv1i6xxznhi2r755fs29qxb85wmgcnff0bfmlj";
+      name = "kanagram-16.08.3.tar.xz";
     };
   };
   kapman = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kapman-16.08.2.tar.xz";
-      sha256 = "0rfbn8p2fbgb3w9w7kn6s7q8yk6024sqc5l1f2k1b79g4f3mng82";
-      name = "kapman-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kapman-16.08.3.tar.xz";
+      sha256 = "0fb6czdgpm19hgf3dpvj1hj7hh1zq226i00hi4qdakfwxpngxrav";
+      name = "kapman-16.08.3.tar.xz";
     };
   };
   kapptemplate = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kapptemplate-16.08.2.tar.xz";
-      sha256 = "1anjn061cbssbdvv9mvbafjwpxck9lxvxrmbjj1hq4z47z2hdh4h";
-      name = "kapptemplate-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kapptemplate-16.08.3.tar.xz";
+      sha256 = "1f3zy1ffhhd3gn9pfmjf2igcka1xlik4vwmpxgb56gq5kw7y8glj";
+      name = "kapptemplate-16.08.3.tar.xz";
     };
   };
   kate = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kate-16.08.2.tar.xz";
-      sha256 = "0ch23k1n3csk2pc8xmsbp262ya3vng3n5lc3hcr2g03jkrjab214";
-      name = "kate-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kate-16.08.3.tar.xz";
+      sha256 = "0xsfak6bb7nzik6dk840xv37ys4pz58908zx76z7i4vl6yqyyjxy";
+      name = "kate-16.08.3.tar.xz";
     };
   };
   katomic = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/katomic-16.08.2.tar.xz";
-      sha256 = "07njyf7lnysvy2h6jql0z28yl1h6j3njrqnlxz4mf83ds09d73w6";
-      name = "katomic-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/katomic-16.08.3.tar.xz";
+      sha256 = "17q5gwd40vxamwbdrayfhayh2qbrm4i2y9hawx63dqdvc20ijj0z";
+      name = "katomic-16.08.3.tar.xz";
     };
   };
   kblackbox = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kblackbox-16.08.2.tar.xz";
-      sha256 = "13spiwy2sjcfiz7hjg2jrx5aflnmccg3d5ki37bk72vcwg21i30y";
-      name = "kblackbox-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kblackbox-16.08.3.tar.xz";
+      sha256 = "0vpyclqzxafjnvlkkvg9czimqr9l610vnhlw11ia032haffq4qrf";
+      name = "kblackbox-16.08.3.tar.xz";
     };
   };
   kblocks = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kblocks-16.08.2.tar.xz";
-      sha256 = "0ck0b8jxxcpz84sailh4i9c80dqqrw95fy8jgknwwb85w1a82r5v";
-      name = "kblocks-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kblocks-16.08.3.tar.xz";
+      sha256 = "1bvhs8bmz7wsc4nz4bxns7i50b2r09kbwrqfn685c39l2zv60gp0";
+      name = "kblocks-16.08.3.tar.xz";
     };
   };
   kblog = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kblog-16.08.2.tar.xz";
-      sha256 = "1n9camf91p4igbn54j3n8jgqv9154y54fvyn0dlajmwf3ir8lyk9";
-      name = "kblog-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kblog-16.08.3.tar.xz";
+      sha256 = "19mh29xirx2rb6db5wxjd6am8wjx5mz0s0qszysrm7s9njsp2sqi";
+      name = "kblog-16.08.3.tar.xz";
     };
   };
   kbounce = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kbounce-16.08.2.tar.xz";
-      sha256 = "0mka3s4vx1gbzavhdbhy24jfginkl8v6ab9za47cfyiwnirscry7";
-      name = "kbounce-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kbounce-16.08.3.tar.xz";
+      sha256 = "0f2m8x2mi89y15hvlk9xzd2prgv4fwhal02avjz0b6swggrs8shg";
+      name = "kbounce-16.08.3.tar.xz";
     };
   };
   kbreakout = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kbreakout-16.08.2.tar.xz";
-      sha256 = "0kyxd112yfdp14d73s3dbg393r11gmb7bc0ibb4a5ab7ki3vvp5h";
-      name = "kbreakout-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kbreakout-16.08.3.tar.xz";
+      sha256 = "1rbyracpvvi4l9hn09k1w67cjkcnnnaqwr3maqj77mzh8wbsj1d3";
+      name = "kbreakout-16.08.3.tar.xz";
     };
   };
   kbruch = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kbruch-16.08.2.tar.xz";
-      sha256 = "0m4zk03gxim4bxxzy391jkspjslf4i3gk23h7jpzwvp2yppibzxk";
-      name = "kbruch-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kbruch-16.08.3.tar.xz";
+      sha256 = "14yvildw0aji3lrb2xfafncqkwls3jjfvcbj1hi15gp3xxxr6s4z";
+      name = "kbruch-16.08.3.tar.xz";
     };
   };
   kcachegrind = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcachegrind-16.08.2.tar.xz";
-      sha256 = "0hflqnx4cbqjx61cmxh4y2xkxzqxfw52m7snwhzyd9nlc1f842f4";
-      name = "kcachegrind-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcachegrind-16.08.3.tar.xz";
+      sha256 = "1rjipi3x2yl9yplyksw66hrnrnscld0fsb8zsmf692x7gprb9wjd";
+      name = "kcachegrind-16.08.3.tar.xz";
     };
   };
   kcalc = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcalc-16.08.2.tar.xz";
-      sha256 = "19zxdikqw922q4nc5nfm63pcaq3dg2d6bvcgxw7nd8r1jbn94acm";
-      name = "kcalc-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcalc-16.08.3.tar.xz";
+      sha256 = "05ky1kvfk6n2qhqdwg9mlm0q5096776p8gvkh2nhzlajr4klzqdz";
+      name = "kcalc-16.08.3.tar.xz";
     };
   };
   kcalcore = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcalcore-16.08.2.tar.xz";
-      sha256 = "1r0r0mk7yzi8h6mn81aaldcfa4vgxsz17sj5dm5m2p0mr42jxip3";
-      name = "kcalcore-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcalcore-16.08.3.tar.xz";
+      sha256 = "024n78zj10wlr2a50gh3fshlsb1maqbix5f4i66f26j3z2d2z7gc";
+      name = "kcalcore-16.08.3.tar.xz";
     };
   };
   kcalutils = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcalutils-16.08.2.tar.xz";
-      sha256 = "0achb65qs07b17qhdvfhl7w2qjfls00bycmg8jl789lz0jpdsgg7";
-      name = "kcalutils-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcalutils-16.08.3.tar.xz";
+      sha256 = "1wyq6hx1hilpk480h4c9j1hgj41s21nwcmm9b178143173p2pp5z";
+      name = "kcalutils-16.08.3.tar.xz";
     };
   };
   kcharselect = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcharselect-16.08.2.tar.xz";
-      sha256 = "1r50jpyl8a79qgz3gb1apzwrgkx5h7s9m645smi1y5af7qh6dkvy";
-      name = "kcharselect-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcharselect-16.08.3.tar.xz";
+      sha256 = "0wjwpqjck9k27xq1avz3l9ndi28kmcb05zvvf17jhsq9zmqr2lj8";
+      name = "kcharselect-16.08.3.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcolorchooser-16.08.2.tar.xz";
-      sha256 = "1sms0wms94lrykpsj45y8g34dnkkibszahv5303zbzg1ndak4a5i";
-      name = "kcolorchooser-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcolorchooser-16.08.3.tar.xz";
+      sha256 = "0dk0f2xq4s85n0v3hfhiy0b3pkjvq4wz7pwc6h91kg50mm0mgjy0";
+      name = "kcolorchooser-16.08.3.tar.xz";
     };
   };
   kcontacts = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcontacts-16.08.2.tar.xz";
-      sha256 = "0y8i5302jndpwms0wksf71yqxvz67x8wbwfkjjmlr3n6g477cvf3";
-      name = "kcontacts-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcontacts-16.08.3.tar.xz";
+      sha256 = "01hip3p0f6br42lx89zcxmvrsqfclp0v8j7nzvrrzbdnn9x58b6w";
+      name = "kcontacts-16.08.3.tar.xz";
     };
   };
   kcron = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kcron-16.08.2.tar.xz";
-      sha256 = "05v5lwcdys0r715x21ddzgl1f3m1vqw8jmyb7igcb4m14iixvfwk";
-      name = "kcron-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kcron-16.08.3.tar.xz";
+      sha256 = "16dbfil36b0kfdga118gbd1j6x7xd1x3hcc0ikhgysz8wzliaqs2";
+      name = "kcron-16.08.3.tar.xz";
     };
   };
   kde-baseapps = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-baseapps-16.08.2.tar.xz";
-      sha256 = "1p7h1jygqiwdgwi1g5pr7rq0219i6qq6mrg0c0shcfvvi926dg10";
-      name = "kde-baseapps-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-baseapps-16.08.3.tar.xz";
+      sha256 = "18a2r2g5cz4s923p3369aam4qr00gsngk6nn4lk3k5a4qqavpsa7";
+      name = "kde-baseapps-16.08.3.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdebugsettings-16.08.2.tar.xz";
-      sha256 = "0aixcx4fcnrhz7g9dwl65khn2d5a667jchsxjnlwwrxhff2djy3z";
-      name = "kdebugsettings-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdebugsettings-16.08.3.tar.xz";
+      sha256 = "0jc4kciaq69wiankz5krfsj4lf0r88msnqcr10k1byjm50b4qnpb";
+      name = "kdebugsettings-16.08.3.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-dev-scripts-16.08.2.tar.xz";
-      sha256 = "1iis5zlfz0ylycpz1i9s99grhp6pzskwv9hmsr620mj2fhcy3nwv";
-      name = "kde-dev-scripts-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-dev-scripts-16.08.3.tar.xz";
+      sha256 = "1g3c1wlv4rr9hxx1f6xiryswqprq1wq4lrlwx3gw3dmnpxwbnzld";
+      name = "kde-dev-scripts-16.08.3.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-dev-utils-16.08.2.tar.xz";
-      sha256 = "1sm540r4nfr8azw9bvsmjbqy709039sk0z7rv3d5mh3d6f363my1";
-      name = "kde-dev-utils-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-dev-utils-16.08.3.tar.xz";
+      sha256 = "1zzph1la4hgjqaryhm4dggsyv4gxwd0zgg5sw23v9qvp0z0hhzqf";
+      name = "kde-dev-utils-16.08.3.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdeedu-data-16.08.2.tar.xz";
-      sha256 = "1m8831nr9f97fz9vxca4bcwwvv5nicd4y74sgp6xm3v41xqwda6b";
-      name = "kdeedu-data-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdeedu-data-16.08.3.tar.xz";
+      sha256 = "1c7svm52j05xxha4kb5zi81z5rgbj08cahpqwr8g7dszp5m8xals";
+      name = "kdeedu-data-16.08.3.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdegraphics-mobipocket-16.08.2.tar.xz";
-      sha256 = "0y19q7r4pbfkqf0mb80h9rqzc13q9csllb9b8ca536bcjh41r6yy";
-      name = "kdegraphics-mobipocket-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdegraphics-mobipocket-16.08.3.tar.xz";
+      sha256 = "0rbinw4r0bcxmkai2hb2p8zys654jybwgxigj4337s991l5zlrvd";
+      name = "kdegraphics-mobipocket-16.08.3.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdegraphics-thumbnailers-16.08.2.tar.xz";
-      sha256 = "155nfj6apbvrs2p69yj0ic0ybp59air0a3wdwz5sw84y47dslnaz";
-      name = "kdegraphics-thumbnailers-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdegraphics-thumbnailers-16.08.3.tar.xz";
+      sha256 = "1ygyhv20pyzfagkf25f6wshcvhyhamxxnrw075m11dg0hg3qlh9z";
+      name = "kdegraphics-thumbnailers-16.08.3.tar.xz";
     };
   };
   kde-l10n-ar = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ar-16.08.2.tar.xz";
-      sha256 = "0aaxwb4sr2bq5cmcr0j7n7dbvih52d5gwbcx17ksip0fp7y0cgnr";
-      name = "kde-l10n-ar-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ar-16.08.3.tar.xz";
+      sha256 = "1ka2vq86g112gvfd4j2jl8dm8hvxjrn5cd2ddcagp3fg2rxm2si7";
+      name = "kde-l10n-ar-16.08.3.tar.xz";
     };
   };
   kde-l10n-ast = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ast-16.08.2.tar.xz";
-      sha256 = "1s55wrb2ll4fh0f648yybg6mxgsvikanwplw88kk254gxailbvi4";
-      name = "kde-l10n-ast-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ast-16.08.3.tar.xz";
+      sha256 = "02h7laxf4fsanb4scqgfrw815sj3dhvz4n17cdj8nvg4x7pydkys";
+      name = "kde-l10n-ast-16.08.3.tar.xz";
     };
   };
   kde-l10n-bg = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-bg-16.08.2.tar.xz";
-      sha256 = "15slc3an490xcbkwhfkysrzx3xg0h1mrwzp4bxsrsvqcjw4nlrdy";
-      name = "kde-l10n-bg-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-bg-16.08.3.tar.xz";
+      sha256 = "0crhf9i43l8p0ds9v3k8ghgxrjc4c8gxwrs7afm6lmqh3lb3miz2";
+      name = "kde-l10n-bg-16.08.3.tar.xz";
     };
   };
   kde-l10n-bs = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-bs-16.08.2.tar.xz";
-      sha256 = "1117i784lwi9ci1ryd46x01pjraw30lma0z4kcg987xpj6ww22ha";
-      name = "kde-l10n-bs-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-bs-16.08.3.tar.xz";
+      sha256 = "1ny1pcdl0xbm40c2jlzgvlkcmy1p2l9p14n827zipbj67by8dlh0";
+      name = "kde-l10n-bs-16.08.3.tar.xz";
     };
   };
   kde-l10n-ca = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ca-16.08.2.tar.xz";
-      sha256 = "07f6h2prkm7iq3bwvn5p9y32xzis3p21sgxpg1x6663w3603w2pa";
-      name = "kde-l10n-ca-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ca-16.08.3.tar.xz";
+      sha256 = "044l2z3n5vn4zbj7nby22f7pg5qcv16yzbgikck6jfdahn56c0d0";
+      name = "kde-l10n-ca-16.08.3.tar.xz";
     };
   };
   kde-l10n-ca_valencia = {
-    version = "ca_valencia-16.08.2";
+    version = "ca_valencia-16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ca@valencia-16.08.2.tar.xz";
-      sha256 = "05fw1dj1rfsi1j8mzvjvqwvdv7zkjcj4y0fb9wm9wzcqlsl742wv";
-      name = "kde-l10n-ca_valencia-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ca@valencia-16.08.3.tar.xz";
+      sha256 = "1agmp003bdkhc8jx5124cs8yw73ga6b12gppaqwxl8c9cgd09yai";
+      name = "kde-l10n-ca_valencia-16.08.3.tar.xz";
     };
   };
   kde-l10n-cs = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-cs-16.08.2.tar.xz";
-      sha256 = "1vfn41kayimddrcg2h6zrx3sc31vq2zlv6bkpg29h6yddir6xjgk";
-      name = "kde-l10n-cs-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-cs-16.08.3.tar.xz";
+      sha256 = "0li4rnpns7wvxgrg9lxzimx7lxk2cl2w0zqk9g0c8zwqrrl64d23";
+      name = "kde-l10n-cs-16.08.3.tar.xz";
     };
   };
   kde-l10n-da = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-da-16.08.2.tar.xz";
-      sha256 = "0k8cs5m9aypgjkrvwrff4qvaanppaizryc6wncqr9jj13hr2vz1q";
-      name = "kde-l10n-da-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-da-16.08.3.tar.xz";
+      sha256 = "14cpwl8p2n0bfj2hbbm9fv1i8r20xfrp16iy9kdym5x4k80c5lzc";
+      name = "kde-l10n-da-16.08.3.tar.xz";
     };
   };
   kde-l10n-de = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-de-16.08.2.tar.xz";
-      sha256 = "01kfh8zlf7r3dlmi96nvl4gksxryd10aqrnddhwjxni29l2sqjil";
-      name = "kde-l10n-de-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-de-16.08.3.tar.xz";
+      sha256 = "09sq6sbli9gjfkwqmcqjscbakxbnn2czb4d3pyni3v0i7x4xgmgl";
+      name = "kde-l10n-de-16.08.3.tar.xz";
     };
   };
   kde-l10n-el = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-el-16.08.2.tar.xz";
-      sha256 = "1b6q3xriy9bv5537v2salz4vi4yx4hlx73aga4ic4pas8n0fn155";
-      name = "kde-l10n-el-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-el-16.08.3.tar.xz";
+      sha256 = "11vv237skajqc50dpcz0abn7xcly8a161yp56fn6zn1zdlcw4p02";
+      name = "kde-l10n-el-16.08.3.tar.xz";
     };
   };
   kde-l10n-en_GB = {
-    version = "en_GB-16.08.2";
+    version = "en_GB-16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-en_GB-16.08.2.tar.xz";
-      sha256 = "12cf5cx7kmc0wg752xpaz4jr4m3vxaahhxd0cp41p3lrb3079g2c";
-      name = "kde-l10n-en_GB-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-en_GB-16.08.3.tar.xz";
+      sha256 = "10anibggfqdp90d9jsv2n8aqk4wrgdq1pjxz60784f9bm1lq9xbx";
+      name = "kde-l10n-en_GB-16.08.3.tar.xz";
     };
   };
   kde-l10n-eo = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-eo-16.08.2.tar.xz";
-      sha256 = "07rwf3jcrs7r16hpyf4mz9fk41qi1nfm6x6qlf6xlpi7ynxgyyj0";
-      name = "kde-l10n-eo-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-eo-16.08.3.tar.xz";
+      sha256 = "15dhramx79rh6v7891fa878dikh74cx4knisrmg50ih5fgyr8rrm";
+      name = "kde-l10n-eo-16.08.3.tar.xz";
     };
   };
   kde-l10n-es = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-es-16.08.2.tar.xz";
-      sha256 = "1m366lxafwxa390nyvxwslbk653m1g6nwv9hr4mmpcnf2xxqsq2b";
-      name = "kde-l10n-es-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-es-16.08.3.tar.xz";
+      sha256 = "0zshw10drqgsdcdlzci7ghpcmww69dr5nc8i9fakg9jj4pfblkv5";
+      name = "kde-l10n-es-16.08.3.tar.xz";
     };
   };
   kde-l10n-et = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-et-16.08.2.tar.xz";
-      sha256 = "0n08x8102hlzl3xp3d306lxf47b7870wxvr95krnchbrnmb847jv";
-      name = "kde-l10n-et-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-et-16.08.3.tar.xz";
+      sha256 = "04g4wvpmxrcma6dhw6py8xbhpxs4rsls69y98ljigd7y518ss6qa";
+      name = "kde-l10n-et-16.08.3.tar.xz";
     };
   };
   kde-l10n-eu = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-eu-16.08.2.tar.xz";
-      sha256 = "0kacy7cbjd4pgzr54x9y28lk28rdbilqamg5gv2lxz3l2rqbnkpf";
-      name = "kde-l10n-eu-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-eu-16.08.3.tar.xz";
+      sha256 = "1gvgmlvc2qphy16y5m9xl0v6530909jzlvxfglamdwcchcc5rhj6";
+      name = "kde-l10n-eu-16.08.3.tar.xz";
     };
   };
   kde-l10n-fa = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-fa-16.08.2.tar.xz";
-      sha256 = "1nznmql7i2dkziyam6czyd8j0spjg276l9nwqnznrzpjnpks1dl2";
-      name = "kde-l10n-fa-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-fa-16.08.3.tar.xz";
+      sha256 = "0ph0ssqjxi6g93kzg8p888s8258zdzpyaq712zcfhjcr7zx8ld32";
+      name = "kde-l10n-fa-16.08.3.tar.xz";
     };
   };
   kde-l10n-fi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-fi-16.08.2.tar.xz";
-      sha256 = "0rxf7hcjrhmv7zrrrc9bv65dxwiw0vywwn7j92jvsw5psbb9yf1x";
-      name = "kde-l10n-fi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-fi-16.08.3.tar.xz";
+      sha256 = "0b7psgnc5mv38cx4iynacpq5q8nbvfm4fn6q9lwfj6x5h57xzd59";
+      name = "kde-l10n-fi-16.08.3.tar.xz";
     };
   };
   kde-l10n-fr = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-fr-16.08.2.tar.xz";
-      sha256 = "07b9a4vlnampg7i7nb4ykh1cp77pdf5k0h6aa0mjg1rjycpwflv3";
-      name = "kde-l10n-fr-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-fr-16.08.3.tar.xz";
+      sha256 = "0q65wjjq4j1hg4bakbms2qamqqhqlchcbmy9fqc1aghbi3b871h8";
+      name = "kde-l10n-fr-16.08.3.tar.xz";
     };
   };
   kde-l10n-ga = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ga-16.08.2.tar.xz";
-      sha256 = "08dgs9rz52mk4bl41h5k4p0cpqjw381aw3h6xw8080lj9zh0nvbn";
-      name = "kde-l10n-ga-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ga-16.08.3.tar.xz";
+      sha256 = "0drq7jxgdr01z75ybbalaxmr0r860f82i5ny1limnsqvmfh92p6b";
+      name = "kde-l10n-ga-16.08.3.tar.xz";
     };
   };
   kde-l10n-gl = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-gl-16.08.2.tar.xz";
-      sha256 = "0986i04gfa6yw3ljmlx857src7lda8cwqdkk68cbxfi371ly0spl";
-      name = "kde-l10n-gl-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-gl-16.08.3.tar.xz";
+      sha256 = "0y6vj77nkinii1bfw975lyhbjzvmd7r23pn29cz3l0p3bfd3yzkd";
+      name = "kde-l10n-gl-16.08.3.tar.xz";
     };
   };
   kde-l10n-he = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-he-16.08.2.tar.xz";
-      sha256 = "0xbbf3jpsmyq8k3d2qq3y75jq9wmf6iy46s52qbmr0pbdg288h3c";
-      name = "kde-l10n-he-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-he-16.08.3.tar.xz";
+      sha256 = "1q6q5rqvww1f29qfr3prd7fkxzvx7inf5wnzmla9kdnax7p9z3rs";
+      name = "kde-l10n-he-16.08.3.tar.xz";
     };
   };
   kde-l10n-hi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-hi-16.08.2.tar.xz";
-      sha256 = "1cfmn3qafmps51mld735synlsf8h1nfb84ji9qv64qpw2gjvpp9n";
-      name = "kde-l10n-hi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-hi-16.08.3.tar.xz";
+      sha256 = "1qnncfg7vfw4ikcm23j1l6cmycg2m168d76h1fnznx4bdyfybblq";
+      name = "kde-l10n-hi-16.08.3.tar.xz";
     };
   };
   kde-l10n-hr = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-hr-16.08.2.tar.xz";
-      sha256 = "11kfxqjavmh9bcaivm5zd82r0b3d4rz8zmc2awc1433i6wgdxrkq";
-      name = "kde-l10n-hr-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-hr-16.08.3.tar.xz";
+      sha256 = "1kzl6fycifrmb2lil9vifas0jcczsw0aqpr2r6fjlvbw7p2zc42n";
+      name = "kde-l10n-hr-16.08.3.tar.xz";
     };
   };
   kde-l10n-hu = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-hu-16.08.2.tar.xz";
-      sha256 = "0m714qii2z1bc8kv112bf9wpq078yaqgzd1m4h2apyj1rzl8sni8";
-      name = "kde-l10n-hu-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-hu-16.08.3.tar.xz";
+      sha256 = "0kj5ivz7xw0a79rcprjp4bra90s12421ppbipvgnllc2rcixgkki";
+      name = "kde-l10n-hu-16.08.3.tar.xz";
     };
   };
   kde-l10n-ia = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ia-16.08.2.tar.xz";
-      sha256 = "1r10w7dpxmgby3igh57yli6hp1paxwh1m4vkzi5f91fgh2s8qjjg";
-      name = "kde-l10n-ia-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ia-16.08.3.tar.xz";
+      sha256 = "0cmv9jwbabaynx0wa1nhn9pgib60kg7b71ilcqhxnm5lqvws88pi";
+      name = "kde-l10n-ia-16.08.3.tar.xz";
     };
   };
   kde-l10n-id = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-id-16.08.2.tar.xz";
-      sha256 = "1r26h3rlgh91f00qzmkzmd3sflsmvyxdcy92ljj1g64wh9cigh66";
-      name = "kde-l10n-id-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-id-16.08.3.tar.xz";
+      sha256 = "1zz3237l26fz7ca33l9dvq1b8kkdi4gdzqxqslkb10q36z2gsni1";
+      name = "kde-l10n-id-16.08.3.tar.xz";
     };
   };
   kde-l10n-is = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-is-16.08.2.tar.xz";
-      sha256 = "0ldxw1sl7sr7v0783cby6qp5ig2x5dq2s8w7k3fh1qa88cp1nsld";
-      name = "kde-l10n-is-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-is-16.08.3.tar.xz";
+      sha256 = "1mcwg8v08dv524ahhkv3wmnmac9pf534i45za9y0wl1kkcgp8949";
+      name = "kde-l10n-is-16.08.3.tar.xz";
     };
   };
   kde-l10n-it = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-it-16.08.2.tar.xz";
-      sha256 = "0knvilb2p9s1cr354bzwhxzmfi49g17v3clqdvlcyglghkz94aam";
-      name = "kde-l10n-it-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-it-16.08.3.tar.xz";
+      sha256 = "15k52l0mq7qclb4adwvcz4bngisbj476vlphqnjhnav9nj5cm84f";
+      name = "kde-l10n-it-16.08.3.tar.xz";
     };
   };
   kde-l10n-ja = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ja-16.08.2.tar.xz";
-      sha256 = "0x3sfprw1pvjkivva05cg9nbzml2g4vzidvjq37vp7nkyfdxldcp";
-      name = "kde-l10n-ja-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ja-16.08.3.tar.xz";
+      sha256 = "0p6nd7hlv6yvxi5y808wzjbidk1gpa2fj50i66lxzq3xl7rajli3";
+      name = "kde-l10n-ja-16.08.3.tar.xz";
     };
   };
   kde-l10n-kk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-kk-16.08.2.tar.xz";
-      sha256 = "1jmqahyhxz798yqlc25lyj3x6xa426czkydbikpngb3775wy918z";
-      name = "kde-l10n-kk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-kk-16.08.3.tar.xz";
+      sha256 = "0ffnlmq2qnmcqk9h4yvl0z00x2f5yyicg1qf1jlxk9fvhbg5xpmv";
+      name = "kde-l10n-kk-16.08.3.tar.xz";
     };
   };
   kde-l10n-km = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-km-16.08.2.tar.xz";
-      sha256 = "00p7grks0cjca5r2xvmf4kxvpjqasbjcss938x9ss6wc0knq8laa";
-      name = "kde-l10n-km-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-km-16.08.3.tar.xz";
+      sha256 = "1ln9dc278sv9r99psy27m1qhbyaw6dzg3kwr11pbp517253ggj7j";
+      name = "kde-l10n-km-16.08.3.tar.xz";
     };
   };
   kde-l10n-ko = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ko-16.08.2.tar.xz";
-      sha256 = "0w14n8vzvmwiliqnakg4s76cka1qp0j0azc632aaiy6d17g0yw2k";
-      name = "kde-l10n-ko-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ko-16.08.3.tar.xz";
+      sha256 = "07lbblm4aqj7jp25clz7sil9ficrbvwpd9pvpfrz530q8y74hsjf";
+      name = "kde-l10n-ko-16.08.3.tar.xz";
     };
   };
   kde-l10n-lt = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-lt-16.08.2.tar.xz";
-      sha256 = "1yj119r7p9bjk405ml5383y5jqrhaj9v4ksjiyhjs8l5zx0pjb3b";
-      name = "kde-l10n-lt-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-lt-16.08.3.tar.xz";
+      sha256 = "1cssd4z8dxlld61kakb6vnb5hksswl1dkr1bsxv5q622hjrp037c";
+      name = "kde-l10n-lt-16.08.3.tar.xz";
     };
   };
   kde-l10n-lv = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-lv-16.08.2.tar.xz";
-      sha256 = "0g173n4nqiw7mk6phys4dlis6dfd9iw0kpv4hhvz4b54i67wamvw";
-      name = "kde-l10n-lv-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-lv-16.08.3.tar.xz";
+      sha256 = "0wnrcfgm5l3ifnywz67k186g5vh0648dhmymfcz6fmqf3ipfl4h4";
+      name = "kde-l10n-lv-16.08.3.tar.xz";
     };
   };
   kde-l10n-mr = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-mr-16.08.2.tar.xz";
-      sha256 = "1696gqib17f250p5y0vfjxcx8w4wx1lhi8nqy9bbjj6acmahishj";
-      name = "kde-l10n-mr-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-mr-16.08.3.tar.xz";
+      sha256 = "0kkwpn12z1f8rs91yqh8x155nbrkwgj1z5fx4kcs1nc7xyvfpbff";
+      name = "kde-l10n-mr-16.08.3.tar.xz";
     };
   };
   kde-l10n-nb = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-nb-16.08.2.tar.xz";
-      sha256 = "0z2v14m329r8687qpvf0qxnbvpp48mvl1yri16203bya8q44764j";
-      name = "kde-l10n-nb-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-nb-16.08.3.tar.xz";
+      sha256 = "0070dgr1apn345a8bwgbxiz2a0andmfx54vd5pv3hgj6n9jrmq07";
+      name = "kde-l10n-nb-16.08.3.tar.xz";
     };
   };
   kde-l10n-nds = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-nds-16.08.2.tar.xz";
-      sha256 = "0d7nzwll2hqlb3ca3zdwr9x4rnhvv3fgxammzac07gib1aq27lap";
-      name = "kde-l10n-nds-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-nds-16.08.3.tar.xz";
+      sha256 = "103wfwl18fmz8h184c3qcwfyh784pfzsd2dgd000xs28pcc5kc22";
+      name = "kde-l10n-nds-16.08.3.tar.xz";
     };
   };
   kde-l10n-nl = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-nl-16.08.2.tar.xz";
-      sha256 = "0hq7gqg6nqb06kg8pgjf36w6lx6kv0z4v0lz4wac47v10jipcix4";
-      name = "kde-l10n-nl-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-nl-16.08.3.tar.xz";
+      sha256 = "1zjnzcpivcs26qp5h153jd1qr98dnr1f8347cb9iz79q41zjn21z";
+      name = "kde-l10n-nl-16.08.3.tar.xz";
     };
   };
   kde-l10n-nn = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-nn-16.08.2.tar.xz";
-      sha256 = "02935kj4gw93lyjik6vqk40rnpblib0pq1dl0im2mavfym2nacjj";
-      name = "kde-l10n-nn-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-nn-16.08.3.tar.xz";
+      sha256 = "1lm701iml2sfzp2dz5nlh6kflp3lfbcsdlipk9wwsqnjs3zr436y";
+      name = "kde-l10n-nn-16.08.3.tar.xz";
     };
   };
   kde-l10n-pa = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-pa-16.08.2.tar.xz";
-      sha256 = "08qq6lkr9jrsl12slqfhp83vkamr5nv9x7hr91g8xgg1s9i3aj3z";
-      name = "kde-l10n-pa-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-pa-16.08.3.tar.xz";
+      sha256 = "0j6dyfg8vw1dj226ngxd4yb2qfnj4g7c36cfmmmlfr9d8ds8xw0p";
+      name = "kde-l10n-pa-16.08.3.tar.xz";
     };
   };
   kde-l10n-pl = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-pl-16.08.2.tar.xz";
-      sha256 = "0ylsc89nsmbjm4c5gbnh5qczmr7bal7037bm5nsmrh7aqkwg1s1x";
-      name = "kde-l10n-pl-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-pl-16.08.3.tar.xz";
+      sha256 = "0nr7vxw4d0z8g51zls46r3kbm0dfbry09cpmahdpk6zlgcvlg5zz";
+      name = "kde-l10n-pl-16.08.3.tar.xz";
     };
   };
   kde-l10n-pt = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-pt-16.08.2.tar.xz";
-      sha256 = "0cbaf2vnr56qa0qfhr4cgdmbq3hbck9wfcx5a7bvvaglck95f4gq";
-      name = "kde-l10n-pt-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-pt-16.08.3.tar.xz";
+      sha256 = "0il1gwr9jl8z2lp9j7zb18x7kbzcv6p37kbww5l6xr3gc744fiaf";
+      name = "kde-l10n-pt-16.08.3.tar.xz";
     };
   };
   kde-l10n-pt_BR = {
-    version = "pt_BR-16.08.2";
+    version = "pt_BR-16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-pt_BR-16.08.2.tar.xz";
-      sha256 = "048ssv4bhx8bn2q8nsh5n0m1nl64qadndwrh3hx3avd7jjnj7l4s";
-      name = "kde-l10n-pt_BR-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-pt_BR-16.08.3.tar.xz";
+      sha256 = "0b5m5p19n6a9mclvhh5p2s6k0vjwspnal223ddc0xk34060f4ch7";
+      name = "kde-l10n-pt_BR-16.08.3.tar.xz";
     };
   };
   kde-l10n-ro = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ro-16.08.2.tar.xz";
-      sha256 = "05pi6v5hp3yki0hiy19gggz1mpk7ykjz6f94k6cv63vinvai6gpw";
-      name = "kde-l10n-ro-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ro-16.08.3.tar.xz";
+      sha256 = "08nanwr2s37215kkik8issn9va65dxlam55lfabybvybw6b0s7x5";
+      name = "kde-l10n-ro-16.08.3.tar.xz";
     };
   };
   kde-l10n-ru = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ru-16.08.2.tar.xz";
-      sha256 = "18kk3iyn1dyir43dxlrs0jcdin001h0qfzm9cszxlz52yx5vn4ba";
-      name = "kde-l10n-ru-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ru-16.08.3.tar.xz";
+      sha256 = "1xbssbm3za3y0fh02j62s94vkz1nfdl37g458h1qagyawm04vwdq";
+      name = "kde-l10n-ru-16.08.3.tar.xz";
     };
   };
   kde-l10n-sk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-sk-16.08.2.tar.xz";
-      sha256 = "0gxia3j689a315jww9cfw802vhz226zd3ci6i45ffrj5sdpm0bcs";
-      name = "kde-l10n-sk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-sk-16.08.3.tar.xz";
+      sha256 = "0ixqh1xj3nqwq7nsxhk4c7d5w8n77plld4ap4brd4r188pfswvdr";
+      name = "kde-l10n-sk-16.08.3.tar.xz";
     };
   };
   kde-l10n-sl = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-sl-16.08.2.tar.xz";
-      sha256 = "1d6gxc2jcnjzjrp6aw63l86wsqkdg4qw3zz5pc0j1qc5ihaak6pm";
-      name = "kde-l10n-sl-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-sl-16.08.3.tar.xz";
+      sha256 = "0d4n5sp82jfap0cq167ybqsvyp06vla8y3clma25cyyksk9r355w";
+      name = "kde-l10n-sl-16.08.3.tar.xz";
     };
   };
   kde-l10n-sr = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-sr-16.08.2.tar.xz";
-      sha256 = "0mixdfpvryg1ch917nxc469m7fzgy5dkbxadc55kzgy9k18vry30";
-      name = "kde-l10n-sr-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-sr-16.08.3.tar.xz";
+      sha256 = "1bb2dbkb80q2y7s9nka8x4q8cc6lqx7ddry83rp97sia1fckgn6g";
+      name = "kde-l10n-sr-16.08.3.tar.xz";
     };
   };
   kde-l10n-sv = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-sv-16.08.2.tar.xz";
-      sha256 = "10day8y3fqdf9rg24wmxa38snpkry08swcgzh2qxy2wlg7w1n2ld";
-      name = "kde-l10n-sv-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-sv-16.08.3.tar.xz";
+      sha256 = "1n7dj3alqf59b4n9ckhk35pw5qvlkbw70bw48b2mzsh6rm9l6njs";
+      name = "kde-l10n-sv-16.08.3.tar.xz";
     };
   };
   kde-l10n-tr = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-tr-16.08.2.tar.xz";
-      sha256 = "19a5cribm12pi0y84vfwmigkyvn8d4ylvx07g9df4iapjf2kgs54";
-      name = "kde-l10n-tr-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-tr-16.08.3.tar.xz";
+      sha256 = "0k1lwngg5v4wzc8imx33q68cdva4f61jqfibjrza4sf6la69vr6p";
+      name = "kde-l10n-tr-16.08.3.tar.xz";
     };
   };
   kde-l10n-ug = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-ug-16.08.2.tar.xz";
-      sha256 = "0p2ijv13wk02sm065nk328pdl2qn22sashwdzw5viy6hr67z8igv";
-      name = "kde-l10n-ug-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-ug-16.08.3.tar.xz";
+      sha256 = "1xi90k2ghgz9fh3lb1l7pbnmz17bi5mvyvg7dwwm3ni7q4k696lf";
+      name = "kde-l10n-ug-16.08.3.tar.xz";
     };
   };
   kde-l10n-uk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-uk-16.08.2.tar.xz";
-      sha256 = "0m03z8yac3mbsp78zskyiw316im7fr2197lmjl6prfz8hdvblyqm";
-      name = "kde-l10n-uk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-uk-16.08.3.tar.xz";
+      sha256 = "114snhzp2v6fp7glvwbjd97byzfisp94zr2ia5np5xcpfkpww9g7";
+      name = "kde-l10n-uk-16.08.3.tar.xz";
     };
   };
   kde-l10n-wa = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-wa-16.08.2.tar.xz";
-      sha256 = "08zv0pl9gm7xpykzvb7cf4gx0r78jrfx33281iam3496bgl9iz63";
-      name = "kde-l10n-wa-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-wa-16.08.3.tar.xz";
+      sha256 = "1qimv935j50sb7n7x4ga10x4zkasn9yddh1drs0k5i7r02sq8nzv";
+      name = "kde-l10n-wa-16.08.3.tar.xz";
     };
   };
   kde-l10n-zh_CN = {
-    version = "zh_CN-16.08.2";
+    version = "zh_CN-16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-zh_CN-16.08.2.tar.xz";
-      sha256 = "1fzkykipaqlabzmddzk694h26cw15r8vwn3f6033pbgpd47rxmh7";
-      name = "kde-l10n-zh_CN-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-zh_CN-16.08.3.tar.xz";
+      sha256 = "024y7lvjkx8djwd9qmjkj3q9ri3fbnlsxcyjr5jy5yi10ccwf9v6";
+      name = "kde-l10n-zh_CN-16.08.3.tar.xz";
     };
   };
   kde-l10n-zh_TW = {
-    version = "zh_TW-16.08.2";
+    version = "zh_TW-16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-l10n/kde-l10n-zh_TW-16.08.2.tar.xz";
-      sha256 = "0i02bbpkn802wzavyj3ilmp889v6frkbb1zp8q9wsrvdwv71zmrj";
-      name = "kde-l10n-zh_TW-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-l10n/kde-l10n-zh_TW-16.08.3.tar.xz";
+      sha256 = "1m5npa3jrsc0kn3mqkp3pagix95ialpk4fikbiq44laxn7xph5yi";
+      name = "kde-l10n-zh_TW-16.08.3.tar.xz";
     };
   };
   kdelibs = {
-    version = "4.14.25";
+    version = "4.14.26";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdelibs-4.14.25.tar.xz";
-      sha256 = "00idq3iqd72gjyqj79ci8992jlww877m3znjvvlnh8s97y4kwpds";
-      name = "kdelibs-4.14.25.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdelibs-4.14.26.tar.xz";
+      sha256 = "043asa5i30s3j1knpshhxw1a5a1alh1b5b719gdzpm1hxgn3f79r";
+      name = "kdelibs-4.14.26.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdenetwork-filesharing-16.08.2.tar.xz";
-      sha256 = "0k9c1mjdr754qgzhfmx0qrh7lf1hlp698wq6mynw31b45ngx26n9";
-      name = "kdenetwork-filesharing-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdenetwork-filesharing-16.08.3.tar.xz";
+      sha256 = "0zfswqxh0ng5w44hzfpsjhmnv7nf1jc3qfmfvmmlb0h1ynfdbqmy";
+      name = "kdenetwork-filesharing-16.08.3.tar.xz";
     };
   };
   kdenlive = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdenlive-16.08.2.tar.xz";
-      sha256 = "1lw0dayp2hryqpfw2090fzj7yqxi1y8bmpzadljqkl1glb6sd16l";
-      name = "kdenlive-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdenlive-16.08.3.tar.xz";
+      sha256 = "0s5bdb5xxjaqb7zmvm119mc7zacagglv21dd4v6sahg0mf1qvfin";
+      name = "kdenlive-16.08.3.tar.xz";
     };
   };
   kdepim = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdepim-16.08.2.tar.xz";
-      sha256 = "15w9yyyld84hp0mzlw0iv9bl3f4dk560l6mynrq5ccya90lfrnc2";
-      name = "kdepim-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdepim-16.08.3.tar.xz";
+      sha256 = "1l0rvi33i9hzr9c3nqzbr3cnz046ccf7s3v54mdmxfdk5x0ynkms";
+      name = "kdepim-16.08.3.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdepim-addons-16.08.2.tar.xz";
-      sha256 = "06plflqj1p3jhn8c2jm2vm55yhiwa7wsvndh86q39ajw5qw60mhx";
-      name = "kdepim-addons-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdepim-addons-16.08.3.tar.xz";
+      sha256 = "0ddhya9f6hbdakdna4hnbwiwvc1ar95jgxhr36hf6s37bxh7755l";
+      name = "kdepim-addons-16.08.3.tar.xz";
     };
   };
   kdepim-apps-libs = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdepim-apps-libs-16.08.2.tar.xz";
-      sha256 = "1vygdkh43b0aajxywy6sa01khx8zvsv1n3aainqcbn8jndxlkb82";
-      name = "kdepim-apps-libs-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdepim-apps-libs-16.08.3.tar.xz";
+      sha256 = "1ygdmv30pzrgv3f222nv52mvc83ags9dvwl2ma4l8frb13xb1r15";
+      name = "kdepim-apps-libs-16.08.3.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdepim-runtime-16.08.2.tar.xz";
-      sha256 = "0dg3ww5l6mq7xi4z1j7b4w2d7i425wbz1gwml0a9ajy3v0k14vqb";
-      name = "kdepim-runtime-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdepim-runtime-16.08.3.tar.xz";
+      sha256 = "1q7d2c1rjli5dl162zibzhmg2q4hxxlqjp7r78amq90vhv975kc6";
+      name = "kdepim-runtime-16.08.3.tar.xz";
     };
   };
   kde-runtime = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kde-runtime-16.08.2.tar.xz";
-      sha256 = "1q0m4nywap0qmg9fj9z2d8b7j9bvykniqq9jga3jmys5g2cjn205";
-      name = "kde-runtime-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kde-runtime-16.08.3.tar.xz";
+      sha256 = "1g5ni75byraf9268p0n74i81zb46agp9ac243m8jfzh8vdm2q5kk";
+      name = "kde-runtime-16.08.3.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdesdk-kioslaves-16.08.2.tar.xz";
-      sha256 = "11png8q0ci86if2g49nrmx63l8pxcmp789k9kkamnzsx79y6arq2";
-      name = "kdesdk-kioslaves-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdesdk-kioslaves-16.08.3.tar.xz";
+      sha256 = "12q015nm9qfcscsvqrkibj1cfh651890k982sbqqdn0dm5932lnj";
+      name = "kdesdk-kioslaves-16.08.3.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdesdk-thumbnailers-16.08.2.tar.xz";
-      sha256 = "1dmmm6l5yy64l6hqqjx4d5cycgx1wzjv81ll9jizgg8c5cknhi8l";
-      name = "kdesdk-thumbnailers-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdesdk-thumbnailers-16.08.3.tar.xz";
+      sha256 = "1dy4566pdx890n60sn5v7hms2prjh674pm6gbxg1il4i4qcpfv4z";
+      name = "kdesdk-thumbnailers-16.08.3.tar.xz";
     };
   };
   kdewebdev = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdewebdev-16.08.2.tar.xz";
-      sha256 = "0dm013da1i2z0n6svmm0yqzgn3j608ldc2w80dvgkvykh85z5ccy";
-      name = "kdewebdev-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdewebdev-16.08.3.tar.xz";
+      sha256 = "0r9qsm3idfhm7aglik7whzcwjjn572gwmlcgxy2cvpn15nqa344l";
+      name = "kdewebdev-16.08.3.tar.xz";
     };
   };
   kdf = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdf-16.08.2.tar.xz";
-      sha256 = "0lvzyxn434rqknqmzwi6ih60gvkd24i2ms0ziypkh5ihs9scbmg7";
-      name = "kdf-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdf-16.08.3.tar.xz";
+      sha256 = "1fkjmdwp5pnlvz2mac4zq93wnb6jj4ymj4448qbhxypncrh6sym3";
+      name = "kdf-16.08.3.tar.xz";
     };
   };
   kdgantt2 = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdgantt2-16.08.2.tar.xz";
-      sha256 = "1hhfrcjv6yx69ahnhc641h6sh9fp9m69jkb85aav2pydnps1p4bp";
-      name = "kdgantt2-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdgantt2-16.08.3.tar.xz";
+      sha256 = "01p3cqqhghvx42mrmxkrsm7cp23972gi86sagjw070scw71fpv0c";
+      name = "kdgantt2-16.08.3.tar.xz";
     };
   };
   kdiamond = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kdiamond-16.08.2.tar.xz";
-      sha256 = "0kaqxxm30kxvkbzgzj69zzsql903qbkczlkmxfb9x2zp2484f7jq";
-      name = "kdiamond-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kdiamond-16.08.3.tar.xz";
+      sha256 = "035m2911zbkvhydihaqbgwl7vs8z03hcsq8ph7wvnsdvd1f895ib";
+      name = "kdiamond-16.08.3.tar.xz";
     };
   };
   kfloppy = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kfloppy-16.08.2.tar.xz";
-      sha256 = "0jkbamqbdggf72k1xszaan890nhqz4qwhd8d0mbgm2nhzbs9q1cb";
-      name = "kfloppy-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kfloppy-16.08.3.tar.xz";
+      sha256 = "14y9a8nq2cdaj5r6xdqwfm6fa8w3wbx80hrps2bkxyx696hc1lkl";
+      name = "kfloppy-16.08.3.tar.xz";
     };
   };
   kfourinline = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kfourinline-16.08.2.tar.xz";
-      sha256 = "0cb2kap8bp35ijnhghp9df4kai7vizayzcax0p3wamv0zy4zfx4b";
-      name = "kfourinline-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kfourinline-16.08.3.tar.xz";
+      sha256 = "04wpswi9c7c79g4sz6cr7jrdmdfwwqr2p8kd0zs2snygcr4h3fcq";
+      name = "kfourinline-16.08.3.tar.xz";
     };
   };
   kgeography = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kgeography-16.08.2.tar.xz";
-      sha256 = "0s88gzyy0ldz10vlklnvwi7aip0vn5gnawikqn80xfw3vwb5zyki";
-      name = "kgeography-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kgeography-16.08.3.tar.xz";
+      sha256 = "09hsihvvdzbr1dz8zlwy7nyjk87pl7f714k3k3b0b0wpx9swxkq0";
+      name = "kgeography-16.08.3.tar.xz";
     };
   };
   kget = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kget-16.08.2.tar.xz";
-      sha256 = "1pna3rw76n1lg9l805ccisxirrmxw23n2az5nd95wsck77lgxnr6";
-      name = "kget-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kget-16.08.3.tar.xz";
+      sha256 = "1709if0yqp0axy88v56zrchirkcjgl8q38qf0zbfng0bbbszik61";
+      name = "kget-16.08.3.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kgoldrunner-16.08.2.tar.xz";
-      sha256 = "0r14mspzyigj4md7zzjq06sswb1y4m4232kfkwg4p7yp8xpsr56c";
-      name = "kgoldrunner-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kgoldrunner-16.08.3.tar.xz";
+      sha256 = "03g3j1zrq3513jijnl3ih61xkpxl4mqy6mjmilq5cs745bmzkad4";
+      name = "kgoldrunner-16.08.3.tar.xz";
     };
   };
   kgpg = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kgpg-16.08.2.tar.xz";
-      sha256 = "0bx4d4i4n8v58yyqcb7pz70cpikymmjz9nd69mly9g8hj8jwqnll";
-      name = "kgpg-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kgpg-16.08.3.tar.xz";
+      sha256 = "17kr13lvicv4lrl4ls4l66xh35xz60nrszwagb0qk34wcgzc090p";
+      name = "kgpg-16.08.3.tar.xz";
     };
   };
   khangman = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/khangman-16.08.2.tar.xz";
-      sha256 = "172ciifrcydyhmawzxx3k1aq564ywjlj5wqfbjgxaf7pj3pbxndk";
-      name = "khangman-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/khangman-16.08.3.tar.xz";
+      sha256 = "1ipkp003pp6z783qb7fzhky3kn4ccmlqijxysk7ccbsr9myfvdyk";
+      name = "khangman-16.08.3.tar.xz";
     };
   };
   khelpcenter = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/khelpcenter-16.08.2.tar.xz";
-      sha256 = "1iiz4w4zzf28g336hypmhf50lndwl6rj3y46wbj1mzpc99wrrxhr";
-      name = "khelpcenter-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/khelpcenter-16.08.3.tar.xz";
+      sha256 = "13vzqjaqqzi46c9gmijhbq1i3fmk3pbkkg26mn3745m2xc6j2cvi";
+      name = "khelpcenter-16.08.3.tar.xz";
     };
   };
   kholidays = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kholidays-16.08.2.tar.xz";
-      sha256 = "12fawyvy5nyiyr4zfbkwi5p0m5kgbcs4ly4f7bdq7qy7qbw6k8b6";
-      name = "kholidays-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kholidays-16.08.3.tar.xz";
+      sha256 = "0hxb2c526vw8rvfp14snvwihsqvr1l30vnzhxznl3dhm44lmvdn9";
+      name = "kholidays-16.08.3.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kidentitymanagement-16.08.2.tar.xz";
-      sha256 = "00q21hfyfyhkh7ip14q0a8rgngigm17hs5gp8r6gymvcysp3glny";
-      name = "kidentitymanagement-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kidentitymanagement-16.08.3.tar.xz";
+      sha256 = "0vv1y0mwxlb4g5a01jgi1nizw530w0fhy0kab6syxzgmnibj6vsf";
+      name = "kidentitymanagement-16.08.3.tar.xz";
     };
   };
   kig = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kig-16.08.2.tar.xz";
-      sha256 = "14p9cl7mbb04lz5l2ajbfxlqli065v09bc22nyjcsin45rxvdvmn";
-      name = "kig-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kig-16.08.3.tar.xz";
+      sha256 = "1ln2i322ara79f90rwrcv5xfa0cnkksyhj25h2xn9x7d5ig4by96";
+      name = "kig-16.08.3.tar.xz";
     };
   };
   kigo = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kigo-16.08.2.tar.xz";
-      sha256 = "13lkzhb00bmynkwrshvwl8r270zsxp6bj5ca75xy3g4vmp04gy0i";
-      name = "kigo-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kigo-16.08.3.tar.xz";
+      sha256 = "0vz7329i8pfax9nxb7xc0yws4f3mn4ms93358wvhyblbma4zaf4l";
+      name = "kigo-16.08.3.tar.xz";
     };
   };
   killbots = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/killbots-16.08.2.tar.xz";
-      sha256 = "1vrzj91ff78g6w34vb68ljp2dpckc80545n9bhk8x1pr1s3jl3ks";
-      name = "killbots-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/killbots-16.08.3.tar.xz";
+      sha256 = "08f9gvvy3sx7ibikgxzjawfzzznfig8dfmgmfczj56fys7rvh2y5";
+      name = "killbots-16.08.3.tar.xz";
     };
   };
   kimap = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kimap-16.08.2.tar.xz";
-      sha256 = "1j0bsbzp669mxizr3vaxfg3wjavg7zx3xfrjrmwabl0h04hmkn0g";
-      name = "kimap-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kimap-16.08.3.tar.xz";
+      sha256 = "03nl3q8cv92jpdgdg8pfhwzwlkqpcpz13p6p4q47vvmgglp63qnw";
+      name = "kimap-16.08.3.tar.xz";
     };
   };
   kio-extras = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kio-extras-16.08.2.tar.xz";
-      sha256 = "1j5bmnq77yg5wpha0xl2cm4n2m0frw5dvr24i4ypvvqnpb1gim7q";
-      name = "kio-extras-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kio-extras-16.08.3.tar.xz";
+      sha256 = "1rd5ks73vqf6x4rs0qjsy0ipl6lgxgwqbwmcxar5m50b5jksl4xk";
+      name = "kio-extras-16.08.3.tar.xz";
     };
   };
   kiriki = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kiriki-16.08.2.tar.xz";
-      sha256 = "03vanq33hd7hlspckfydbbiavzv7g7maswca4zzd9sinybx45r7a";
-      name = "kiriki-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kiriki-16.08.3.tar.xz";
+      sha256 = "0n37mmkq1jmdh3jlrjzmb88cnbnwzcjbp2dy6mz4f5iliv9ws54v";
+      name = "kiriki-16.08.3.tar.xz";
     };
   };
   kiten = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kiten-16.08.2.tar.xz";
-      sha256 = "0kj1abs4f1ff0spkzwn5xxabcfb0xny7dlsa7lb0fbyvyczq3jgd";
-      name = "kiten-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kiten-16.08.3.tar.xz";
+      sha256 = "0qds7c62jsgf5lyx2sjhw5xxxq7qh35ccpvpc7l004g4blwb7mna";
+      name = "kiten-16.08.3.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kjumpingcube-16.08.2.tar.xz";
-      sha256 = "1rnmwz729jain4pv0wpb8x95k6cx0bvb2wk46sjm2p80202clb0r";
-      name = "kjumpingcube-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kjumpingcube-16.08.3.tar.xz";
+      sha256 = "1lv6irlvfpbpbhk3vazv07frwz3y7084y3hirdjb2xih8gbsljrm";
+      name = "kjumpingcube-16.08.3.tar.xz";
     };
   };
   kldap = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kldap-16.08.2.tar.xz";
-      sha256 = "18myysm48c8b6lpgl76x70na0k6qw47zrmmax2yfhbi4fsi13sg4";
-      name = "kldap-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kldap-16.08.3.tar.xz";
+      sha256 = "1h4czdxw0p4lakx0j0pf2v13ny5lnc56jhhjjb9ddm44b50fg4vg";
+      name = "kldap-16.08.3.tar.xz";
     };
   };
   kleopatra = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kleopatra-16.08.2.tar.xz";
-      sha256 = "0pi2j6yrdw5nhm7kb3k5gg1qgs2dyijqv6r07xx3r260v98jz9jb";
-      name = "kleopatra-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kleopatra-16.08.3.tar.xz";
+      sha256 = "0ncr4sc6qs50n1w85gf350iq9l28665is53jzbm288151zanp4dd";
+      name = "kleopatra-16.08.3.tar.xz";
     };
   };
   klettres = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/klettres-16.08.2.tar.xz";
-      sha256 = "07jqr3n67g0rgcdnxh4bmak6335w86irdla791bpkdl1swxwmvqi";
-      name = "klettres-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/klettres-16.08.3.tar.xz";
+      sha256 = "14m1k0y1lbkqrpwnjx8020d23fmpgq0jg97hr4q8fzs4h71lpyr7";
+      name = "klettres-16.08.3.tar.xz";
     };
   };
   klickety = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/klickety-16.08.2.tar.xz";
-      sha256 = "08nk4ihr8np36kzs4g94psh9xd5d8rpbhjd047pmw5226yv0lcr5";
-      name = "klickety-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/klickety-16.08.3.tar.xz";
+      sha256 = "0izkwi0h2mc204wsmyg5hspnnc3xa8ypdzbw1rwgsd8nxv3sphbv";
+      name = "klickety-16.08.3.tar.xz";
     };
   };
   klines = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/klines-16.08.2.tar.xz";
-      sha256 = "18w4mc781ysjhr9krvvwac2c0hz7hqzks957i35d0jvs5675l1ds";
-      name = "klines-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/klines-16.08.3.tar.xz";
+      sha256 = "0p1pbljqp01g9ssih5aplsi97aszc68smkpilbazxfvwc4q3x1ag";
+      name = "klines-16.08.3.tar.xz";
     };
   };
   kmag = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmag-16.08.2.tar.xz";
-      sha256 = "0x5x2gs5cs3vhr0ss14iy4pd5rxx1ry67ic52nnj7baa3b4kqssq";
-      name = "kmag-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmag-16.08.3.tar.xz";
+      sha256 = "0ph7zf1awj47wzvp5dq80rvx0himrk6s8qhmnjvgpm0nqyfv7xh0";
+      name = "kmag-16.08.3.tar.xz";
     };
   };
   kmahjongg = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmahjongg-16.08.2.tar.xz";
-      sha256 = "03yj71cz4ca847niw26vrssd56pjjgc04fmzv7vxlx25jb73cn13";
-      name = "kmahjongg-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmahjongg-16.08.3.tar.xz";
+      sha256 = "0fxkbq1p174lppklvi5lzmgi3g7411nhi33fsmdmwyxbngrm4yih";
+      name = "kmahjongg-16.08.3.tar.xz";
     };
   };
   kmailtransport = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmailtransport-16.08.2.tar.xz";
-      sha256 = "0dggvmhp0w085pq0fwf83zzv3rhckmcnzzjznsn7fzw2lxj6ns90";
-      name = "kmailtransport-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmailtransport-16.08.3.tar.xz";
+      sha256 = "08xi04xr7mjg8m2bnp42ymvn9ynv4q8y3dnql1v4225pjzmp6bkg";
+      name = "kmailtransport-16.08.3.tar.xz";
     };
   };
   kmbox = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmbox-16.08.2.tar.xz";
-      sha256 = "1jny5qcadw1ssfcfwbhfwwn0v5n6rd1v0rj92n7vj814ni41yk62";
-      name = "kmbox-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmbox-16.08.3.tar.xz";
+      sha256 = "0iaqq4mrfj4qqaj76i7crjriyjsk3h6rf3cisygvkkfyyb69nz17";
+      name = "kmbox-16.08.3.tar.xz";
     };
   };
   kmime = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmime-16.08.2.tar.xz";
-      sha256 = "06rg1w5k53dvrhr2pcclhdlpf9784c4s7d3zyklwlc7r93bk0mch";
-      name = "kmime-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmime-16.08.3.tar.xz";
+      sha256 = "0j9nfsmfl1sw9hz3al9smxri1hr58ygmyxawlr91iyglzswxaakb";
+      name = "kmime-16.08.3.tar.xz";
     };
   };
   kmines = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmines-16.08.2.tar.xz";
-      sha256 = "02dbsrspg5x2avgdc0hrl522qzkki3hzr9k8zrbcjdh3j2rli965";
-      name = "kmines-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmines-16.08.3.tar.xz";
+      sha256 = "0rnjdds4skxj9pxajfnybki4ikq99k5myaw80qk5dc08gnrmw4fz";
+      name = "kmines-16.08.3.tar.xz";
     };
   };
   kmix = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmix-16.08.2.tar.xz";
-      sha256 = "0fgvzcvxvic72mckxj8hwwh0fs851c61p560rvp13lzwwjl1l290";
-      name = "kmix-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmix-16.08.3.tar.xz";
+      sha256 = "1p3gcll4ywwxwphygrwqrp1565va52q8nnccyxisd3h833lqfk3k";
+      name = "kmix-16.08.3.tar.xz";
     };
   };
   kmousetool = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmousetool-16.08.2.tar.xz";
-      sha256 = "13fa5r3gzngbcma8xmgr5im5kwxqcpnb260z0jmx7la67rrd4igh";
-      name = "kmousetool-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmousetool-16.08.3.tar.xz";
+      sha256 = "1iihk8jcysz49q3a5nnn0s468yca1x7chwqpvqqr694fn3wizkfg";
+      name = "kmousetool-16.08.3.tar.xz";
     };
   };
   kmouth = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmouth-16.08.2.tar.xz";
-      sha256 = "11xhzxh7rg0lzwq1wkr9a0dlsy70fy2d7nrmhi787xlgmcq1d1h8";
-      name = "kmouth-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmouth-16.08.3.tar.xz";
+      sha256 = "1km072jnp5cc3ib4ja0lxd29pspi9wyhbp8bgcph5m33kw2n3cbq";
+      name = "kmouth-16.08.3.tar.xz";
     };
   };
   kmplot = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kmplot-16.08.2.tar.xz";
-      sha256 = "1mflaypy1ncg22pchfm632ik3kj65c3g1h48zirb6a0njzma81bf";
-      name = "kmplot-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kmplot-16.08.3.tar.xz";
+      sha256 = "0lv2jfg6klm3z9mpp298g1d7vxff5hdaj332pzblvp2m51sbhrdv";
+      name = "kmplot-16.08.3.tar.xz";
     };
   };
   knavalbattle = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/knavalbattle-16.08.2.tar.xz";
-      sha256 = "1w85z4m5yfj51z4yn60w83yfm2fnx96b313j4ysqgwzn6qsvw269";
-      name = "knavalbattle-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/knavalbattle-16.08.3.tar.xz";
+      sha256 = "1kjndhwc4l4rspygaxdr8dj9s9rj8ayq1k0z7r8v5qz2355farc8";
+      name = "knavalbattle-16.08.3.tar.xz";
     };
   };
   knetwalk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/knetwalk-16.08.2.tar.xz";
-      sha256 = "1nd2ddcf1m7nbxsmqiv8b9kxsifxyczy0qkdm02fl27hjz45jsa3";
-      name = "knetwalk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/knetwalk-16.08.3.tar.xz";
+      sha256 = "18l80ffcavy9q7sj396qj4xw1yghljl24762ygd9q0kmmanw4h8y";
+      name = "knetwalk-16.08.3.tar.xz";
     };
   };
   kolf = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kolf-16.08.2.tar.xz";
-      sha256 = "1afbdms3fzbl62g76c40d2k96djf5srl4xkpa20rm0by1ksfjcbg";
-      name = "kolf-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kolf-16.08.3.tar.xz";
+      sha256 = "15gggr983pcz44q44m1yvkbyp5kwbmpyx3ijb2yxx1bvn4d5bp85";
+      name = "kolf-16.08.3.tar.xz";
     };
   };
   kollision = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kollision-16.08.2.tar.xz";
-      sha256 = "18bi7diwzql96w41s7kmrvynrwg1h8ihifw2cb8ganjlp215r216";
-      name = "kollision-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kollision-16.08.3.tar.xz";
+      sha256 = "18kvvl87ykkrhjikq53rgj53ap73x2wld6b4aryd4jrwmj5wby39";
+      name = "kollision-16.08.3.tar.xz";
     };
   };
   kolourpaint = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kolourpaint-16.08.2.tar.xz";
-      sha256 = "12rs8qgc30vma45ri7k3awigiqsk703lbl6k8dxbiir6nqdvz4n9";
-      name = "kolourpaint-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kolourpaint-16.08.3.tar.xz";
+      sha256 = "0igv18nrhwhylvm7nr4mfvyp2bpcgn6c3r8r61rrsl908qmv4byv";
+      name = "kolourpaint-16.08.3.tar.xz";
     };
   };
   kompare = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kompare-16.08.2.tar.xz";
-      sha256 = "130019r4623wkmw44s62wnn01l96bc0b0d3l0m6nzgilxq8xj7xw";
-      name = "kompare-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kompare-16.08.3.tar.xz";
+      sha256 = "1ji33dhbak38w0b9dlrv1v4kh5lyp5pm2v77v0lka71l75cvc7g7";
+      name = "kompare-16.08.3.tar.xz";
     };
   };
   konquest = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/konquest-16.08.2.tar.xz";
-      sha256 = "1m5pifwhzviz5hry0a26nvfh4j962mc7dnvl5n7yjwgnmk8m609m";
-      name = "konquest-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/konquest-16.08.3.tar.xz";
+      sha256 = "1b8fx5k6fncw82d6i8kc07qk2k4y4fwdvwlqn2pxdixp3fk1fj12";
+      name = "konquest-16.08.3.tar.xz";
     };
   };
   konsole = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/konsole-16.08.2.tar.xz";
-      sha256 = "0kjf2yj5kz70pswrpkggz1zhwvm819r1qhg16i6xg43cpsfsim85";
-      name = "konsole-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/konsole-16.08.3.tar.xz";
+      sha256 = "09s8y3w2mrifpl9pfjrzf0q5fgfcdph0s8x85y7262mikwvqfx36";
+      name = "konsole-16.08.3.tar.xz";
     };
   };
   kontactinterface = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kontactinterface-16.08.2.tar.xz";
-      sha256 = "1c8q9jywr8c3yag2vxlmkl5ri7wm7miyhgqkxavs9lyxbqqkcgnw";
-      name = "kontactinterface-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kontactinterface-16.08.3.tar.xz";
+      sha256 = "1kw04ixc6blmygi3wyyk8a3qnyd0a9d85r2jql3mzhz5gczik7b8";
+      name = "kontactinterface-16.08.3.tar.xz";
     };
   };
   kopete = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kopete-16.08.2.tar.xz";
-      sha256 = "0jxrgb36snfgqbl4q1myala63pyrvaw1jvc9pf5bbkx8xpr5pk2c";
-      name = "kopete-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kopete-16.08.3.tar.xz";
+      sha256 = "0ia43yqmb802nqjlklgpyqy5pnkp9mlr7hhic0lmgvr0jyid43pz";
+      name = "kopete-16.08.3.tar.xz";
     };
   };
   kpat = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kpat-16.08.2.tar.xz";
-      sha256 = "12mm57bpx92kbrk9f1xzvlg7knfhivgrqwa90lj6mgdsa39g27v2";
-      name = "kpat-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kpat-16.08.3.tar.xz";
+      sha256 = "1jb7a5ii8qvaqvivbd0hn2vxn9l9s83ahrx8idnlhqj1yriyhyqa";
+      name = "kpat-16.08.3.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kpimtextedit-16.08.2.tar.xz";
-      sha256 = "1ybwx73zzyknlrg7yw8yb8dkr0wwk9632s3w7g64nskm5ps51vvv";
-      name = "kpimtextedit-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kpimtextedit-16.08.3.tar.xz";
+      sha256 = "0bkf43i7wdyign63gwz2215dr66zfpy43f8pszif5jqzlnc84kba";
+      name = "kpimtextedit-16.08.3.tar.xz";
     };
   };
   kppp = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kppp-16.08.2.tar.xz";
-      sha256 = "0xp6qcdnl3dcivkx0mavzjw2shah1wl8vd5b15chnf1qn1pa00qv";
-      name = "kppp-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kppp-16.08.3.tar.xz";
+      sha256 = "04pszpig2dyvrprfkalxhfad3d9v5sl8sjb3r403wmvd701xbknh";
+      name = "kppp-16.08.3.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kqtquickcharts-16.08.2.tar.xz";
-      sha256 = "16qzqv3g7kckc5biphzzv7gmly2519mihd89118yksymp70cznh6";
-      name = "kqtquickcharts-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kqtquickcharts-16.08.3.tar.xz";
+      sha256 = "1kdd0n6a8v4paya9xw8si8c60k448mrgwz163qa3w54ylxmh2xqb";
+      name = "kqtquickcharts-16.08.3.tar.xz";
     };
   };
   krdc = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/krdc-16.08.2.tar.xz";
-      sha256 = "1jxkv7fsml1iq87y9jm04dhp7qxqyv5dnvp1yg5225xnvq2lhrzn";
-      name = "krdc-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/krdc-16.08.3.tar.xz";
+      sha256 = "00kvijidg387wp1wv8brhdbhc3daa06n2k2vn0cfyh18s815mwbs";
+      name = "krdc-16.08.3.tar.xz";
     };
   };
   kremotecontrol = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kremotecontrol-16.08.2.tar.xz";
-      sha256 = "1p5cvls132p585v5yxaw6b9fadmr1qzijh86z232amfb8iax23zg";
-      name = "kremotecontrol-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kremotecontrol-16.08.3.tar.xz";
+      sha256 = "0h2cjc10s876clsap93blmgbv75vxkjlpkns7n14420mz45j7aga";
+      name = "kremotecontrol-16.08.3.tar.xz";
     };
   };
   kreversi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kreversi-16.08.2.tar.xz";
-      sha256 = "10nn66422vr5sav7yf5z1vq84v7kl94f4zv2w4ywrgbaknwkhyf7";
-      name = "kreversi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kreversi-16.08.3.tar.xz";
+      sha256 = "0dpk6jnn6sqqn8xagy3dsvf6c4irir0l8pfp3xjr3s6hx3jbgqn9";
+      name = "kreversi-16.08.3.tar.xz";
     };
   };
   krfb = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/krfb-16.08.2.tar.xz";
-      sha256 = "0kz7x4mwby8v7d3wr9fpd362db9fmh0agym5rq4q8d68wvzgbyi9";
-      name = "krfb-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/krfb-16.08.3.tar.xz";
+      sha256 = "0kgm1wpxnjr79w2mqq6q5mg2ajzlim9c83030jdzqd5dr1y8gvdl";
+      name = "krfb-16.08.3.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kross-interpreters-16.08.2.tar.xz";
-      sha256 = "13jc263vj0jsqvhlcag8an5ixs3dn2q35q1p29wyy1fpd80snhcj";
-      name = "kross-interpreters-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kross-interpreters-16.08.3.tar.xz";
+      sha256 = "1629b9ihg3g5d0p5a0f7igfsmwn45jlsy7gqbdmrwzlbynrbq0jv";
+      name = "kross-interpreters-16.08.3.tar.xz";
     };
   };
   kruler = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kruler-16.08.2.tar.xz";
-      sha256 = "1cy7jx8nc9ajzpis13dvg7hpd1a76splc5yrqyhbmb7cga50098l";
-      name = "kruler-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kruler-16.08.3.tar.xz";
+      sha256 = "0awhsaysqsgnvmflrz4svd2vbnmhykb6cfn2331mphv4ycyi0zyf";
+      name = "kruler-16.08.3.tar.xz";
     };
   };
   ksaneplugin = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksaneplugin-16.08.2.tar.xz";
-      sha256 = "1glvx52gzrprywmi8n3npjfm5ixx8ibx7126n6n284jwigcr580g";
-      name = "ksaneplugin-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksaneplugin-16.08.3.tar.xz";
+      sha256 = "0hg1xw45x6xk8q893hm72skhhm4p1v1afbvdxqasaggl6l8765xh";
+      name = "ksaneplugin-16.08.3.tar.xz";
     };
   };
   kscd = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kscd-16.08.2.tar.xz";
-      sha256 = "0axjc68ag84pvdskbhwqyg40qmnil9n6m8x3z4k24cgajr83hmbq";
-      name = "kscd-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kscd-16.08.3.tar.xz";
+      sha256 = "1dyh79x5zgc20f18hysvmnfpg7f2wxjssracyihg2b8cyhzz2g70";
+      name = "kscd-16.08.3.tar.xz";
     };
   };
   kshisen = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kshisen-16.08.2.tar.xz";
-      sha256 = "1605fmsrg2pyydg303kf49hncdjcdq8m2g2xam0c96bdn44kd7cp";
-      name = "kshisen-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kshisen-16.08.3.tar.xz";
+      sha256 = "0xmjk6pij18sf3mq8hp3fmcvhqdx6l44hvk6nmp6v4y7fxw3fry4";
+      name = "kshisen-16.08.3.tar.xz";
     };
   };
   ksirk = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksirk-16.08.2.tar.xz";
-      sha256 = "196fjfyrwspzcm2hlqr09a079sr8p4gp80c4xfj1dhmfavs3cmvx";
-      name = "ksirk-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksirk-16.08.3.tar.xz";
+      sha256 = "0bwnlfa162n6a5kxzbbxwgxj7rgpi5zqaj0arqwlq075b1kyfniq";
+      name = "ksirk-16.08.3.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksnakeduel-16.08.2.tar.xz";
-      sha256 = "0nw1fsd7q9ar0922v3gkpig8smvlw0va6jh9a4v8g4pfsk5avii5";
-      name = "ksnakeduel-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksnakeduel-16.08.3.tar.xz";
+      sha256 = "1g26ip287fnlv95vmk69ji76mr8lpnjrgj855rdi64p16wxwirjp";
+      name = "ksnakeduel-16.08.3.tar.xz";
     };
   };
   kspaceduel = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kspaceduel-16.08.2.tar.xz";
-      sha256 = "1ww7cz89jkn28qpk0a3xpcv9ngh39wwzpiam64pjlnniycxw3zk8";
-      name = "kspaceduel-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kspaceduel-16.08.3.tar.xz";
+      sha256 = "0ycfw4mr25apr21ffxv0pdxbrda09k4him19hck3yjkkhgwzq7a0";
+      name = "kspaceduel-16.08.3.tar.xz";
     };
   };
   ksquares = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksquares-16.08.2.tar.xz";
-      sha256 = "04j30ld2ly6gm1va0yw2vsfrvab5kla6dlxir31375b1w85gfhil";
-      name = "ksquares-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksquares-16.08.3.tar.xz";
+      sha256 = "1x7gj4bxq2aza2cis3br2y20nbljx4n988f70wark9ywz8hydg5z";
+      name = "ksquares-16.08.3.tar.xz";
     };
   };
   kstars = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kstars-16.08.2.tar.xz";
-      sha256 = "117hk0wj649f2b158sad0jcqsrb1a8cw0blx3yz83fxw8z160j2x";
-      name = "kstars-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kstars-16.08.3.tar.xz";
+      sha256 = "1a86zqbwp9vwbf1xd7j5a90krcyn2gps38g57hi8dvblx8qlfv4m";
+      name = "kstars-16.08.3.tar.xz";
     };
   };
   ksudoku = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksudoku-16.08.2.tar.xz";
-      sha256 = "0y3w626g3ah8r3yipxsqg71gh886higlmr8ai0sc8179gcmy84zd";
-      name = "ksudoku-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksudoku-16.08.3.tar.xz";
+      sha256 = "0fjlw7krvi3z1aaiivzkbl2hya2fv2gwfahckfbs05vs0br288iy";
+      name = "ksudoku-16.08.3.tar.xz";
     };
   };
   ksystemlog = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ksystemlog-16.08.2.tar.xz";
-      sha256 = "02l7bchc767jcdpyras24k57qddq7pk4h7jaa22ns134977rw8yb";
-      name = "ksystemlog-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ksystemlog-16.08.3.tar.xz";
+      sha256 = "1c5xb9m4k5hwz5fv6hvigp12cykgcrkc95axaxhfvas0g9z226hq";
+      name = "ksystemlog-16.08.3.tar.xz";
     };
   };
   kteatime = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kteatime-16.08.2.tar.xz";
-      sha256 = "02knfjpb0p3bgdfwqjp3fqnqz4i6cqshhy14w71wviprybb40cxd";
-      name = "kteatime-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kteatime-16.08.3.tar.xz";
+      sha256 = "0af9dvwihq3dj5zps8d9ahx6zvp9ifwhiswk6v0w887vyf5nym36";
+      name = "kteatime-16.08.3.tar.xz";
     };
   };
   ktimer = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktimer-16.08.2.tar.xz";
-      sha256 = "197m6ywq2bs7kclwxsdv7w4mqfhs9ad3wgcbw6m3yvkyz03xl3p8";
-      name = "ktimer-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktimer-16.08.3.tar.xz";
+      sha256 = "0yyc6hykfz3smznskldn192zpjli3dfjkkqp3h5akwaag2fkzds9";
+      name = "ktimer-16.08.3.tar.xz";
     };
   };
   ktnef = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktnef-16.08.2.tar.xz";
-      sha256 = "0mpavsp6p2ipxf90ararnvz7qvb51fy3w7rh5giv3j9wc37awi39";
-      name = "ktnef-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktnef-16.08.3.tar.xz";
+      sha256 = "0c1zzn18gxyd6wxvwxw36jbas1hccyfyk44nxpqjfs7g1wpzzg3q";
+      name = "ktnef-16.08.3.tar.xz";
     };
   };
   ktouch = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktouch-16.08.2.tar.xz";
-      sha256 = "08zzibxcv8gh527j0qwnhjs4rsk01hrx5iqa9d4r2b508h6xcwm2";
-      name = "ktouch-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktouch-16.08.3.tar.xz";
+      sha256 = "0pjdj9idqizvnw3ld3kp27cx92s033kp9mv8wrf0f9rvzp4q8iny";
+      name = "ktouch-16.08.3.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-accounts-kcm-16.08.2.tar.xz";
-      sha256 = "1ql13gkc16a0xjs159pjkw810dph0f3c8lvjxlgzg5dnavjpkmsm";
-      name = "ktp-accounts-kcm-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-accounts-kcm-16.08.3.tar.xz";
+      sha256 = "0g3l2s3kmy4k7gkx5gvdcfvx9szr33cxj3g21qzyy0kga381gxzm";
+      name = "ktp-accounts-kcm-16.08.3.tar.xz";
     };
   };
   ktp-approver = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-approver-16.08.2.tar.xz";
-      sha256 = "1n885817as1j9s8c6ppj02hcih4v7k778q88lbxwnps32la7m6n9";
-      name = "ktp-approver-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-approver-16.08.3.tar.xz";
+      sha256 = "1k4g6vidi0xxl3gijc502lzmrnk7aqvjc0gdzy0f21avbk8j7hq2";
+      name = "ktp-approver-16.08.3.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-auth-handler-16.08.2.tar.xz";
-      sha256 = "1vfnj1id8jisxsalghr13blx8x19r376dc2v4w46jqxj1xaiwglx";
-      name = "ktp-auth-handler-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-auth-handler-16.08.3.tar.xz";
+      sha256 = "1hda8xgi60avy65x8pwh76xa4h2li2awrwjnndk45zca8ysr1rnw";
+      name = "ktp-auth-handler-16.08.3.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-call-ui-16.08.2.tar.xz";
-      sha256 = "0jk09x53cimcs24cj3ay9al0r91xjwqf5cjnj16ibbnqhxd8rym1";
-      name = "ktp-call-ui-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-call-ui-16.08.3.tar.xz";
+      sha256 = "1ywklfiqpq1826hhl00h45cslzbfqark4l7lb86lk9m0pibzj6sd";
+      name = "ktp-call-ui-16.08.3.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-common-internals-16.08.2.tar.xz";
-      sha256 = "1mw4cmrpk705dcka1v3fhvfz3q1r142yrik98jma8v4pjlm84n70";
-      name = "ktp-common-internals-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-common-internals-16.08.3.tar.xz";
+      sha256 = "07h6v78b70ri1g6a9axpldfq6h4r890nbr63nsd7fxp2gf2m4byp";
+      name = "ktp-common-internals-16.08.3.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-contact-list-16.08.2.tar.xz";
-      sha256 = "0rsljaimdqvrxfp8sq1bckzkx23xr5pq2q9mrgh0zy39abmdak25";
-      name = "ktp-contact-list-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-contact-list-16.08.3.tar.xz";
+      sha256 = "0xk822sr3aizlbh307vdxacalwil2ll4376wdc1dw1d8pdf1sbq2";
+      name = "ktp-contact-list-16.08.3.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-contact-runner-16.08.2.tar.xz";
-      sha256 = "0b3rhrvgmkwcsk9jdr6j8kg80zrwdsza8297hrzfv76bpxn60dbn";
-      name = "ktp-contact-runner-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-contact-runner-16.08.3.tar.xz";
+      sha256 = "0pzf7d6v8kd6vwn4ir3b5k3l819cpb6w68q6n3p97gsmgwj1q9vg";
+      name = "ktp-contact-runner-16.08.3.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-desktop-applets-16.08.2.tar.xz";
-      sha256 = "0d8ypp531zhb6i8w703hr02cb863z0g8sbaadrrp3x4h2dff2kcv";
-      name = "ktp-desktop-applets-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-desktop-applets-16.08.3.tar.xz";
+      sha256 = "0pdr9zm4ryr176anir4v57b1qnjb3my3lp43bjs61ggrmi0164zn";
+      name = "ktp-desktop-applets-16.08.3.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-filetransfer-handler-16.08.2.tar.xz";
-      sha256 = "0vh6h9cbamscjm22rib1dx8crr6r4a1bq5p2rrq6bq56zp78gkfb";
-      name = "ktp-filetransfer-handler-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-filetransfer-handler-16.08.3.tar.xz";
+      sha256 = "1873gy2s250micc0d85g478ashzfqfs9z5qdz2fnmn7mdsmq0l7x";
+      name = "ktp-filetransfer-handler-16.08.3.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-kded-module-16.08.2.tar.xz";
-      sha256 = "1lh1pi7xi60dsyz5g608lsfhpr5p8vqsfdc2cmyaalkcixb7s4wg";
-      name = "ktp-kded-module-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-kded-module-16.08.3.tar.xz";
+      sha256 = "0ly7apbq7amzdpmhcpa1cy2v7r73pzqv02aa8w0hv8mg9akwr0rk";
+      name = "ktp-kded-module-16.08.3.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-send-file-16.08.2.tar.xz";
-      sha256 = "0q6mnirx6k8xs6pkfwrrhgg1i75xrd9bsg2liyjrjgbgm1lwm0jz";
-      name = "ktp-send-file-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-send-file-16.08.3.tar.xz";
+      sha256 = "1ql78n63m39rr5hylkyqxh1f1w7w9sf9jkj484p5nmkni3k7i6h6";
+      name = "ktp-send-file-16.08.3.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktp-text-ui-16.08.2.tar.xz";
-      sha256 = "1wrxa65rx0vjd57qk4c7ak43vb9h8yv7r7618hnfycjr0mgr6gf5";
-      name = "ktp-text-ui-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktp-text-ui-16.08.3.tar.xz";
+      sha256 = "0p4pzcrmw2vwv1dna33ar5d3jm2lwmra9v46m2nm2wqy38q7k0b8";
+      name = "ktp-text-ui-16.08.3.tar.xz";
     };
   };
   ktuberling = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/ktuberling-16.08.2.tar.xz";
-      sha256 = "0337fvw21h62y8zlib93fyk5wbwrgkakpyd78q5mcn5sazq7nb67";
-      name = "ktuberling-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/ktuberling-16.08.3.tar.xz";
+      sha256 = "11xdh4pzcy71b697agc9biwyx8h1ana1ayahqw36cckkcrs1c4mm";
+      name = "ktuberling-16.08.3.tar.xz";
     };
   };
   kturtle = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kturtle-16.08.2.tar.xz";
-      sha256 = "1fljwnxr8vvy78mlwf58p48wv45g6k4w9xs6kzb0j3xayg389x36";
-      name = "kturtle-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kturtle-16.08.3.tar.xz";
+      sha256 = "0g0c28wdmx89cgl0bf60c4gvp31xih4anabbk2cjd7ikf7ifcv47";
+      name = "kturtle-16.08.3.tar.xz";
     };
   };
   kubrick = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kubrick-16.08.2.tar.xz";
-      sha256 = "19avy6001n7kbxnbqbxxv62qwn015z8jjslys6s81if8bh9b81bl";
-      name = "kubrick-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kubrick-16.08.3.tar.xz";
+      sha256 = "127p0c023gcv3rhgraah7qg05mjqcwk519qzym1afj0rm9w40g13";
+      name = "kubrick-16.08.3.tar.xz";
     };
   };
   kuser = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kuser-16.08.2.tar.xz";
-      sha256 = "0vlckiy3n0ghfzjkl22pk29qrl8y7hh6a9q4bfj7a8mwmkskr8qc";
-      name = "kuser-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kuser-16.08.3.tar.xz";
+      sha256 = "0yhwlcq24hyn00mfjc8qqr05gy3p2h8j1ls24jdka7h5l6kwvcpq";
+      name = "kuser-16.08.3.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kwalletmanager-16.08.2.tar.xz";
-      sha256 = "0nmriayyhxhf43kladp6bpzrrmdfgf6lbyr1ibpqp33mqrxqgiqf";
-      name = "kwalletmanager-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kwalletmanager-16.08.3.tar.xz";
+      sha256 = "0rii58dqw9dcs809zc70cb2vwgp7g2154sq55r67v3v0hcq2paq8";
+      name = "kwalletmanager-16.08.3.tar.xz";
     };
   };
   kwordquiz = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/kwordquiz-16.08.2.tar.xz";
-      sha256 = "0xlhl3n1dl1y6d1kbbcw4p60hkyjlvavrslq1h7wwjp99pmqr333";
-      name = "kwordquiz-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/kwordquiz-16.08.3.tar.xz";
+      sha256 = "13jqclk45niqi6m9wjj4hdl11ybzcs3k2hilcf2rzx88karfkvwf";
+      name = "kwordquiz-16.08.3.tar.xz";
     };
   };
   libgravatar = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libgravatar-16.08.2.tar.xz";
-      sha256 = "0nssi286sra4rggvljwvqwx5r2h0h26wmafq764vj97qqw2r3ikw";
-      name = "libgravatar-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libgravatar-16.08.3.tar.xz";
+      sha256 = "047ipm4hsv2kmsi873rciqyfnszzz4p1f0i237zadx2bxr96fikw";
+      name = "libgravatar-16.08.3.tar.xz";
     };
   };
   libkcddb = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkcddb-16.08.2.tar.xz";
-      sha256 = "0hvhl4266h1a05bvid1x7kfaxqa5fcnr4f243k5ksjp7sxcba1j2";
-      name = "libkcddb-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkcddb-16.08.3.tar.xz";
+      sha256 = "1jm0wzq1bknvfn1sqwwd95szjz6lpnyrxcnccmgscnl5rss1rsin";
+      name = "libkcddb-16.08.3.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkcompactdisc-16.08.2.tar.xz";
-      sha256 = "1vvhbqg7rzcfqadglvjrifnla6gi6aawh0ki36zshi48jhpg978w";
-      name = "libkcompactdisc-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkcompactdisc-16.08.3.tar.xz";
+      sha256 = "091jg5f8v4j8a5iam2ljycizvgncwn188lym9s757p6xap9j73f4";
+      name = "libkcompactdisc-16.08.3.tar.xz";
     };
   };
   libkdcraw = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkdcraw-16.08.2.tar.xz";
-      sha256 = "179dv05qkn2h0szzqm6l09ln491q2jz6j0fwczakh7lvlrdb2zxa";
-      name = "libkdcraw-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkdcraw-16.08.3.tar.xz";
+      sha256 = "0svfi7cdasrx1xkmyhkzh5ynj29qn7ry3ryyylayjj1p9yrlqr2s";
+      name = "libkdcraw-16.08.3.tar.xz";
     };
   };
   libkdegames = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkdegames-16.08.2.tar.xz";
-      sha256 = "1zzpdlyrhhzqis9f9q3b1b50ljcsmpccxq0bdqkjm3ahzw8rvdig";
-      name = "libkdegames-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkdegames-16.08.3.tar.xz";
+      sha256 = "0mbp69clwk6qcv79gxadjl8ka7kbhlgavp3wlpbknxldr74zrqml";
+      name = "libkdegames-16.08.3.tar.xz";
     };
   };
   libkdepim = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkdepim-16.08.2.tar.xz";
-      sha256 = "1w7bkkcpyw4b14qz7jh9kw5z2q7qdk78lac3fh448xdhf1ci6svg";
-      name = "libkdepim-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkdepim-16.08.3.tar.xz";
+      sha256 = "1id6vhv6dlzyvw141kc2sawpjdqpdfq15dbnbj8hwr2g9jslyd6r";
+      name = "libkdepim-16.08.3.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkeduvocdocument-16.08.2.tar.xz";
-      sha256 = "1f0vyblxyha6c09nkya7q4v0j24463qpxxkkghm2z1xb0fwc852x";
-      name = "libkeduvocdocument-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkeduvocdocument-16.08.3.tar.xz";
+      sha256 = "0y74gyyxxjysacr4klia7kwm7wphj82ygdxljidbmvp5bmxc8iw9";
+      name = "libkeduvocdocument-16.08.3.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkexiv2-16.08.2.tar.xz";
-      sha256 = "00phw7qax09k2aapyx1rp5w7ifn73i7w83jpz3sr24njxbg49261";
-      name = "libkexiv2-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkexiv2-16.08.3.tar.xz";
+      sha256 = "0wlh2zxh4yzn5g1dl9ffkim5v8wi888mrfnfxw2y4yrzw65bk9yi";
+      name = "libkexiv2-16.08.3.tar.xz";
     };
   };
   libkface = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkface-16.08.2.tar.xz";
-      sha256 = "10arzszgjx8zs0d2b0i74bf00bs0csikny4d9j5w5hiim4qhxza6";
-      name = "libkface-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkface-16.08.3.tar.xz";
+      sha256 = "0xln9pz4v4gihz8pg1ijmp6ifmr0b5bp5fn6mkii8cwz1x12qvg7";
+      name = "libkface-16.08.3.tar.xz";
     };
   };
   libkgeomap = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkgeomap-16.08.2.tar.xz";
-      sha256 = "1h91bdld51snajrws9g4pr7n3nlwmpnpg95xhh91fykiqlw919ig";
-      name = "libkgeomap-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkgeomap-16.08.3.tar.xz";
+      sha256 = "0rqscfd6jb1pypr8mdlc5jfn5wn4z5x553gp4nkpq37dwsgzsxm4";
+      name = "libkgeomap-16.08.3.tar.xz";
     };
   };
   libkipi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkipi-16.08.2.tar.xz";
-      sha256 = "13gkcjx3x6j5150pkbb5ijzasl4418rhlfxq70966zrsn9a7v6ad";
-      name = "libkipi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkipi-16.08.3.tar.xz";
+      sha256 = "09pfsb7498bwzz1nxrmmddi7wj8a516xknzza08ls7pd6zm1y096";
+      name = "libkipi-16.08.3.tar.xz";
     };
   };
   libkleo = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkleo-16.08.2.tar.xz";
-      sha256 = "16k8qqhrchxc8hk4l6hi94nhn8pavqm0snh357bx293f5rxvk51g";
-      name = "libkleo-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkleo-16.08.3.tar.xz";
+      sha256 = "0jhhzvpgpn77qisxw0bv1zjcfwcrc7kwdffvqdnnc8hgjmvrb5c4";
+      name = "libkleo-16.08.3.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkmahjongg-16.08.2.tar.xz";
-      sha256 = "12lnqpdpzcpljsdhj7y624g4iigam2cym7yv1czir26nfflk61ij";
-      name = "libkmahjongg-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkmahjongg-16.08.3.tar.xz";
+      sha256 = "0ymzxl37dscqn90dm90y7fxgqlrjqdx2djhqgc6nfk5g50rzlwry";
+      name = "libkmahjongg-16.08.3.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libkomparediff2-16.08.2.tar.xz";
-      sha256 = "0d08mgswjck9lfagf0wh556vy1k2k8414ps6jhikmsbff6s44i35";
-      name = "libkomparediff2-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libkomparediff2-16.08.3.tar.xz";
+      sha256 = "019ibb277nqxygmky254p95n91kza92sb26xqrqz1mi8wvaqmi75";
+      name = "libkomparediff2-16.08.3.tar.xz";
     };
   };
   libksane = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libksane-16.08.2.tar.xz";
-      sha256 = "1clk8yh3sb61xll0wpni2ccixsvxp4d0k5k8ygyb3m1glf802z5a";
-      name = "libksane-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libksane-16.08.3.tar.xz";
+      sha256 = "1wbvdffibifhdd7cdly7rf6kg25322xapnabylcyaz31r5qczq10";
+      name = "libksane-16.08.3.tar.xz";
     };
   };
   libksieve = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/libksieve-16.08.2.tar.xz";
-      sha256 = "0a0gym7y4qp83fs94y0xvm5i1qbh1vxy1wz2rw74k82cbj1yzviw";
-      name = "libksieve-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/libksieve-16.08.3.tar.xz";
+      sha256 = "0yi7x90k923v350bvsan7k40xrlz0w506j2ffw5xmr97zqnhhq47";
+      name = "libksieve-16.08.3.tar.xz";
     };
   };
   lokalize = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/lokalize-16.08.2.tar.xz";
-      sha256 = "13misqakj232y7ib89clgcc7r6byw7n2894x0ylkahj8synm1y3c";
-      name = "lokalize-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/lokalize-16.08.3.tar.xz";
+      sha256 = "0vk3rpzm0bjfh6sr1dgqpsf81rg8vvynwqm68646pfj38k54yf8m";
+      name = "lokalize-16.08.3.tar.xz";
     };
   };
   lskat = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/lskat-16.08.2.tar.xz";
-      sha256 = "1i2s10csw9k6zjw9yk03l9p5xmg2gpw86xbsxp094xcncg7yml3v";
-      name = "lskat-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/lskat-16.08.3.tar.xz";
+      sha256 = "19g2c0by67wnh8k8wg2wq45bablhzqaml04pvmy5zbf4vnvmcbyy";
+      name = "lskat-16.08.3.tar.xz";
     };
   };
   mailcommon = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/mailcommon-16.08.2.tar.xz";
-      sha256 = "1s3n834i9c33ldrrsq8vqsllnnicaginrqj7cm6lm317q0mgiiiw";
-      name = "mailcommon-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/mailcommon-16.08.3.tar.xz";
+      sha256 = "080wf6ly7wrrj8ic9nz2cs7qcj6qvmfm8nfvlwymkzn4yyshf9rv";
+      name = "mailcommon-16.08.3.tar.xz";
     };
   };
   mailimporter = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/mailimporter-16.08.2.tar.xz";
-      sha256 = "08a0b7yk02df2fhr7cazm4x3v1qg67rzk0z2f14ssp7sz835bpia";
-      name = "mailimporter-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/mailimporter-16.08.3.tar.xz";
+      sha256 = "13cpfvbyr2i3ny3k0dd02353r693cn948cjakzw9jrfb7ha0rab8";
+      name = "mailimporter-16.08.3.tar.xz";
     };
   };
   marble = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/marble-16.08.2.tar.xz";
-      sha256 = "1y8mqafji4lr8q1caipdgbrqcbivirzi8r6vw1iz3fjfbhi71c77";
-      name = "marble-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/marble-16.08.3.tar.xz";
+      sha256 = "0lxax24p3l04qcy2hmyb6c69s7cayjcq6m03nw8nbpjwlmik4b8w";
+      name = "marble-16.08.3.tar.xz";
     };
   };
   messagelib = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/messagelib-16.08.2.tar.xz";
-      sha256 = "1kmiww8051bfldxb1yx1b45k78ihvsm3z7pbmdnw06nlz8a8xycb";
-      name = "messagelib-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/messagelib-16.08.3.tar.xz";
+      sha256 = "11qk72h45adgf4vmqb6vy8far8j9yr3s3ndj415iw3s07wkinhqa";
+      name = "messagelib-16.08.3.tar.xz";
     };
   };
   minuet = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/minuet-16.08.2.tar.xz";
-      sha256 = "1cshjbzdjfs0g8lqxq6n7hnh032scrymapfc8il58rb3hir2fa0s";
-      name = "minuet-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/minuet-16.08.3.tar.xz";
+      sha256 = "0p3x1f4nsamhrdnmvpmnv9swi96823sb2sh6r0lfgyzamkkj5mhm";
+      name = "minuet-16.08.3.tar.xz";
     };
   };
   okteta = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/okteta-16.08.2.tar.xz";
-      sha256 = "0gzriksvd8f409j63hyiqrj4j739f6apf99r4ic6271y50np9fk0";
-      name = "okteta-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/okteta-16.08.3.tar.xz";
+      sha256 = "01pl32wzv46xxq3mgb0vpw35vwmmdrkc4qfsm750ay58x99wm5hq";
+      name = "okteta-16.08.3.tar.xz";
     };
   };
   okular = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/okular-16.08.2.tar.xz";
-      sha256 = "1hih12hk0jckprfphb0l67qpsrc2vgxvvvjb9wnvxqyvy29sk37k";
-      name = "okular-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/okular-16.08.3.tar.xz";
+      sha256 = "1wz4pmzi4wv5zc92lr8qrqfqmg2lymzfqhh6b33iqr39jkv504xx";
+      name = "okular-16.08.3.tar.xz";
     };
   };
   palapeli = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/palapeli-16.08.2.tar.xz";
-      sha256 = "1skx37v3vx45xdn8m3g69qw1rnkhzzmnfxv5z0yiqvc9jdxl1zrh";
-      name = "palapeli-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/palapeli-16.08.3.tar.xz";
+      sha256 = "13pcwpks5bg9bw43lb4k2is22a7mzhkwl0sclp7lb9wn8qc831ns";
+      name = "palapeli-16.08.3.tar.xz";
     };
   };
   parley = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/parley-16.08.2.tar.xz";
-      sha256 = "19m8czgzvr7rg5hcgig4sf28rngqdsx27c3p7qrmwg9xw2b3pgbr";
-      name = "parley-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/parley-16.08.3.tar.xz";
+      sha256 = "1s3h4ywc84bnhm217jcffiwb3654j8nikl0zzzi1sigr9vhc9xmz";
+      name = "parley-16.08.3.tar.xz";
     };
   };
   picmi = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/picmi-16.08.2.tar.xz";
-      sha256 = "1z90b98rf7b089kl4gcll86xlq4d49lh4nl6lngbb6vv7xgcz740";
-      name = "picmi-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/picmi-16.08.3.tar.xz";
+      sha256 = "0qywy9n1ifyc5srqx3b0xzhmsv7h54llsxv0m9yxngrbnc7jc3bw";
+      name = "picmi-16.08.3.tar.xz";
     };
   };
   pimcommon = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/pimcommon-16.08.2.tar.xz";
-      sha256 = "1gkx3qqnmckf9hy9kysgil2m6kg1h920ywj8kq0fafxhg57w6pc1";
-      name = "pimcommon-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/pimcommon-16.08.3.tar.xz";
+      sha256 = "06v8ak03rc7zmxmasqq12xi4misg73jag0vjy67a5izbqn613pry";
+      name = "pimcommon-16.08.3.tar.xz";
     };
   };
   poxml = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/poxml-16.08.2.tar.xz";
-      sha256 = "0kpimgj0mrdbpma0pm2la1686y2nac4y5zd61qlmsczk0sc0g1d5";
-      name = "poxml-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/poxml-16.08.3.tar.xz";
+      sha256 = "0zp0lrlha5npagb4d04c2ga4kpxgi96si29xncff59nvw8l5p1cf";
+      name = "poxml-16.08.3.tar.xz";
     };
   };
   print-manager = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/print-manager-16.08.2.tar.xz";
-      sha256 = "06560241d1r4ca17n62r26yxdccnkx58k4w127z1xsi12bjihf1v";
-      name = "print-manager-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/print-manager-16.08.3.tar.xz";
+      sha256 = "07bd7jyz2iwfw7vf63jkvhjk6la1gkjwz8nva3ms78b48byd96bx";
+      name = "print-manager-16.08.3.tar.xz";
     };
   };
   rocs = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/rocs-16.08.2.tar.xz";
-      sha256 = "0404sp8hf73r0mxn94j4371m2ks6gkwkm13mn8ycig2ys0w6dc6w";
-      name = "rocs-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/rocs-16.08.3.tar.xz";
+      sha256 = "1z4l75gr5ixfzyk2198asbm8i6nv03wg0srxgf62pxx5ycvmkygw";
+      name = "rocs-16.08.3.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/signon-kwallet-extension-16.08.2.tar.xz";
-      sha256 = "12vsk3fydpjwai3l4gm1irhc0157qn8hb81d96kr07zg8k3jqjhf";
-      name = "signon-kwallet-extension-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/signon-kwallet-extension-16.08.3.tar.xz";
+      sha256 = "11n1ychcl3piar7mk3lqxi70vjw6558nwzlqkjprlj8kqbcwphg0";
+      name = "signon-kwallet-extension-16.08.3.tar.xz";
     };
   };
   spectacle = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/spectacle-16.08.2.tar.xz";
-      sha256 = "1aylgyfsmg2jmgg090glns2qmy5bqsf43fwglvwmmfbly0h5i03h";
-      name = "spectacle-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/spectacle-16.08.3.tar.xz";
+      sha256 = "1ma5q9c66mbnbdv2izgfx7jpzlph3mvi9dkq89vkyr2hi3nznp4b";
+      name = "spectacle-16.08.3.tar.xz";
     };
   };
   step = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/step-16.08.2.tar.xz";
-      sha256 = "1kiyc009cf0pw6qfn3ravfbch8cvsv5iv6cas8mcszh1wil3y14h";
-      name = "step-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/step-16.08.3.tar.xz";
+      sha256 = "0lii1jydca6ksvk0qqy08acq354xwwvh5rjkj58x836fxrb39y9d";
+      name = "step-16.08.3.tar.xz";
     };
   };
   svgpart = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/svgpart-16.08.2.tar.xz";
-      sha256 = "1idfmmmg65cqga1klmd2vwp8abpafda4z1fsd4p383wfjkmwgp09";
-      name = "svgpart-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/svgpart-16.08.3.tar.xz";
+      sha256 = "0xriqcqffqdamxavby7gwjl4pxchslamci6xg0xwx7n0w9qa6vgv";
+      name = "svgpart-16.08.3.tar.xz";
     };
   };
   sweeper = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/sweeper-16.08.2.tar.xz";
-      sha256 = "0y777yz51rs9m9lrx41mrj0wmp83vz6xc353acdk8ilm8lfqc9qh";
-      name = "sweeper-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/sweeper-16.08.3.tar.xz";
+      sha256 = "01c89p54h497fk9pwj0hz86vyfqnx83iajmr3pskfsbh601xmipd";
+      name = "sweeper-16.08.3.tar.xz";
     };
   };
   syndication = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/syndication-16.08.2.tar.xz";
-      sha256 = "171swz7dqxp8c198hlprpj3lzdryvbz3603iawxh6663fa1da2lx";
-      name = "syndication-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/syndication-16.08.3.tar.xz";
+      sha256 = "0dqhrzw8xbh1zpxkj40sw72g6sfzhm0slsnvmx3p3ivas0slmqbf";
+      name = "syndication-16.08.3.tar.xz";
     };
   };
   umbrello = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/umbrello-16.08.2.tar.xz";
-      sha256 = "0m32lxzilzyycw9jb72zxzprcwk19sj5h45hvz6w9nvrk9k80a6h";
-      name = "umbrello-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/umbrello-16.08.3.tar.xz";
+      sha256 = "0r1cw17pyyiq4052bdms4vn1vwzwlcyymili0d9m1n0ib8q9dpsd";
+      name = "umbrello-16.08.3.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "16.08.2";
+    version = "16.08.3";
     src = fetchurl {
-      url = "${mirror}/stable/applications/16.08.2/src/zeroconf-ioslave-16.08.2.tar.xz";
-      sha256 = "0yl1cnpn86gkbdg0h8y1kdyjj4b3n3wmp9ifmczfd6jw7hsvwrm6";
-      name = "zeroconf-ioslave-16.08.2.tar.xz";
+      url = "${mirror}/stable/applications/16.08.3/src/zeroconf-ioslave-16.08.3.tar.xz";
+      sha256 = "16hani3ajdysyrw5gy86360zki54kgmlzn65ishl6lzp8c8bp7q9";
+      name = "zeroconf-ioslave-16.08.3.tar.xz";
     };
   };
 }
