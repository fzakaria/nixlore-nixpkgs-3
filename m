From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsodium: 1.0.22-unstable-2026-12-12 -> 1.0.23-unstable-2026-12-22
Date: Wed, 23 Dec 2026 15:08:42 +0000
Message-ID: <606508.patch.3e517f4b9241@nixpkgs.nixlore.dev>
In-Reply-To: <606508@nixpkgs.nixlore.dev>
References: <606508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606508/commits/3e517f4b924143f42e2d910403784c8b5fc9abd1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jedisct1/libsodium/compare/bbcf6a652316aff1de0f1825db23777d5a711f22...35770039a37d1d96b03e3afe05c757973eb12063
---
 pkgs/by-name/li/libsodium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsodium/package.nix b/pkgs/by-name/li/libsodium/package.nix
index bb5f6f380adb..0c6e8891b399 100644
--- a/pkgs/by-name/li/libsodium/package.nix
+++ b/pkgs/by-name/li/libsodium/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libsodium";
-  version = "1.0.22-unstable-2026-12-12";
+  version = "1.0.23-unstable-2026-12-22";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "libsodium";
-    rev = "bbcf6a652316aff1de0f1825db23777d5a711f22";
-    hash = "sha256-O9r16oO09QwwDQWb2sBfq2/GigwFojNXZlsQU/BEtt0=";
+    rev = "35770039a37d1d96b03e3afe05c757973eb12063";
+    hash = "sha256-bFKYhT+qC5PvG/Tx3SfJkV6deOGrrWGuVEWMeLQ0Ca4=";
   };
 
   outputs = [
