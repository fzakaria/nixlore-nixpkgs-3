From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: 1.4.8 -> 1.4.9
Date: Mon, 14 Dec 2026 17:10:58 +0000
Message-ID: <602400.patch.c7f8565c938c@nixpkgs.nixlore.dev>
In-Reply-To: <602400@nixpkgs.nixlore.dev>
References: <602400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602400/commits/c7f8565c938cf5705869f4484c1a8be6909815a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b738fd5589626468cf8175c499caf45f2db3cd9)
---
 pkgs/by-name/cl/clementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 0793cc0c0a59..2b98550368e8 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.8";
+  version = "1.4.9";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
     tag = finalAttrs.version;
-    hash = "sha256-rzF7NT1ymwbm47QO9UcmENz97zvUKRWVFeGlbDDmA44=";
+    hash = "sha256-FQfVddvY7lMd8LRq+XhM0OUvvxhDTCmpZVEqiPsMZV8=";
   };
 
   __structuredAttrs = true;
