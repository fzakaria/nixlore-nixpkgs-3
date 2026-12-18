From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] nix-du: 1.2.4 -> 1.2.5
Date: Fri, 18 Dec 2026 23:02:38 +0000
Message-ID: <604439.patch.8f12a24ca770@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/8f12a24ca7708e832eb348f3c2c89c40381cc7fb
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symphorien/nix-du/compare/v1.2.4...v1.2.5

Changelog: https://github.com/symphorien/nix-du/blob/v1.2.5/CHANGELOG.md
---
 pkgs/by-name/ni/nix-du/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
index 6032dbd53055..bba9b7eacac6 100644
--- a/pkgs/by-name/ni/nix-du/package.nix
+++ b/pkgs/by-name/ni/nix-du/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-du";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "symphorien";
     repo = "nix-du";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pqsBWdCdLEdkubcVMuZzF425oU2zgsMSPeDElM+zYBE=";
+    hash = "sha256-OQj7buzGBHRLDoOfJ7/sDR+eTKnW9BCuC0LETlrzpcg=";
   };
 
-  cargoHash = "sha256-xotbDCuWUeahVsRoOiBdZDC3JpK2a9osbSyVtUyaBrg=";
+  cargoHash = "sha256-4YVP9bMie1Q3pMhb4A6d1cFeMgZZykGXLYBieUC+e8c=";
 
   doCheck = true;
   nativeCheckInputs = [
