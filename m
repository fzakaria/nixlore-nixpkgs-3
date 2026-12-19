From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] gnome-user-docs: 50.5 -> 50.7
Date: Sat, 19 Dec 2026 00:19:52 +0000
Message-ID: <604457.patch.1f7bac4f6339@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/1f7bac4f6339ca8cf9d152aa81374164d5679a22
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-user-docs/-/compare/50.5...50.7

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/gn/gnome-user-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-docs/package.nix b/pkgs/by-name/gn/gnome-user-docs/package.nix
index 5bdaf2342a8f..41d5433fc942 100644
--- a/pkgs/by-name/gn/gnome-user-docs/package.nix
+++ b/pkgs/by-name/gn/gnome-user-docs/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-user-docs";
-  version = "50.5";
+  version = "50.7";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-docs/${lib.versions.major finalAttrs.version}/gnome-user-docs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-rbLjWOtyYx2+kPdBI00NKUmAfiryRu8muykByKjpsh4=";
+    hash = "sha256-oq+AhLrU/ufZxni4iOu4U4M9Mvfrdl6BGpiXY2YGqu0=";
   };
 
   nativeBuildInputs = [
