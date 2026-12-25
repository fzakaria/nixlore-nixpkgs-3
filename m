From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] parole: 4.20.0 -> 4.20.1
Date: Fri, 25 Dec 2026 14:33:00 +0000
Message-ID: <607239.patch.53ffdcf5eb01@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/53ffdcf5eb014997abd50985fc4332cfaf4a0d62
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/parole/-/compare/parole-4.20.0...parole-4.20.1
---
 pkgs/by-name/pa/parole/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parole/package.nix b/pkgs/by-name/pa/parole/package.nix
index 27de3d3d79d8..9ce6828a1c90 100644
--- a/pkgs/by-name/pa/parole/package.nix
+++ b/pkgs/by-name/pa/parole/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parole";
-  version = "4.20.0";
+  version = "4.20.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "parole";
     tag = "parole-${finalAttrs.version}";
-    hash = "sha256-I1wZsuZ/NM5bH6QTJpwd5WL9cIGNtkAxA2j5vhhdaTE=";
+    hash = "sha256-HJ9fax0GEvNdTW0Dnb8JRxgeq1erspf24Z/vd+rR8Vc=";
   };
 
   strictDeps = true;
