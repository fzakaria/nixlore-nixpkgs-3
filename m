From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] xfce4-time-out-plugin: 1.2.0 -> 1.2.1
Date: Sun, 27 Dec 2026 15:39:12 +0000
Message-ID: <608103.patch.d87a5b2fb5a1@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/d87a5b2fb5a1241e36fbe1af28d1c4611b40fe78
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-time-out-plugin/-/compare/xfce4-time-out-plugin-1.2.0...xfce4-time-out-plugin-1.2.1
---
 pkgs/by-name/xf/xfce4-time-out-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
index f3c191904838..9e557fb586ea 100644
--- a/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-time-out-plugin/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-time-out-plugin";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-time-out-plugin";
     tag = "xfce4-time-out-plugin-${finalAttrs.version}";
-    hash = "sha256-hyeqSnynsjAeD67oPjQs0ZeLKreXFMZXmvu38zweqrE=";
+    hash = "sha256-PxLQW5bSCSgUnYzfhAtAvru2IPCndxJU/1B2q9RPho8=";
   };
 
   strictDeps = true;
