From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.8.2 -> 26.8.3
Date: Tue, 15 Dec 2026 18:02:52 +0000
Message-ID: <602886.patch.61ea31484edc@nixpkgs.nixlore.dev>
In-Reply-To: <602886@nixpkgs.nixlore.dev>
References: <602886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602886/commits/61ea31484edc53dd06bbee2ffcc3345d93f7aa89
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63213bbd7b3184ab6ac9f09b5cc7451f20744ef7)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index e57aad176db7..31697a8ffa59 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keycloak";
-  version = "26.8.2";
+  version = "26.8.3";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${finalAttrs.version}/keycloak-${finalAttrs.version}.zip";
-    hash = "sha256-peU4/rSl5/VSNpwVht3+SD7ErJAd8m5VQ8iWMlMTSS4=";
+    hash = "sha256-v/3bse/bIo58lh3h78HAy04I9vMhn0fTlKY2LYyp0Fg=";
   };
 
   nativeBuildInputs = [
