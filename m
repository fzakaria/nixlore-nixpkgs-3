From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] superlight: 1.0.7 -> 1.0.11
Date: Mon, 21 Dec 2026 21:34:37 +0000
Message-ID: <605724.patch.ba70abf0b244@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/ba70abf0b2448e29aab6370e5d9c968b303a8a43
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/superlight/compare/1.0.7...1.0.11
---
 pkgs/by-name/su/superlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superlight/package.nix b/pkgs/by-name/su/superlight/package.nix
index ce5c01698dfd..6357cb980828 100644
--- a/pkgs/by-name/su/superlight/package.nix
+++ b/pkgs/by-name/su/superlight/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlight";
-  version = "1.0.7";
+  version = "1.0.11";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "superlight";
     tag = finalAttrs.version;
-    hash = "sha256-fm2/nRj70laAWhpIgfXOTEhaNW+/0suj/Lbo3RwAZUs=";
+    hash = "sha256-sAXoST3oijcx2HK7zrKZW0MOKyfxWONfpVpQLwKBj/g=";
   };
 
   strictDeps = true;
