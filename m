From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] xfce4-eyes-plugin: 4.7.0 -> 4.7.1
Date: Sun, 27 Dec 2026 15:39:03 +0000
Message-ID: <608103.patch.a69d6da82643@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/a69d6da8264332e8e3a931e3f5df4645b908cd17
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-eyes-plugin/-/compare/xfce4-eyes-plugin-4.7.0...xfce4-eyes-plugin-4.7.1
---
 pkgs/by-name/xf/xfce4-eyes-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix b/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
index b5397798feb2..aaa21cb125c3 100644
--- a/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-eyes-plugin/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-eyes-plugin";
-  version = "4.7.0";
+  version = "4.7.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-eyes-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-eyes-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-h/m5eMp1q7OqXtsTFetl75hlSmYsFGIYR93/6KpldK0=";
+    hash = "sha256-DXKppbq4WfEi0iyhVZHTeVTaD4ms5eLdkKKkyguMuSE=";
   };
 
   strictDeps = true;
