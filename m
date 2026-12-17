From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.19.3 -> 7.19.6
Date: Thu, 17 Dec 2026 19:34:59 +0000
Message-ID: <603897.patch.439b376f8d32@nixpkgs.nixlore.dev>
In-Reply-To: <603897@nixpkgs.nixlore.dev>
References: <603897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603897/commits/439b376f8d3223c8dc6d06015213fa5e59f175be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index e8be965de18b..8b62a4647115 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-vault";
-  version = "7.19.3";
+  version = "7.19.6";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3zhXkXP4W9oWdqaS8KW+QciYarzR3zLiePKZvP/7Dfg=";
+    hash = "sha256-fa7A6DumXu9yx6fqS8QNzHVybhzcHzqFvywzVdTd8Ug=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-zdTMrnOuQ5kbaaKAzAA1SU8d/MzOIeqfXZqjA0m3Erc=";
+  vendorHash = "sha256-G9LJ+SYGnl9z+wz2X422o00W6d47+7iRmu5fWqOH694=";
 
   nativeBuildInputs = [
     installShellFiles
