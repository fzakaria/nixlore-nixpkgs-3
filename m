From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] xfce4-cpufreq-plugin: 1.3.0 -> 1.3.1
Date: Sun, 27 Dec 2026 15:39:01 +0000
Message-ID: <608103.patch.e4092f603722@nixpkgs.nixlore.dev>
In-Reply-To: <608103@nixpkgs.nixlore.dev>
References: <608103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608103/commits/e4092f603722fade160f196673b3bbb44651ce6a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/panel-plugins/xfce4-cpufreq-plugin/-/compare/xfce4-cpufreq-plugin-1.3.0...xfce4-cpufreq-plugin-1.3.1
---
 pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix b/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
index e7d31cffa48e..a0c24eb6efa5 100644
--- a/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-cpufreq-plugin/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-cpufreq-plugin";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "panel-plugins";
     repo = "xfce4-cpufreq-plugin";
     tag = "xfce4-cpufreq-plugin-${finalAttrs.version}";
-    hash = "sha256-IJ0gOzMs2JBS8KIlD5NHyUOf53PtTytm8J/j+5AEh5E=";
+    hash = "sha256-2YH3T/QJGPDxhEsDUYZM5fF6vAr/V9nDXBBS/NxcAvQ=";
   };
 
   strictDeps = true;
