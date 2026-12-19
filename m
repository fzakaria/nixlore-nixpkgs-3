From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: 0.16.29 -> 0.16.30
Date: Sat, 19 Dec 2026 17:21:04 +0000
Message-ID: <604734.patch.c9ed2f4b9a4f@nixpkgs.nixlore.dev>
In-Reply-To: <604734@nixpkgs.nixlore.dev>
References: <604734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604734/commits/c9ed2f4b9a4f9c7f73f5ec8ce8c07d1580ed2732
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rakshasa/package.nix | 4 ++--
 pkgs/by-name/rt/rtorrent/package.nix            | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index 5ba923e5c9c6..c278ec198a79 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtorrent-rakshasa";
-  version = "0.16.29";
+  version = "0.16.30";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "libtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fazM2qQPEqgjoS2s8jfkPSiBqtqNEUelFwrI71+Cx20=";
+    hash = "sha256-K+4w7Q7JTWtgd2npyKSsmukRA47m7fGOpJLOY0l0T8Q=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 39385ffb3859..23e4d65455d9 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtorrent";
-  version = "0.16.29";
+  version = "0.16.30";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rakshasa";
     repo = "rtorrent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bIcGnJhkds4gigWNmg7rSrL2wP8GxkDZ7X/JywIbP1A=";
+    hash = "sha256-XYBkBrbmwLg/t/SmuRigCz2dggMc/riU/2LPD10XA3M=";
   };
 
   outputs = [
