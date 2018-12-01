From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] liberation fonts v1: 1.07.4 -> 1.07.5
Date: Sat, 01 Dec 2018 19:25:32 +0000
Message-ID: <51331.patch.bc5e450aaf1f@nixpkgs.nixlore.dev>
In-Reply-To: <51331@nixpkgs.nixlore.dev>
References: <51331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51331/commits/bc5e450aaf1fa12f8e6234c19fd5115c0938e920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fonts/redhat-liberation-fonts/default.nix    | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/redhat-liberation-fonts/default.nix b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
index 012ec1c8201b..29b22cf16534 100644
--- a/pkgs/data/fonts/redhat-liberation-fonts/default.nix
+++ b/pkgs/data/fonts/redhat-liberation-fonts/default.nix
@@ -50,18 +50,18 @@ let
 
 in {
   liberation_ttf_v1_from_source = common rec {
-    version = "1.07.4";
-    url = "https://releases.pagure.org/liberation-fonts/liberation-fonts-${version}.tar.gz";
-    sha256 = "01jlg88q2s6by7qv6fmnrlx0lwjarrjrpxv811zjz6f2im4vg65d";
+    version = "1.07.5";
+    url = https://github.com/liberationfonts/liberation-1.7-fonts/files/2175696/liberation-fonts-1.07.5.tar.gz;
+    sha256 = "0k1p2nrbx5vjs93x6z91z8y6nkn1vv1zncd02kp9v0ghf0ddmsaa";
     nativeBuildInputs = [ fontforge ];
-    outputHash = "1q102rmg4004p74f8m4y8a6iklmnva0q39sq260jsq3lhcfypg7p";
+    outputHash = "16jn17p22z2vip58aza2dfg1ri31ki6z3hsnmidfqfi7v8k83vq4";
   };
   liberation_ttf_v1_binary = common rec {
-    version = "1.07.4";
-    url = "https://releases.pagure.org/liberation-fonts/liberation-fonts-ttf-${version}.tar.gz";
-    sha256 = "0p7frz29pmjlk2d0j2zs5kfspygwdnpzxkb2hwzcfhrafjvf59v1";
+    version = "1.07.5";
+    url = https://github.com/liberationfonts/liberation-1.7-fonts/files/2175699/liberation-fonts-ttf-1.07.5.tar.gz;
+    sha256 = "0wx999dx83azjqrz56pldnan41k8g12zrccg15j5nqhg7k6687r0";
     nativeBuildInputs = [ ];
-    outputHash = "12gwb9b4ij9d93ky4c9ykgp03fqr62axy37pds88q7y6zgciwkab";
+    outputHash = "1spdwjlswylhl89yz35fnrin55n68hyx82laglicnhwwxv2vapg2";
   };
   liberation_ttf_v2_from_source = common rec {
     version = "2.00.4";
