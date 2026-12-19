From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] libspelling: 0.4.10 -> 0.4.11
Date: Sat, 19 Dec 2026 00:19:57 +0000
Message-ID: <604457.patch.a76240278839@nixpkgs.nixlore.dev>
In-Reply-To: <604457@nixpkgs.nixlore.dev>
References: <604457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604457/commits/a76240278839818d4f29427c7c32545e73dbd5e5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libspelling/-/compare/0.4.10...0.4.11

Not-cherry-picked-because: Unstable and 26.11 are on GNOME 51
---
 pkgs/by-name/li/libspelling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
index 038d30450cfa..18c376102b77 100644
--- a/pkgs/by-name/li/libspelling/package.nix
+++ b/pkgs/by-name/li/libspelling/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspelling";
-  version = "0.4.10";
+  version = "0.4.11";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libspelling/${lib.versions.majorMinor finalAttrs.version}/libspelling-${finalAttrs.version}.tar.xz";
-    hash = "sha256-VuPwGjoYtXW+6kw0NJ+ZzaujFuH3wnGxIx97z12a9zs=";
+    hash = "sha256-UuU+w/ug9gTP0JMeJq9/ckGg1PAgjdVXT0OzWJ9tKLI=";
   };
 
   nativeBuildInputs = [
