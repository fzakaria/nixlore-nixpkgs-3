From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.gendarme: 0.6 -> 0.7
Date: Fri, 11 Dec 2026 19:48:27 +0000
Message-ID: <600981.patch.76f8b759af7e@nixpkgs.nixlore.dev>
In-Reply-To: <600981@nixpkgs.nixlore.dev>
References: <600981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600981/commits/76f8b759af7ee7a2f339f639f50ae5c379a24c48
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gendarme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gendarme/default.nix b/pkgs/development/ocaml-modules/gendarme/default.nix
index e18345ef90a6..430babcc3613 100644
--- a/pkgs/development/ocaml-modules/gendarme/default.nix
+++ b/pkgs/development/ocaml-modules/gendarme/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage (finalAttrs: {
   pname = "gendarme";
-  version = "0.6";
+  version = "0.7";
 
   minimalOCamlVersion = "4.13";
 
@@ -16,7 +16,7 @@ buildDunePackage (finalAttrs: {
     owner = "bensmrs";
     repo = "gendarme";
     tag = finalAttrs.version;
-    hash = "sha256-oXJq2lG8XcF/yGtIsomqYDG5sGRPvAiG2ZtKmLaZgN0=";
+    hash = "sha256-iAR/yfWP4NZ65EjPPBNEOqmJ80Yl5+/NzNs9LAUsR0Y=";
   };
 
   propagatedBuildInputs = [
