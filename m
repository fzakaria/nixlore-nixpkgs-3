From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] xfce4-mpc-plugin: 0.6.0 -> 0.6.1
Date: Sun, 27 Dec 2026 15:39:07 +0000
Message-ID: <608103.patch.fb154e25b307@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/fb154e25b307d7bc43ca778054b4f85300ca6f66
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-mpc-plugin/-/compare/xfce4-mpc-plugin-0.6.0...xfce4-mpc-plugin-0.6.1
---
 pkgs/by-name/xf/xfce4-mpc-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix b/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
index 38ef33ee1a0a..7c7e42fc8587 100644
--- a/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-mpc-plugin/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-mpc-plugin";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-mpc-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mpc-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-3uW8wFZrotyVucO0yt1eizuyeYpUoqjYZScIkV/kXVA=";
+    hash = "sha256-pVv2Yn+E1agCvRjuXvYyr2j1dIdxmc0kuevU+QeEc7M=";
   };
 
   strictDeps = true;
