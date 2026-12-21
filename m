From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] libxfce4ui: 4.20.2 -> 4.20.3
Date: Mon, 21 Dec 2026 23:12:39 +0000
Message-ID: <605757.patch.17dd7cd85479@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/17dd7cd85479a8eab2163015939f2fac747de893
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4ui/-/compare/libxfce4ui-4.20.2...libxfce4ui-4.20.3
---
 pkgs/by-name/li/libxfce4ui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxfce4ui/package.nix b/pkgs/by-name/li/libxfce4ui/package.nix
index 97b89c2b2aeb..f07f603b1080 100644
--- a/pkgs/by-name/li/libxfce4ui/package.nix
+++ b/pkgs/by-name/li/libxfce4ui/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfce4ui";
-  version = "4.20.2";
+  version = "4.20.3";
 
   outputs = [
     "out"
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xfce";
     repo = "libxfce4ui";
     tag = "libxfce4ui-${finalAttrs.version}";
-    hash = "sha256-NsTrJ2271v8vMMyiEef+4Rs0KBOkSkKPjfoJdgQU0ds=";
+    hash = "sha256-v4/NrgF3V8+UQc3ZlyZxF9wBOMaTCoi5w8kWrFQhXiM=";
   };
 
   strictDeps = true;
