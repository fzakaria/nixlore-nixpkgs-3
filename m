From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] gigolo: 0.6.0 -> 0.6.1
Date: Fri, 25 Dec 2026 14:32:58 +0000
Message-ID: <607239.patch.e812e08d0a44@nixpkgs.nixlore.dev>
In-Reply-To: <607239@nixpkgs.nixlore.dev>
References: <607239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607239/commits/e812e08d0a448f4c18166237c1eab12fb3c98525
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/gigolo/-/compare/gigolo-0.6.0...gigolo-0.6.1
---
 pkgs/by-name/gi/gigolo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gigolo/package.nix b/pkgs/by-name/gi/gigolo/package.nix
index 18ea497cbfb7..f2ef4b2358ad 100644
--- a/pkgs/by-name/gi/gigolo/package.nix
+++ b/pkgs/by-name/gi/gigolo/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gigolo";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "gigolo";
     tag = "gigolo-${finalAttrs.version}";
-    hash = "sha256-tyFjVvtDE25y6rnmlESdl8s/GdyHGqbn2Dn/ymIIgWs=";
+    hash = "sha256-yCJAMkeJb/NO7zAqMvNlmYpYxkMB67clFk+vj6OYn6g=";
   };
 
   strictDeps = true;
