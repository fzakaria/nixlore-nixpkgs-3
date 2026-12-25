From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] xfce4-volumed-pulse: 0.3.0 -> 0.3.1
Date: Fri, 25 Dec 2026 14:33:06 +0000
Message-ID: <607239.patch.b9351d3e2b80@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/b9351d3e2b8025f9b22a4e30908860966501481a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-volumed-pulse/-/compare/xfce4-volumed-pulse-0.3.0...xfce4-volumed-pulse-0.3.1
---
 pkgs/by-name/xf/xfce4-volumed-pulse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix b/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
index 1aab0a5605cd..1982d2cfbf9b 100644
--- a/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
+++ b/pkgs/by-name/xf/xfce4-volumed-pulse/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-volumed-pulse";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-volumed-pulse";
     tag = "xfce4-volumed-pulse-${finalAttrs.version}";
-    hash = "sha256-TdvqvlpNDs9i7IzegqGYTdvy2OVMdQUFvuENNmpkqAY=";
+    hash = "sha256-JZLOKaeD4EPZmy2S2BV/TZ10+V+lU66VokY7p/JfDn8=";
   };
 
   strictDeps = true;
