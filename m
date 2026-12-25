From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] xfmpc: 0.4.0 -> 0.4.1
Date: Fri, 25 Dec 2026 14:33:08 +0000
Message-ID: <607239.patch.658c5760bf7d@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/658c5760bf7dc7f26e4d2b868461079ddd2e6464
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfmpc/-/compare/xfmpc-0.4.0...xfmpc-0.4.1
---
 pkgs/by-name/xf/xfmpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfmpc/package.nix b/pkgs/by-name/xf/xfmpc/package.nix
index aba98e9c99b1..aa27c3205723 100644
--- a/pkgs/by-name/xf/xfmpc/package.nix
+++ b/pkgs/by-name/xf/xfmpc/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfmpc";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfmpc";
     tag = "xfmpc-${finalAttrs.version}";
-    hash = "sha256-fYK8JbWFnkzFpgfmSHa6usnlke4G7pxmdSm7kEQsL5M=";
+    hash = "sha256-Tu3t4wswRiQL7GWgpvdjexFCdaM+SowActBBV2bsn4Y=";
   };
 
   strictDeps = true;
