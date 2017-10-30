From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] luaPackages.lpty: 1.1.1 -> 1.2.1
Date: Mon, 30 Oct 2017 22:01:22 +0000
Message-ID: <31006.patch.36995b788e09@nixpkgs.nixlore.dev>
In-Reply-To: <31006@nixpkgs.nixlore.dev>
References: <31006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31006/commits/36995b788e094c7991904ef28243d1e216286409
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 765c17a2daaa..753d03b020c3 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -253,12 +253,12 @@ let
   };
 
   lpty = buildLuaPackage rec {
+    version = "1.2.1";
     name = "lpty-${version}";
-    version = "1.1.1";
 
     src = fetchurl {
-      url = "http://www.tset.de/downloads/lpty-1.1-1.tar.gz";
-      sha256 = "0d4ffda654dcf37dd8c99bcd100d0ee0dde7782cbd0ba9200ef8711c5cab02f1";
+      url = "http://www.tset.de/downloads/lpty-${version}-1.tar.gz";
+      sha256 = "0rgvbpymcgdkzdwfag607xfscs9xyqxg0dj0qr5fv906mi183gs6";
     };
 
     preBuild = ''
