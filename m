From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nezha-theme-user: 2.7.0 -> 2.8.0
Date: Sun, 06 Dec 2026 06:03:06 +0000
Message-ID: <598215.patch.3cb405c1ed28@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/3cb405c1ed282bc9222b01365e53acb064ccedb4
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Helium
---
 pkgs/by-name/ne/nezha-theme-user/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-user/package.nix b/pkgs/by-name/ne/nezha-theme-user/package.nix
index 6b0bf5d8f9d5..8585ec4a0f3a 100644
--- a/pkgs/by-name/ne/nezha-theme-user/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-user/package.nix
@@ -13,13 +13,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-user";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "hamster1963";
     repo = "nezha-dash-v2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ECunE/tW83Ndp953SPiuZ5o8CozcI1GccgF8bhS1xtY=";
+    hash = "sha256-isBzLGqZxBkyY/tynQWevMGt+zZroBdvLCDG+DHV1hs=";
   };
 
   postPatch = ''
