From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fabric-ai: 1.4.595 -> 1.4.619
Date: Sat, 19 Dec 2026 07:25:30 +0000
Message-ID: <604557.patch.8e48c9241bc3@nixpkgs.nixlore.dev>
In-Reply-To: <604557@nixpkgs.nixlore.dev>
References: <604557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604557/commits/8e48c9241bc30af6bbddf72bd7b349d174abb302
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fabric-ai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
index a8b1b34714e7..073d6680cacf 100644
--- a/pkgs/by-name/fa/fabric-ai/package.nix
+++ b/pkgs/by-name/fa/fabric-ai/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fabric-ai";
-  version = "1.4.595";
+  version = "1.4.619";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
     repo = "fabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2JoDdFcWoSRZoTxPl6C0M5QKPwcF4ksZfyo+Skgbbfw=";
+    hash = "sha256-Lc/mUyWMYya8FLKmhkZriw6FaY6E6xXonRTiOmRWHjU=";
   };
 
-  vendorHash = "sha256-xOX7fpvJxVvcfgWYRhA93FyXhT2lSsPLB+/MryMqv00=";
+  vendorHash = "sha256-rx5lMRkx4QtQ0gZxS1goVocGlhO+AwOVM0gkR+bjcNE=";
 
   # Fabric introduced plugin tests that fail in the nix build sandbox.
   doCheck = false;
