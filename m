From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cortex-tools: 0.21.1 -> 0.22.0
Date: Mon, 21 Dec 2026 18:56:57 +0000
Message-ID: <605653.patch.63e296b019ca@nixpkgs.nixlore.dev>
In-Reply-To: <605653@nixpkgs.nixlore.dev>
References: <605653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605653/commits/63e296b019ca7975f4c5507692a5a56c3abd4dff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cortex-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
index 47ea8124ab8e..560cec2404b5 100644
--- a/pkgs/by-name/co/cortex-tools/package.nix
+++ b/pkgs/by-name/co/cortex-tools/package.nix
@@ -10,7 +10,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "cortex-tools";
-  version = "0.21.1";
+  version = "0.22.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoModule (finalAttrs: {
     owner = "cortexproject";
     repo = "cortex-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TOD5QkZCkgyM2WAwx2BPFqFEfLJO5u867bPW3Y3CTnc=";
+    hash = "sha256-khsOGjwCmlbR4qxdR8Hv3vpIRAQu9vZxlDg6dUzxQjI=";
   };
 
   vendorHash = null;
