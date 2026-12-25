From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] mousepad: 0.7.0 -> 0.7.1
Date: Fri, 25 Dec 2026 14:32:59 +0000
Message-ID: <607239.patch.320a5cc0b74e@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/320a5cc0b74ef219aca2df899c6dda962f5e41f3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/mousepad/-/compare/mousepad-0.7.0...mousepad-0.7.1
---
 pkgs/by-name/mo/mousepad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mousepad/package.nix b/pkgs/by-name/mo/mousepad/package.nix
index b4e15267aab4..50082fea1ca4 100644
--- a/pkgs/by-name/mo/mousepad/package.nix
+++ b/pkgs/by-name/mo/mousepad/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mousepad";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "mousepad";
     tag = "mousepad-${finalAttrs.version}";
-    hash = "sha256-zoPzMqXfY3ir8MOYXTr+ZNmxISdMgKQEWwIgsVD9oMw=";
+    hash = "sha256-izbs4Pi8wSPqr9FhNpj5aZwAAXp0wm7VIxl3f0rtmgc=";
   };
 
   strictDeps = true;
