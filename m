From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nautilus: 50.4 -> 50.5
Date: Sat, 19 Dec 2026 00:19:59 +0000
Message-ID: <604457.patch.a236b43d20bc@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/a236b43d20bcf4a0d435876c72f7a2e11b5653a2
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/nautilus/-/compare/50.4...50.5

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/na/nautilus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 24662532d332..005b25ca4fb9 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -44,7 +44,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "50.4";
+  version = "50.5";
 
   outputs = [
     "out"
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-OtdLVZ+ZpwWfIDaHFT7YX6jXXpM+RZhyMlRfcNuD/lU=";
+    hash = "sha256-hRL/YZxkBUYr58ZwCvlaUeMIYKsvJzqfl4xoGTfEctE=";
   };
 
   patches = [
