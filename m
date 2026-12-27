From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] xfce4-cpugraph-plugin: 1.3.0 -> 1.3.1
Date: Sun, 27 Dec 2026 15:39:00 +0000
Message-ID: <608103.patch.0be0d304711b@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/0be0d304711b1e346ea93f681a2fe4c7f6660e89
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-cpugraph-plugin/-/compare/xfce4-cpugraph-plugin-1.3.0...xfce4-cpugraph-plugin-1.3.1
---
 pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix b/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
index e390d014568b..3b792f9e98ab 100644
--- a/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-cpugraph-plugin/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-cpugraph-plugin";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-cpugraph-plugin";
     tag = "xfce4-cpugraph-plugin-${finalAttrs.version}";
-    hash = "sha256-IXAoxMzKZhABiiZYhL4UGkzqFNGMJicGQqSIfy2DEfc=";
+    hash = "sha256-b81tnCgj9cIxU5eEm5Zo+pGe/aaSPnwuJ87V/Bq1fNQ=";
   };
 
   strictDeps = true;
