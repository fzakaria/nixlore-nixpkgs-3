From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nix-du: 1.2.4 -> 1.2.5
Date: Sat, 26 Dec 2026 10:54:17 +0000
Message-ID: <607596.patch.650011118cd5@nixpkgs.nixlore.dev>
In-Reply-To: <607596@nixpkgs.nixlore.dev>
References: <607596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607596/commits/650011118cd5818c8586bee7a35f6148e8460f1a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226105417.2Bo3MuNnPrUN3YP_7SLB6pA9fb3a8Sqdg6bHmRYIo84@z>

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
