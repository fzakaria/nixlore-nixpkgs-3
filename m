From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] xfce4-fsguard-plugin: 1.2.0 -> 1.2.1
Date: Sun, 27 Dec 2026 15:39:04 +0000
Message-ID: <608103.patch.6bf8823b0977@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/6bf8823b0977c9e3555c139b902e670c7f04aeee
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-fsguard-plugin/-/compare/xfce4-fsguard-plugin-1.2.0...xfce4-fsguard-plugin-1.2.1
---
 pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix b/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
index 86dd2246d3d4..557e4e49b69c 100644
--- a/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-fsguard-plugin/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-fsguard-plugin";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-fsguard-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-fsguard-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nkDPPOezThwn1rRC86BniGw1FUtdDE1kSiOQOGEdpk8=";
+    hash = "sha256-ObUCWM2HHSDJbvIgE0aG1T2Z2vxy+ZA+k6oNErGBnfQ=";
   };
 
   strictDeps = true;
