From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.8.3 -> 26.8.4
Date: Tue, 22 Dec 2026 20:17:45 +0000
Message-ID: <606109.patch.f31d9c960388@nixpkgs.nixlore.dev>
In-Reply-To: <606109@nixpkgs.nixlore.dev>
References: <606109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606109/commits/f31d9c960388d94a5a0b45d27b72c7ee37c57b17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keycloak/keycloak/releases/tag/26.8.4

(cherry picked from commit 38c9c6257e576bb334d15bb7e708ad0921ef55c7)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 31697a8ffa59..6a985651a1cb 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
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
