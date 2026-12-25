From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-town: 24.2.0 -> 24.3.0
Date: Fri, 25 Dec 2026 07:57:26 +0000
Message-ID: <607140.patch.5f92895e7f65@nixpkgs.nixlore.dev>
In-Reply-To: <607140@nixpkgs.nixlore.dev>
References: <607140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607140/commits/5f92895e7f654f4b1aee2dab34eba7f9db63c5ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-town/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-town/package.nix b/pkgs/by-name/gi/git-town/package.nix
index 54d4585f76e0..346e12a2c660 100644
--- a/pkgs/by-name/gi/git-town/package.nix
+++ b/pkgs/by-name/gi/git-town/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "git-town";
-  version = "24.2.0";
+  version = "24.3.0";
 
   src = fetchFromGitHub {
     owner = "git-town";
     repo = "git-town";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tEFQZCvVREA2cGXLm7ctjJiqHECTcmOjgdLUuCSgQZY=";
+    hash = "sha256-UWEhlcoLBH+nX2EAaquvwHgB7qQjgfohnFCOIoEtNFo=";
   };
 
   vendorHash = null;
