From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fabric-ai: 1.4.619 -> 1.4.695
Date: Thu, 31 Dec 2026 11:49:12 +0000
Message-ID: <609796.patch.3a5840a81725@nixpkgs.nixlore.dev>
In-Reply-To: <609796@nixpkgs.nixlore.dev>
References: <609796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609796/commits/3a5840a81725d413c3c7e44f125cfa68fe61251e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fabric-ai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
index 073d6680cacf..04b5f8bdcc60 100644
--- a/pkgs/by-name/fa/fabric-ai/package.nix
+++ b/pkgs/by-name/fa/fabric-ai/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fabric-ai";
-  version = "1.4.619";
+  version = "1.4.695";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
     repo = "fabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lc/mUyWMYya8FLKmhkZriw6FaY6E6xXonRTiOmRWHjU=";
+    hash = "sha256-8iAY8bka4/2g73bsBGChKx6jQa2UIXSaYk4Mn058L4o=";
   };
 
-  vendorHash = "sha256-rx5lMRkx4QtQ0gZxS1goVocGlhO+AwOVM0gkR+bjcNE=";
+  vendorHash = "sha256-zDXzH/zXa3GwsIpnk05RPD2NTYpIJO+V/U0xmBEfv7Q=";
 
   # Fabric introduced plugin tests that fail in the nix build sandbox.
   doCheck = false;
