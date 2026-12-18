From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nix-du: 1.2.5 -> 1.2.6
Date: Fri, 18 Dec 2026 23:02:39 +0000
Message-ID: <604439.patch.f52e6e2da827@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/f52e6e2da8273dcf43f1e6d8aa72873f613ffd93
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/symphorien/nix-du/compare/v1.2.5...v1.2.6

Changelog: https://github.com/symphorien/nix-du/blob/v1.2.6/CHANGELOG.md
---
 pkgs/by-name/ni/nix-du/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-du/package.nix b/pkgs/by-name/ni/nix-du/package.nix
index bba9b7eacac6..684b5f809384 100644
--- a/pkgs/by-name/ni/nix-du/package.nix
+++ b/pkgs/by-name/ni/nix-du/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nix-du";
-  version = "1.2.5";
+  version = "1.2.6";
 
   src = fetchFromGitHub {
     owner = "symphorien";
     repo = "nix-du";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OQj7buzGBHRLDoOfJ7/sDR+eTKnW9BCuC0LETlrzpcg=";
+    hash = "sha256-OnWZLx7PXi9R75w/Y1uFptuqedHUI3N2vMTosDWvRo4=";
   };
 
-  cargoHash = "sha256-4YVP9bMie1Q3pMhb4A6d1cFeMgZZykGXLYBieUC+e8c=";
+  cargoHash = "sha256-XEyUn8/zomFTn6uGYPLmra1rro7N4U9WgeLh1iIpWnA=";
 
   doCheck = true;
   nativeCheckInputs = [
