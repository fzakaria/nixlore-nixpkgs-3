From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npq: 3.27.9 -> 3.27.10
Date: Mon, 28 Dec 2026 20:00:28 +0000
Message-ID: <608636.patch.aa5df118a26e@nixpkgs.nixlore.dev>
In-Reply-To: <608636@nixpkgs.nixlore.dev>
References: <608636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608636/commits/aa5df118a26ebc5e5a88ac90804912ad9366b232
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
index 86ccd96a71ce..de12d278a52b 100644
--- a/pkgs/by-name/np/npq/package.nix
+++ b/pkgs/by-name/np/npq/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "npq";
-  version = "3.27.9";
+  version = "3.27.10";
 
   src = fetchFromGitHub {
     owner = "lirantal";
     repo = "npq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WGCyjWCZOHQXW4qbIWpM8Eb2GeB6mbFcLjWYimJbSrc=";
+    hash = "sha256-FXDODdZ5uzjnfguvozN8nv7vwbe6XCmaPYZptAmXqkM=";
   };
 
   topPackagesFile = fetchurl {
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
 
   stdenv = stdenvNoCC;
 
-  npmDepsHash = "sha256-A0C5bl/IA2FqY7uqVZ95TYfFewf84DOMP7YrmLl+g/U=";
+  npmDepsHash = "sha256-eR1GtJOpqdI9Fe/VZ2gzcLc6cFM2fSK/HlFBS5d8Z0E=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
