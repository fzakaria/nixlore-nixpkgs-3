From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] xfce4-mailwatch-plugin: 1.4.0 -> 1.4.1
Date: Sun, 27 Dec 2026 15:39:06 +0000
Message-ID: <608103.patch.6b6ceaed2c24@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/6b6ceaed2c2483254988e71273c766fba323b507
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-mailwatch-plugin/-/compare/xfce4-mailwatch-plugin-1.4.0...xfce4-mailwatch-plugin-1.4.1
---
 pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
index 02f12f9c0597..128ca9b341d2 100644
--- a/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-mailwatch-plugin/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-mailwatch-plugin";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchurl {
     url = "mirror://xfce/src/panel-plugins/xfce4-mailwatch-plugin/${lib.versions.majorMinor finalAttrs.version}/xfce4-mailwatch-plugin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-XCEQJdsQlmY/prjMQSE0ZKbXHyTnYyZJnYV/+B6jhh8=";
+    hash = "sha256-IEkcrQq63efpEo9rtez7H7n03PsYN1MWrvP+PyQxG+g=";
   };
 
   strictDeps = true;
