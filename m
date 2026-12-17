From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.19.3 -> 7.19.7
Date: Thu, 17 Dec 2026 19:34:59 +0000
Message-ID: <603897.patch.11a2540e2db8@nixpkgs.nixlore.dev>
In-Reply-To: <603897@nixpkgs.nixlore.dev>
References: <603897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603897/commits/11a2540e2db860fc18291a0c9f657f9c0aea7d16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index e8be965de18b..d3e0c68015a3 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-vault";
-  version = "7.19.3";
+  version = "7.19.7";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3zhXkXP4W9oWdqaS8KW+QciYarzR3zLiePKZvP/7Dfg=";
+    hash = "sha256-sBK3hroA+qAAV3mIKHOeIRk59jZDyHRmhbAPI6NvsrI=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-zdTMrnOuQ5kbaaKAzAA1SU8d/MzOIeqfXZqjA0m3Erc=";
+  vendorHash = "sha256-4ffPzQ6a1x5tVgHsU038LJATSLgGZfhS4A8V2XrljXw=";
 
   nativeBuildInputs = [
     installShellFiles
