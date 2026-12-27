From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] xfce4-timer-plugin: 1.8.0 -> 1.8.1
Date: Sun, 27 Dec 2026 15:39:13 +0000
Message-ID: <608103.patch.b1b07c9c2083@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/b1b07c9c20834b9eab7a4c0bed33f80a657ae727
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-timer-plugin/-/compare/xfce4-timer-plugin-1.8.0...xfce4-timer-plugin-1.8.1
---
 pkgs/by-name/xf/xfce4-timer-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-timer-plugin/package.nix b/pkgs/by-name/xf/xfce4-timer-plugin/package.nix
index 8d8f64079a5a..1c354f253a1b 100644
--- a/pkgs/by-name/xf/xfce4-timer-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-timer-plugin/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-timer-plugin";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-timer-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-timer-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-HTrDqixDRUAMAlZCd452Q6q0EEdiK6+c3AC7rHjon5k=";
+    hash = "sha256-uiPAy3glfGTvQF9ACm+DzS4cTRFZrwDTvnP7b+A74+4=";
   };
 
   strictDeps = true;
