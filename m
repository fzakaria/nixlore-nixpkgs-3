From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Fixed license, now gpl2
Date: Mon, 15 Sep 2014 13:43:02 +0000
Message-ID: <4095.patch.d284995446ea@nixpkgs.nixlore.dev>
In-Reply-To: <4095@nixpkgs.nixlore.dev>
References: <4095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4095/commits/d284995446ea5703846c7f059c130898564a4f5f
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 330077a543f5..97f1d14a571f 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     homepage = http://mudlet.org/;
     maintainers = [ stdenv.lib.maintainers.wyvie ];
     platforms = stdenv.lib.platforms.linux;
-    license = stdenv.lib.licenses.free;
+    license = stdenv.lib.licenses.gpl2;
   };
 }
