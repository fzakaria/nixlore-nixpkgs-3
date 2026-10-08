From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libabigail: 2.10 -> 3.1
Date: Thu, 08 Oct 2026 01:08:33 +0000
Message-ID: <571571.patch.8c8d70bc3c55@nixpkgs.nixlore.dev>
In-Reply-To: <571571@nixpkgs.nixlore.dev>
References: <571571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571571/commits/8c8d70bc3c55cff6504087c6d8debd3b6e07fdbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libabigail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libabigail/package.nix b/pkgs/by-name/li/libabigail/package.nix
index 9a0ccc28af6e..c6df3c8fb048 100644
--- a/pkgs/by-name/li/libabigail/package.nix
+++ b/pkgs/by-name/li/libabigail/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libabigail";
-  version = "2.10";
+  version = "3.1";
 
   outputs = [
     "bin"
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://mirrors.kernel.org/sourceware/libabigail/libabigail-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DMEOZHE5gzDgAbn+N/HoxRCKmrYysIypY01sZLw4C3g=";
+    hash = "sha256-kEhsI+XkYTU0BDW829HYqKGpLBqGwjT2/RCdSMYtQEg=";
   };
 
   nativeBuildInputs = [
