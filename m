From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] xfce4-xkb-plugin: 0.9.0 -> 0.9.1
Date: Sun, 27 Dec 2026 15:39:16 +0000
Message-ID: <608103.patch.2856d2059f55@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/2856d2059f5575ba909d5dc5b8d0c411e438a8c6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-xkb-plugin/-/compare/xfce4-xkb-plugin-0.9.0...xfce4-xkb-plugin-0.9.1
---
 pkgs/by-name/xf/xfce4-xkb-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
index e10dc5a10631..f5179c8a2674 100644
--- a/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-xkb-plugin/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-xkb-plugin";
-  version = "0.9.0";
+  version = "0.9.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-xkb-plugin";
     tag = "xfce4-xkb-plugin-${finalAttrs.version}";
-    hash = "sha256-yLlUKp7X8bylJs7ioQJ36mfqFlsiZXOgFXa0ZP7AG1E=";
+    hash = "sha256-QEDKQGSi7KeWSM5nvJnoDEfXOe4Ej6Cj959/7P57jCo=";
   };
 
   strictDeps = true;
