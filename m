From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] xfce4-genmon-plugin: 4.3.0 -> 4.3.1
Date: Sun, 27 Dec 2026 15:39:05 +0000
Message-ID: <608103.patch.d8ef802254b4@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/d8ef802254b47b017c769cf765a0f6fc2180f8d5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-genmon-plugin/-/compare/xfce4-genmon-plugin-4.3.0...xfce4-genmon-plugin-4.3.1
---
 pkgs/by-name/xf/xfce4-genmon-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-genmon-plugin/package.nix b/pkgs/by-name/xf/xfce4-genmon-plugin/package.nix
index e3e10aa01e57..4bb878d0ab7e 100644
--- a/pkgs/by-name/xf/xfce4-genmon-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-genmon-plugin/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-genmon-plugin";
-  version = "4.3.0";
+  version = "4.3.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-genmon-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-genmon-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-B3GXkR2E5boi57uJXObAONu9jo4AZ+1vTkhQK3FnooI=";
+    hash = "sha256-N5iUbWfcPbDEXqzl2zGgrtmjensT24B9FKQLCK5kfHE=";
   };
 
   strictDeps = true;
