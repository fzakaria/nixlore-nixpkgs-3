From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmw: 0.51.0 -> 0.52.0
Date: Wed, 23 Dec 2026 16:34:25 +0000
Message-ID: <606540.patch.57742e16e4b6@nixpkgs.nixlore.dev>
In-Reply-To: <606540@nixpkgs.nixlore.dev>
References: <606540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606540/commits/57742e16e4b60eefcb2d9c0f4231c9292a7c74d0
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/OpenMW/openmw/-/compare/openmw-0.51.0...0.52.0

Changelog: https://gitlab.com/OpenMW/openmw/-/blob/openmw-0.52.0/CHANGELOG.md
---
 pkgs/by-name/op/openmw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index 0924dc2c84d3..2ec15a37fdef 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -38,7 +38,7 @@ assert lib.assertOneOf "GLPreference" GLPreference [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "openmw";
-  version = "0.51.0";
+  version = "0.52.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenMW";
     repo = "openmw";
     tag = "openmw-${finalAttrs.version}";
-    hash = "sha256-D+2nEQRkAjmDvRoas9bYPmdygQYT3MAv46n73OonE0o=";
+    hash = "sha256-W/2w8peCZMbo/aQpHR4y/zzgU1bzYBHyiJRyF/60nkI=";
   };
 
   postPatch = ''
