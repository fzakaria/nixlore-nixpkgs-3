From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npq: 3.27.7 -> 3.27.9
Date: Wed, 16 Dec 2026 18:38:43 +0000
Message-ID: <603336.patch.3e71b2a384db@nixpkgs.nixlore.dev>
In-Reply-To: <603336@nixpkgs.nixlore.dev>
References: <603336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603336/commits/3e71b2a384db88967977b92e03515e7daa111a59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
index cb78c4631ba0..86ccd96a71ce 100644
--- a/pkgs/by-name/np/npq/package.nix
+++ b/pkgs/by-name/np/npq/package.nix
@@ -9,13 +9,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "npq";
-  version = "3.27.7";
+  version = "3.27.9";
 
   src = fetchFromGitHub {
     owner = "lirantal";
     repo = "npq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nSeoX8aYSLzAvx8ud6xSPizGA1+fica+VSgRumonnnU=";
+    hash = "sha256-WGCyjWCZOHQXW4qbIWpM8Eb2GeB6mbFcLjWYimJbSrc=";
   };
 
   topPackagesFile = fetchurl {
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
 
   stdenv = stdenvNoCC;
 
-  npmDepsHash = "sha256-E1yzroB8/oHyu/hSJPclujiuEimjKd+ku/RQvwl67L8=";
+  npmDepsHash = "sha256-A0C5bl/IA2FqY7uqVZ95TYfFewf84DOMP7YrmLl+g/U=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
