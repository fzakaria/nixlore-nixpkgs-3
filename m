From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gams: 54.7.0 -> 55.1.0
Date: Tue, 15 Dec 2026 04:36:45 +0000
Message-ID: <602630.patch.e7005e1cc224@nixpkgs.nixlore.dev>
In-Reply-To: <602630@nixpkgs.nixlore.dev>
References: <602630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602630/commits/e7005e1cc2240fa30d4fb4635d9db6459eaa14cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 88e6ab58f2bf..4ed6a752d9b5 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -9,11 +9,11 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "54.7.0";
+  version = "55.1.0";
   pname = "gams";
   src = fetchurl {
     url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${finalAttrs.version}/linux/linux_x64_64_sfx.exe";
-    hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
+    hash = "sha256-e7VSuZzzDw6pxXZ78Fg7mzOpUoJFf4Q/SJjnGnsvNT0=";
   };
 
   strictDeps = true;
