From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] xfce4-sensors-plugin: 1.5.0 -> 1.5.1
Date: Sun, 27 Dec 2026 15:39:10 +0000
Message-ID: <608103.patch.ffdbe70881c0@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/ffdbe70881c0a54e1e62e79f48bbd7641baf65de
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-sensors-plugin/-/compare/xfce4-sensors-plugin-1.5.0...xfce4-sensors-plugin-1.5.1
---
 pkgs/by-name/xf/xfce4-sensors-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
index 68d1bee5b77a..ec14ce0c1bb1 100644
--- a/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-sensors-plugin/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-sensors-plugin";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-sensors-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-sensors-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-hARCuH/d3NhZW9n4Pqi4H3cf4pa7nSq/Dhl54ghyeuk=";
+    hash = "sha256-Qi8EJB+uer+0HV7kMwKcGdRlV8pAgQKtrsNf4oLtBB0=";
   };
 
   strictDeps = true;
