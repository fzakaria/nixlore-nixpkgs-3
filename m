From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] xfce4-battery-plugin: 1.2.0 -> 1.2.1
Date: Sun, 27 Dec 2026 15:38:58 +0000
Message-ID: <608103.patch.919f3f86d13f@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/919f3f86d13fd2f84cfd15efd43a1dd420a1f37d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-battery-plugin/-/compare/xfce4-battery-plugin-1.2.0...xfce4-battery-plugin-1.2.1
---
 pkgs/by-name/xf/xfce4-battery-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-battery-plugin/package.nix b/pkgs/by-name/xf/xfce4-battery-plugin/package.nix
index 9c07356f1fc9..12a9011e4a76 100644
--- a/pkgs/by-name/xf/xfce4-battery-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-battery-plugin/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-battery-plugin";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-battery-plugin";
     tag = "xfce4-battery-plugin-${finalAttrs.version}";
-    hash = "sha256-I4x2QRYp6H5mR4J7nQ+VZ/T3r/dj4r4M9JbgN+oZHWQ=";
+    hash = "sha256-1D3aNeQBnjekbM7KpNLZlSsIUXEAOIRl7y+7nCPMFuc=";
   };
 
   strictDeps = true;
