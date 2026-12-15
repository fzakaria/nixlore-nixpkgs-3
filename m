From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak: 26.8.2 -> 26.8.3
Date: Tue, 15 Dec 2026 18:03:01 +0000
Message-ID: <602887.patch.3b311c1eb0cd@nixpkgs.nixlore.dev>
In-Reply-To: <602887@nixpkgs.nixlore.dev>
References: <602887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602887/commits/3b311c1eb0cddf0f6e9d473181fff5aa29998404
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63213bbd7b3184ab6ac9f09b5cc7451f20744ef7)
---
 pkgs/by-name/ke/keycloak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
index 5931729a260a..30b23ce899d9 100644
--- a/pkgs/by-name/ke/keycloak/package.nix
+++ b/pkgs/by-name/ke/keycloak/package.nix
@@ -25,11 +25,11 @@ let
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
