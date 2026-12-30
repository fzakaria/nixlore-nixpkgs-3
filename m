From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgeotiff: 1.7.4 -> 1.7.5
Date: Wed, 30 Dec 2026 16:56:59 +0000
Message-ID: <609500.patch.41e97031c0f2@nixpkgs.nixlore.dev>
In-Reply-To: <609500@nixpkgs.nixlore.dev>
References: <609500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609500/commits/41e97031c0f220bb2c8fdd2bc4533c7b75f8be58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgeotiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgeotiff/package.nix b/pkgs/by-name/li/libgeotiff/package.nix
index f6e2fb217116..c8b55a2cb0f1 100644
--- a/pkgs/by-name/li/libgeotiff/package.nix
+++ b/pkgs/by-name/li/libgeotiff/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.7.4";
+  version = "1.7.5";
   pname = "libgeotiff";
 
   src = fetchFromGitHub {
     owner = "OSGeo";
     repo = "libgeotiff";
     rev = finalAttrs.version;
-    hash = "sha256-oiuooLejCRI1DFTjhgYoePtKS+OAGnW6OBzgITcY500=";
+    hash = "sha256-FdAZDW7YCnAqvjRu2747ARkCF9dbBZsAOo2QR6aur9Y=";
   };
 
   outputs = [
