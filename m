From: =?utf-8?q?Carles_Pag=C3=A8s?= <cpages@aqsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openxcom: update download link
Date: Thu, 19 Jun 2014 08:13:41 +0000
Message-ID: <3012.patch.950444bf77f6@nixpkgs.nixlore.dev>
In-Reply-To: <3012@nixpkgs.nixlore.dev>
References: <3012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3012/commits/950444bf77f68b1d9da1c63d7861d85d94addb1e
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openxcom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/openxcom/default.nix b/pkgs/games/openxcom/default.nix
index 657d3d9fa065..04d2f2ecb8b0 100644
--- a/pkgs/games/openxcom/default.nix
+++ b/pkgs/games/openxcom/default.nix
@@ -5,8 +5,8 @@ let version = "1.0.0"; in
 stdenv.mkDerivation {
   name = "openxcom-${version}";
   src = fetchurl {
-    url = http://openxcom.org/wp-content/plugins/download-monitor/download.php?id=31;
-    sha256 = "00pc6ncsjbvn6w8whpj0bk4hlh577wh40bkyv6lk0g5c901p732l";
+    url = http://openxcom.org/file/1726/;
+    sha256 = "1rmg10nklvf86ckbbssyvbg5cd4p7in5zq3mas2yyffdjk9i40v6";
     name = "openxcom-${version}.tar.gz";
   };
 
