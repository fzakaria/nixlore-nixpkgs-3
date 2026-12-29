From: "Ash1421" <Ash1421.Business@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch-unwrapped: 2.72.0 -> 2.73.1
Date: Tue, 29 Dec 2026 21:21:27 +0000
Message-ID: <609127.patch.d90a093ea9c4@nixpkgs.nixlore.dev>
In-Reply-To: <609127@nixpkgs.nixlore.dev>
References: <609127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609127/commits/d90a093ea9c40c35a9d8e86c2b7724b5b65529dd
X-GitHub-Login: Ash1421
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (opencode/big-pickle)
Signed-off-by: Ash1421 <Ash1421.Business@gmail.com>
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
