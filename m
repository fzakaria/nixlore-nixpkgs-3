From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eksctl: 0.233.0 -> 0.234.0
Date: Mon, 14 Dec 2026 11:33:46 +0000
Message-ID: <602290.patch.1dd68896171b@nixpkgs.nixlore.dev>
In-Reply-To: <602290@nixpkgs.nixlore.dev>
References: <602290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602290/commits/1dd68896171bf6e118226b6478e1a9fee4a6410e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/eksctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ek/eksctl/package.nix b/pkgs/by-name/ek/eksctl/package.nix
index b5a223b52299..2f1cf82e95d1 100644
--- a/pkgs/by-name/ek/eksctl/package.nix
+++ b/pkgs/by-name/ek/eksctl/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "eksctl";
-  version = "0.233.0";
+  version = "0.234.0";
 
   src = fetchFromGitHub {
     owner = "eksctl-io";
     repo = "eksctl";
     rev = finalAttrs.version;
-    hash = "sha256-4GiXzVMVWWNkPp9/SM2wXkQcErQaRjxtyUnLxfPYcX0=";
+    hash = "sha256-6VF3FfMePV5RfI9Csu1n1vnFaSTH3cHJ4nWLNZHg9gw=";
   };
 
-  vendorHash = "sha256-XwrJI2JX5Ycot+IJC7Vb3+XFH8zygYHmV0rzvF9f+0U=";
+  vendorHash = "sha256-ihwRoz7wDazQZIADTNIl9j2Fcx406+tT8GCPZkO37Mc=";
 
   doCheck = false;
 
