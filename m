From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] kdePackages.timed: 3.6.24 -> 3.6.25
Date: Thu, 05 Nov 2026 21:31:15 +0000
Message-ID: <583792.patch.b89eb504fce6@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/b89eb504fce6b1e1cfc932fe91856a768f5ea738
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
