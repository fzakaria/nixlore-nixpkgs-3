From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/92] meilisearch: 1.60.1 -> 1.60.2
Date: Fri, 18 Dec 2026 20:43:23 +0000
Message-ID: <604396.patch.168a9f4e7c02@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/168a9f4e7c029c75f4b60e60361df9244339696c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/meilisearch/meilisearch/releases/tag/v1.60.2

(cherry picked from commit fe8eb42cc6109212ea22b2b5af48b217bd25a0b1)
---
 pkgs/by-name/me/meilisearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index 06729a46781f..1679d0f88952 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meilisearch";
-  version = "1.60.1";
+  version = "1.60.2";
 
   __structuredAttrs = true;
 
@@ -39,12 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       )
     '';
 
-    hash = "sha256-x86TZbyLVEuXJD4IbT5vOHToeXiWz2Rk5slwBpawrG8=";
+    hash = "sha256-L87KBeHIuEfISgZuZvsb6nVg6NQdib12b8vQpVn3U+I=";
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
 
-  cargoHash = "sha256-gIpi7JAo+gvbvPvbF/w34UDi1MP8NXhxSk+WwvWv1pE=";
+  cargoHash = "sha256-iHWUhjV/0GYNQEyX6Jtr5ekKYrEYgVdz36dPSqxmDuY=";
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;
