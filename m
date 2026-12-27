From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gjs: 1.90.1 -> 1.90.2
Date: Sun, 27 Dec 2026 22:16:40 +0000
Message-ID: <608242.patch.812ad79c31af@nixpkgs.nixlore.dev>
In-Reply-To: <608242@nixpkgs.nixlore.dev>
References: <608242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608242/commits/812ad79c31afbf17fbe06edb7182260a22ce64b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gjs/-/compare/1.90.1...1.90.2

(cherry picked from commit cdbcbab2cd926cd26ebccde1cac4d169f2d364fa)
---
 pkgs/by-name/gj/gjs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 66df42e871ca..61aec6c2dc64 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gjs";
-  version = "1.90.1";
+  version = "1.90.2";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${lib.versions.majorMinor finalAttrs.version}/gjs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Bc6qgPSON4LlxEk4Vy+thj4CuMSmxVZXqZqoHbjOnvo=";
+    hash = "sha256-9SyOPUGFpkNt3kT58jEWhMmvp+topbKpjjNVNDum8mE=";
   };
 
   patches = [
