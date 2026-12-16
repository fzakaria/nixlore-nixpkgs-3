From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: 3.8.1 -> 3.8.2
Date: Wed, 16 Dec 2026 14:58:04 +0000
Message-ID: <603230.patch.ab32e71718a9@nixpkgs.nixlore.dev>
In-Reply-To: <603230@nixpkgs.nixlore.dev>
References: <603230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603230/commits/ab32e71718a93b01f639f4b2a47984263761e2b1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b2555fb02a1f4520221b3f9bc1e0943e0e6fcb5)
---
 pkgs/development/libraries/libsoup/3.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
index 1d4e39362640..f775962c6efe 100644
--- a/pkgs/development/libraries/libsoup/3.x.nix
+++ b/pkgs/development/libraries/libsoup/3.x.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libsoup";
-  version = "3.8.1";
+  version = "3.8.2";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-UBPc75E29vhh5lKfyleK9QwfUqOSGQJ/ta/2UtE3GgQ=";
+    hash = "sha256-nhVjNWa/Ji8FKnzVuHNTjfg0d7lmrFx8qXBbLQutlXA=";
   };
 
   depsBuildBuild = [
