From: "Danyil Bohdan" <danyil.bohdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tcl2048: wrong sha256sum.
Date: Sun, 31 Aug 2014 09:09:52 +0000
Message-ID: <3889.patch.68917916eeec@nixpkgs.nixlore.dev>
In-Reply-To: <3889@nixpkgs.nixlore.dev>
References: <3889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3889/commits/68917916eeecd9f01714784b2709a2110fe9f912
X-GitHub-Login: dbohdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tcl2048/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/tcl2048/default.nix b/pkgs/games/tcl2048/default.nix
index 7678242f4330..01ffd27d5bb4 100644
--- a/pkgs/games/tcl2048/default.nix
+++ b/pkgs/games/tcl2048/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = https://raw.githubusercontent.com/dbohdan/2048-tcl/v0.2.6/2048.tcl;
-    sha256 = "3a6466a214c538daec8e2d08e0c1467f10f770c74e5897bea642134e22016730";
+    sha256 = "481eac7cccc37d1122c3069da6186f584906bd27b86b8d4ae1a2d7e355c1b6b2";
   };
 
   builder = ./builder.sh;
