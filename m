From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] keycloak: 26.8.3 -> 26.8.4
Date: Thu, 24 Dec 2026 09:41:14 +0000
Message-ID: <606832.patch.862a32d34b15@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/862a32d34b15b8edcdf2e7a056be6ba90f4edb02
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094114.mlQJhvtBCq0cBxUBeItfIhVzd6BOOBIlNT8vaOgJXtY@z>

https://github.com/keycloak/keycloak/releases/tag/26.8.4

(cherry picked from commit 38c9c6257e576bb334d15bb7e708ad0921ef55c7)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 30b23ce899d9..a0c835e8c71c 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.8.3";
+  version = "26.8.4";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-v/3bse/bIo58lh3h78HAy04I9vMhn0fTlKY2LYyp0Fg=";
+    hash = "sha256-kcKacgtFVfr5QlBwLHmRg/bSU1+DHpWYxJXRRheB6Qg=";
   };
 
   nativeBuildInputs = [
