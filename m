From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fractal: 14.3 -> 14.4
Date: Fri, 25 Dec 2026 17:19:49 +0000
Message-ID: <607310.patch.4f886e8dbb1d@nixpkgs.nixlore.dev>
In-Reply-To: <607310@nixpkgs.nixlore.dev>
References: <607310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607310/commits/4f886e8dbb1d82a8fa83a7e69d5d0c94ef2eab7e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/fractal/-/compare/14.3...14.4

Changelog: https://gitlab.gnome.org/World/fractal/-/releases/14.4
(cherry picked from commit f827e8bcb295ea843f3f54bbe7182e047f4d57d5)
---
 pkgs/by-name/fr/fractal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
index 0daa6aec8184..031ae0caf004 100644
--- a/pkgs/by-name/fr/fractal/package.nix
+++ b/pkgs/by-name/fr/fractal/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fractal";
-  version = "14.3";
+  version = "14.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,12 +44,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "World";
     repo = "fractal";
     tag = finalAttrs.version;
-    hash = "sha256-AHksQ+DXIf/wFj/K24xbiT5Qr6tbzRHOLnCDMlAbTC0=";
+    hash = "sha256-ZIbSTO330UKQyim6bKbnqSNujtflKwlnOvC8tu+PkRw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-wRTXNnM8NscEjNbO7sXaO8LM1u2iuDYUtVuot7csBcg=";
+    hash = "sha256-gd+l5rUnU9iEPFJIh0RLl0n8YGKp7SU6UWcIXKyBFiQ=";
   };
 
   patches = [
