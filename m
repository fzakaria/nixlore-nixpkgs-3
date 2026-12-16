From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: 3.8.1 -> 3.8.2
Date: Wed, 16 Dec 2026 14:23:52 +0000
Message-ID: <603217.patch.0c914e532c85@nixpkgs.nixlore.dev>
In-Reply-To: <603217@nixpkgs.nixlore.dev>
References: <603217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603217/commits/0c914e532c854760f183f9ebf638832ea0a93e32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b2555fb02a1f4520221b3f9bc1e0943e0e6fcb5)
---
 pkgs/by-name/li/libsoup_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index b1b357dc7f9b..ae08a9925459 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsoup";
-  version = "3.8.1";
+  version = "3.8.2";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libsoup/${lib.versions.majorMinor finalAttrs.version}/libsoup-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UBPc75E29vhh5lKfyleK9QwfUqOSGQJ/ta/2UtE3GgQ=";
+    hash = "sha256-nhVjNWa/Ji8FKnzVuHNTjfg0d7lmrFx8qXBbLQutlXA=";
   };
 
   depsBuildBuild = [
