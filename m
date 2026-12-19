From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] mutter: 50.6 -> 50.7
Date: Sat, 19 Dec 2026 00:19:58 +0000
Message-ID: <604457.patch.2152ae7333e3@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/2152ae7333e3e09d7ca6622181431d8e9a533729
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/50.6...50.7

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/mu/mutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index ea05575f691c..0ebccea2c505 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -71,7 +71,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mutter";
-  version = "50.6";
+  version = "50.7";
 
   outputs = [
     "out"
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major finalAttrs.version}/mutter-${finalAttrs.version}.tar.xz";
-    hash = "sha256-q+2Y7ZxGk0oPdhuowooFUwW5m0hV5EyCc/iB2nGJvJw=";
+    hash = "sha256-Rk0dyFkXEF+wy6feNn6pp+43GPzQ4j4r4quRMtRsHVU=";
   };
 
   mesonFlags = [
