From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch-unwrapped: 2.72.0 -> 2.73.1
Date: Tue, 29 Dec 2026 20:12:56 +0000
Message-ID: <609089.patch.68bf7d0d7cf1@nixpkgs.nixlore.dev>
In-Reply-To: <609089@nixpkgs.nixlore.dev>
References: <609089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609089/commits/68bf7d0d7cf1141b927b83ee492a3f634c1f89d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
index 935aaffcab64..1c5683b2f750 100644
--- a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
+++ b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
@@ -48,7 +48,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch-unwrapped";
-  version = "2.72.0";
+  version = "2.73.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-5X8TOTVey1xtVNUdom0ZZOjrDlRrBI2bxZz8P3Ul2F0=";
+    hash = "sha256-M2wZ4CwqFPqsiJMLA86a/OlUuqx27di2svQcJNkYjFc=";
   };
 
   outputs = [
