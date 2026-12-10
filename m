From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] vte: 0.84.1 -> 0.84.3
Date: Thu, 10 Dec 2026 21:53:24 +0000
Message-ID: <600515.patch.fc286368fc6d@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/fc286368fc6d92ba4c1d4b3021d1a3b3a0e11188
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215324.y6P9Bg5OdIfClH7svgwzOjBroqqvztBnuRhINmbiT20@z>

https://gitlab.gnome.org/GNOME/vte/-/compare/0.84.1...0.84.3
---
 pkgs/by-name/vt/vte/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vte/package.nix b/pkgs/by-name/vt/vte/package.nix
index 83d610078ce5..df4c1c9f9c03 100644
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
