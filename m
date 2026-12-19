From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] vte: 0.84.1 -> 0.84.3
Date: Sat, 19 Dec 2026 00:20:01 +0000
Message-ID: <604457.patch.b422a0b1d2c6@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/b422a0b1d2c6dad958255ae2108edc0840088f86
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/vte/-/compare/0.84.1...0.84.3

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/vt/vte/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index b31a5c683e22..8b93d898a6a7 100644
--- a/pkgs/by-name/vt/vte/package.nix
+++ b/pkgs/by-name/vt/vte/package.nix
@@ -39,7 +39,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vte";
-  version = "0.84.1";
+  version = "0.84.3";
 
   outputs = [
     "out"
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/vte/${lib.versions.majorMinor finalAttrs.version}/vte-${finalAttrs.version}.tar.xz";
-    hash = "sha256-rKHKqEeK6827HWeJf7NRHrdgHeuuaBDhahW2+iXzGsg=";
+    hash = "sha256-6zz8zxbTlJVqs/M5EVqiCwxzb/vSedr5gKZg3rcPmF0=";
   };
 
   patches = [
