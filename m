From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acpidump-all: 26.09 -> 26.12
Date: Fri, 01 Jan 2027 13:34:52 +0000
Message-ID: <610153.patch.1ffa8e9b3044@nixpkgs.nixlore.dev>
In-Reply-To: <610153@nixpkgs.nixlore.dev>
References: <610153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610153/commits/1ffa8e9b30448f4f0f09ccb2ddd555ff6dc20dcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 6b48d92fbde9..f0a5930cdec6 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -17,7 +17,7 @@
 }:
 
 let
-  version = "26.09";
+  version = "26.12";
 
   commonMeta = {
     description = "Various coreboot-related tools";
@@ -47,7 +47,7 @@ let
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-Uf+XrL7dU+lsXaKtnWQUfQdJjayNiU2q86jW8QVyacE=";
+          hash = "sha256-cLQ22CXeKZctqTHtyQpSEhhf9GJE+i5snsvXZQ4y0ys=";
         };
 
         enableParallelBuilding = true;
