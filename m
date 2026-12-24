From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] free42: 3.5.5 -> 3.5.6
Date: Thu, 24 Dec 2026 09:42:25 +0000
Message-ID: <606832.patch.6499fb793050@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/6499fb79305017ca10b8ed171f383244b1f40984
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094225.yMCdkRmi4I0v09fxfMjJz8O1q4ZBUq2uGa_IegTYqXI@z>

(cherry picked from commit f30ef03e52a3a1ee8a848701c5152b44e6f5ea63)
---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 2595421b132b..32c1d39aa063 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.5.5";
+  version = "3.5.6";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-C4xIDqw425lu239ZdQxyy1PgUr6S87XZpJtagzeVHcQ=";
+    hash = "sha256-7f8gW8RvuHENetdKnM2g+UE3oxCbdk/YkicuMsawJzY=";
   };
 
   nativeBuildInputs = [
