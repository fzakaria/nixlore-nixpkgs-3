From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] libgit2: 1.9.7 -> 1.9.8
Date: Thu, 24 Dec 2026 09:42:32 +0000
Message-ID: <606832.patch.b0bba6b9d5bb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/b0bba6b9d5bb84f83417e55701c474d8a84c65c9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094232.HOgLjhZn0fYT9HtPSvoTPyrzNraGPfEfbWx07aaBiH4@z>

(cherry picked from commit 55788ad19425405caf071aad277cb06d81485aa8)
---
 pkgs/by-name/li/libgit2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index f05e36ed3068..e46cb4ad7917 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
-  version = "1.9.7";
+  version = "1.9.8";
   # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
 
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libgit2";
     repo = "libgit2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=";
+    hash = "sha256-pDXdd2raiwBAxtG78WiuYn5nYw9FVkzjRLvZE5RtJCw=";
   };
 
   cmakeFlags = [
