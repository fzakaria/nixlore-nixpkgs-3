From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] mbedtls_4: 4.2.0 -> 4.3.0
Date: Thu, 24 Dec 2026 09:42:18 +0000
Message-ID: <606832.patch.e8d4354b514c@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e8d4354b514c12e54b888ee4e522dad57b039b67
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094218.nXTOS6q0z-2Lvn68Js1C71Yod3RSuyHU3ztjV4EStcM@z>

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 23807e2c4b7d77c40b3889bf4d11fd1bfc36f3a3)
---
 pkgs/by-name/mb/mbedtls/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbedtls/4.nix b/pkgs/by-name/mb/mbedtls/4.nix
index 82e5db2fd732..1b335c0cda36 100644
--- a/pkgs/by-name/mb/mbedtls/4.nix
+++ b/pkgs/by-name/mb/mbedtls/4.nix
@@ -5,8 +5,8 @@
 }:
 
 callPackage ./generic.nix {
-  version = "4.2.0";
-  hash = "sha256-Xz5W5zYPNlASPyc1/Sz2O1LONdxpUkg1hgzKdax/3ag=";
+  version = "4.3.0";
+  hash = "sha256-RcBjRPtRdEXh4kBzA5NMqyZ/tepvTVs2ODK85PRxSMA=";
 
   patches = [
     # Fixes the build with GCC 14 on aarch64.
