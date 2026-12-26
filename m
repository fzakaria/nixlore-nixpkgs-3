From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] croaring: 5.6.1 -> 5.7.1
Date: Sat, 26 Dec 2026 22:09:38 +0000
Message-ID: <607790.patch.c6e03d857d5a@nixpkgs.nixlore.dev>
In-Reply-To: <607790@nixpkgs.nixlore.dev>
References: <607790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607790/commits/c6e03d857d5ab70c37cc7ad4d56e50cfd4655622
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5dc6c83684215985e90379f5e17214782a57f7d5)
---
 pkgs/by-name/cr/croaring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 088b2c5ce5b0..2be8a89f7b49 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "croaring";
-  version = "5.6.1";
+  version = "5.7.1";
 
   src = fetchFromGitHub {
     owner = "RoaringBitmap";
     repo = "CRoaring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b1DxAM8X5mDhBvzuFII0Vs+MpIghKOF9INKrhM7xsWo=";
+    hash = "sha256-OMZvE6H5W5zhMw+sKyBx4oWEHxCocAonnBrya77h4Ss=";
   };
 
   # roaring.pc.in cannot handle absolute CMAKE_INSTALL_*DIRs, nor
