From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] xapp: 3.4.4 -> 3.4.5
Date: Mon, 21 Dec 2026 21:34:32 +0000
Message-ID: <605724.patch.540101226a5c@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/540101226a5cc1eeb4e3dd8390cd3dd9c613c040
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xapp/compare/3.4.4...3.4.5
---
 pkgs/by-name/xa/xapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp/package.nix b/pkgs/by-name/xa/xapp/package.nix
index c34a1708e3ef..8416655a3a5d 100644
--- a/pkgs/by-name/xa/xapp/package.nix
+++ b/pkgs/by-name/xa/xapp/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xapp";
-  version = "3.4.4";
+  version = "3.4.5";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "xapp";
     rev = finalAttrs.version;
-    hash = "sha256-HEiJB8r8O5O6KsMuN7yqbfjzYVCk39EjjIbbS9nUkRs=";
+    hash = "sha256-lWI55zng/xJprYHP/xuj1nNQ6TbTN2E41s9/v+zTijQ=";
   };
 
   # Recommended by upstream, which enables the build of xapp-debug.
