From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] catfish: 4.20.1 -> 4.20.2
Date: Fri, 25 Dec 2026 14:32:57 +0000
Message-ID: <607239.patch.bdb8438f3e4a@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/bdb8438f3e4ab185b0093e62f203fec9ff7efa06
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/catfish/-/compare/catfish-4.20.1...catfish-4.20.2
---
 pkgs/by-name/ca/catfish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catfish/package.nix b/pkgs/by-name/ca/catfish/package.nix
index 9a499fe47c3e..e27ec1094b34 100644
--- a/pkgs/by-name/ca/catfish/package.nix
+++ b/pkgs/by-name/ca/catfish/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "catfish";
-  version = "4.20.1";
+  version = "4.20.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "catfish";
     rev = "catfish-${finalAttrs.version}";
-    hash = "sha256-mTAunc1GJLkSu+3oWD5+2sCQemWdVsUURlP09UkbVyw=";
+    hash = "sha256-otE18+/kmWKFeTg2VFrQB5P6sWJmOGrNbuDWNHNFYc4=";
   };
 
   nativeBuildInputs = [
