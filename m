From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyx: 2026.01.11 -> 2027.01.01
Date: Sat, 02 Jan 2027 01:07:57 +0000
Message-ID: <610388.patch.af794d05e599@nixpkgs.nixlore.dev>
In-Reply-To: <610388@nixpkgs.nixlore.dev>
References: <610388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610388/commits/af794d05e5999734139ca4b3eaa95f313fdb66dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyx/package.nix b/pkgs/by-name/hy/hyx/package.nix
index cede9ea99aec..d9d12ab85c46 100644
--- a/pkgs/by-name/hy/hyx/package.nix
+++ b/pkgs/by-name/hy/hyx/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyx";
-  version = "2026.01.11";
+  version = "2027.01.01";
 
   src = fetchurl {
     url = "https://yx7.cc/code/hyx/hyx-${lib.replaceStrings [ "-" ] [ "." ] finalAttrs.version}.tar.xz";
-    hash = "sha256-VQhjyeaiwOJhjBalYsjumV6IwdMOYqv99Oy4GbPE31Q=";
+    hash = "sha256-sMyTM+JmVoyM+8H4Pow0NRA7J4ze6nR6vnnz7og8Xpo=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
