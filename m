From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] bazaar: 0.10.0 -> 0.10.1
Date: Thu, 24 Dec 2026 09:41:03 +0000
Message-ID: <606832.patch.ff08af104ef9@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/ff08af104ef9dcd688d33306c70b871614b3733a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094103.uyeHMHsyV7JRnkv3dra4wqWxXLP36vuSaSWRJrBJ2xA@z>

changelog: https://gitlab.gnome.org/World/bazaar/-/releases/v0.10.1

diff: https://gitlab.gnome.org/World/bazaar/-/compare/v0.10.0...v0.10.1
(cherry picked from commit 1984129d2935fe77f4f34d1fa46ca61d2ae0a675)
---
 pkgs/by-name/ba/bazaar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
index a9837f266f7f..ce5609443cac 100644
--- a/pkgs/by-name/ba/bazaar/package.nix
+++ b/pkgs/by-name/ba/bazaar/package.nix
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bazaar";
-  version = "0.10.0";
+  version = "0.10.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "bazaar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ahcyVcI0h+ZCfSA/3HKuaC3iyeXcwW2O32oxsXF0Pg8=";
+    hash = "sha256-Pt3fhGyvshGnPNLPYNk/btYTz6D4sftJpCJuwFcbkbs=";
   };
 
   nativeBuildInputs = [
