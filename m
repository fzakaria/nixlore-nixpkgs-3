From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buteo-syncfw: 0.11.13 -> 0.11.14
Date: Tue, 29 Dec 2026 15:18:19 +0000
Message-ID: <608970.patch.4bc0abdb0355@nixpkgs.nixlore.dev>
In-Reply-To: <608970@nixpkgs.nixlore.dev>
References: <608970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608970/commits/4bc0abdb03558bbaa4ebf0d2d2f58205ba9b04d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buteo-syncfw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buteo-syncfw/package.nix b/pkgs/by-name/bu/buteo-syncfw/package.nix
index 2050c2a2e874..e356cd7604b0 100644
--- a/pkgs/by-name/bu/buteo-syncfw/package.nix
+++ b/pkgs/by-name/bu/buteo-syncfw/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "buteo-syncfw";
-  version = "0.11.13";
+  version = "0.11.14";
 
   outputs = [
     "out"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sailfishos";
     repo = "buteo-syncfw";
     tag = finalAttrs.version;
-    hash = "sha256-cePSk1PA2juVOfFFNr8EbwFSRHt4pq9TBVraIZpkGmI=";
+    hash = "sha256-xsrSu1P0KP77z/sBmZZBIwrB6MVhW9RDbBLK+JVbMYs=";
   };
 
   postPatch = ''
