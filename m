From: "Jonas Hoersch" <coroa@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mathematica: fix wrong meta.platforms attribute
Date: Sun, 15 Sep 2013 12:29:11 +0000
Message-ID: <968.patch.390a95e8dbed@nixpkgs.nixlore.dev>
In-Reply-To: <968@nixpkgs.nixlore.dev>
References: <968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/968/commits/390a95e8dbed750011700b16fcda3bca5e525370
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/mathematica/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 125d3cf48cee..cb625694635d 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.wolfram.com/mathematica/";
     license = "unfree";
 
-    platforms = stdenv.lib.platforms.unix;
+    platforms = stdenv.lib.platforms.linux;
   };
 
 }
