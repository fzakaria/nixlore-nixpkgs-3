From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: 1.14.4 -> 1.14.6
Date: Fri, 25 Dec 2026 15:19:06 +0000
Message-ID: <607253.patch.fb7efe6d3d4f@nixpkgs.nixlore.dev>
In-Reply-To: <607253@nixpkgs.nixlore.dev>
References: <607253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607253/commits/fb7efe6d3d4fda7351e74a78c566191bc86a5508
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linyaps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 0896e80e201e..9a5f2dbccbec 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps";
-  version = "1.14.4";
+  version = "1.14.6";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-XtsTqUwoywS9wnJCq1Xc4vA6A7rAW9xUllJFNXgLG/0=";
+    hash = "sha256-krGBGpb8TN8bD+j1fKB24/nj1mYWBrs3u5rUmZeMiHM=";
   };
 
   patches = [
