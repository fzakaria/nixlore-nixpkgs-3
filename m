From: "remunds" <raban.emunds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] write_stylus: updated broken icon hash
Date: Thu, 14 May 2020 09:25:20 +0000
Message-ID: <87801.patch.5e455a90e715@nixpkgs.nixlore.dev>
In-Reply-To: <87801@nixpkgs.nixlore.dev>
References: <87801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87801/commits/5e455a90e7151b5c2c556f16209aecfcf2774dbb
X-GitHub-Login: remunds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/write_stylus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/write_stylus/default.nix b/pkgs/applications/graphics/write_stylus/default.nix
index 31fc40450265..eda1c8ec8b9c 100644
--- a/pkgs/applications/graphics/write_stylus/default.nix
+++ b/pkgs/applications/graphics/write_stylus/default.nix
@@ -4,7 +4,7 @@ let
   # license: Free for commercial use
   desktopIcon = fetchurl {
     url = "https://www.iconfinder.com/icons/50835/download/png/256";
-    sha256 = "0abdya42yf9alxbsmc2nf8jwld50zfria6z3d4ncvp1zw2a9jhb8";
+    sha256 = "1wpcrqgjhql587midg8n159w8pcln8rkd0vh99w615687rx9y0sb";
   };
 in
 mkDerivation rec {
