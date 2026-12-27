From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] xfce4-systemload-plugin: 1.4.0 -> 1.4.1
Date: Sun, 27 Dec 2026 15:39:11 +0000
Message-ID: <608103.patch.a5c5733ec7ba@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/a5c5733ec7bad79e823805c37e4b89fe9f70deba
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-systemload-plugin/-/compare/xfce4-systemload-plugin-1.4.0...xfce4-systemload-plugin-1.4.1
---
 pkgs/by-name/xf/xfce4-systemload-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix b/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
index c3a0f7668dc8..94196443afd4 100644
--- a/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-systemload-plugin/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-systemload-plugin";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-systemload-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-systemload-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bjY7z4RbuIMptShY1loexuANtRIa6SRuRusDE12VacY=";
+    hash = "sha256-8KdUh0Eivy65971miJSZWHqHpAdZgxlmL5MFcFMSOKY=";
   };
 
   strictDeps = true;
