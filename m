From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.timed: 3.6.24 -> 3.6.25
Date: Sat, 26 Dec 2026 18:48:47 +0000
Message-ID: <607730.patch.b89eb504fce6@nixpkgs.nixlore.dev>
In-Reply-To: <607730@nixpkgs.nixlore.dev>
References: <607730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607730/commits/b89eb504fce6b1e1cfc932fe91856a768f5ea738
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226184847.-rKRENw1AonpdrVjg1_yIPgwapr88xlwboLA38xOrLM@z>

---
 pkgs/applications/system/timed/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/timed/default.nix b/pkgs/applications/system/timed/default.nix
index 0824c04552d1..e400a1346f5a 100644
--- a/pkgs/applications/system/timed/default.nix
+++ b/pkgs/applications/system/timed/default.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timed";
-  version = "3.6.24";
+  version = "3.6.25";
 
   outputs = [
     "out"
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "sailfishos";
     repo = "timed";
     tag = finalAttrs.version;
-    hash = "sha256-6axLd3XRCIsuYnKQ0AiCD6Cxut9Ck9hNWwIbkj4Aza8=";
+    hash = "sha256-TLZk4H0lrpw5TCcrji440n8Sn2Yy47rKH+NXEtRxUZ4=";
   };
 
   postPatch = ''
