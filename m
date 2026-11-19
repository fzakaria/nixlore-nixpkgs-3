From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/76] uptime-kuma: 2.5.13 -> 2.5.14
Date: Thu, 19 Nov 2026 16:45:17 +0000
Message-ID: <590520.patch.2f79178fb3c3@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/2f79178fb3c37966bbd0c426626c13670abda4b4
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uptime-kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index b3c4e7c6043b..50c38bd277c0 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "uptime-kuma";
-  version = "2.5.13";
+  version = "2.5.14";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,10 +18,10 @@ buildNpmPackage (finalAttrs: {
     owner = "louislam";
     repo = "uptime-kuma";
     tag = finalAttrs.version;
-    hash = "sha256-4pmSkrEa4YdIyNuxfY1umt1QKYqpQX3O7ZUEqH1f6ws=";
+    hash = "sha256-roh4Acy6CDA1DU1Ryg8gIkGYZ44OEGJX/KG+v/n2bTE=";
   };
 
-  npmDepsHash = "sha256-zwTMcKE9H6uQYtBhsPgjoi00NQ4rzj2o3DRtVI3OQbo=";
+  npmDepsHash = "sha256-N7Cdjd72Cv2UGB7Sy6a4oCKjl4UmPk4M9Djk4aaZXNs=";
 
   patches = [
     # Fixes the permissions of the database being not set correctly
