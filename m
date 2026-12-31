From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pineconemc-unwrapped: 11.1.2 -> 12.0.0
Date: Thu, 31 Dec 2026 09:16:55 +0000
Message-ID: <609754.patch.4d244eb531f1@nixpkgs.nixlore.dev>
In-Reply-To: <609754@nixpkgs.nixlore.dev>
References: <609754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609754/commits/4d244eb531f159a26fab9b8631486430bb57a3c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pineconemc-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
index 3ceba3ba94fb..72ea01cb80a9 100644
--- a/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
+++ b/pkgs/by-name/pi/pineconemc-unwrapped/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pineconemc-unwrapped";
-  version = "11.1.2";
+  version = "12.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     # pulls libnbtplusplus (git submodule) at the exact commit the fork pins
     fetchSubmodules = true;
-    hash = "sha256-+zat+ecVSlrdDRmlUvU+6RaAsgXCLdtSMsc2oXat2ic=";
+    hash = "sha256-31DBWVgBSN5MAiHeTgtSf+Cg5EFUCOHIgTEWbp8gBiU=";
   };
 
   # Ensure that instance shortcuts point to our final wrapper, rather than this unwrapped version
