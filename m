From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnotify: 0.8.8 -> 0.8.9
Date: Fri, 18 Dec 2026 22:28:26 +0000
Message-ID: <604430.patch.08ed1870c513@nixpkgs.nixlore.dev>
In-Reply-To: <604430@nixpkgs.nixlore.dev>
References: <604430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604430/commits/08ed1870c513b60ba4f3e2ef8086ef8dc65ceb91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.gnome.org/GNOME/libnotify/-/blob/0.8.9/NEWS?ref_type=tags
(cherry picked from commit c5d0a30e1f43e219f7615310158ec29256ffa1ca)
---
 pkgs/by-name/li/libnotify/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnotify/package.nix b/pkgs/by-name/li/libnotify/package.nix
index d31ba706e0a8..9d71e6d6a59c 100644
--- a/pkgs/by-name/li/libnotify/package.nix
+++ b/pkgs/by-name/li/libnotify/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libnotify";
-  version = "0.8.8";
+  version = "0.8.9";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libnotify/${lib.versions.majorMinor version}/libnotify-${version}.tar.xz";
-    hash = "sha256-I0IO9hncLLWuutYT9II6L6QcB+Wh0FYo1A9uxLNb/d0=";
+    hash = "sha256-yQa7CEAn6lEvlKYPv8DMjU8X5LTVJb7TcNB6bYcUySM=";
   };
 
   mesonFlags = [
