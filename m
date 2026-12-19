From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: 3.6.6 -> 3.6.7
Date: Sat, 19 Dec 2026 19:11:10 +0000
Message-ID: <604760.patch.c86a7b078469@nixpkgs.nixlore.dev>
In-Reply-To: <604760@nixpkgs.nixlore.dev>
References: <604760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604760/commits/c86a7b078469fa4379f8744865f4a12e7235cc1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 821ac3e07c3c..7d9e82ace278 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "argocd";
-  version = "3.6.6";
+  version = "3.6.7";
 
   src = fetchFromGitHub {
     owner = "argoproj";
     repo = "argo-cd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CKJWGHlF/rGRIyb8ZVulz4MFTv+61RiuN5zKDwoKRXM=";
+    hash = "sha256-MCHTKMO7plZuUZ8ZG1RgWESSQWNHxpHLGyzA4lUoVyE=";
   };
 
   ui = stdenv.mkDerivation (uiAttrs: {
