From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] aws-lc: 5.15.0 -> 5.16.0
Date: Thu, 24 Dec 2026 09:41:56 +0000
Message-ID: <606832.patch.7eeb83f2eac0@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/7eeb83f2eac099f322f809311140fe0a16f5033f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094156.fAUr3xxf0wtFpVpQ-VOPQitIfJURAjb5Sa2_nX6Qesg@z>

changelog: https://github.com/aws/aws-lc/releases/tag/v5.16.0
diff: https://github.com/aws/aws-lc/compare/v5.15.0...v5.16.0
(cherry picked from commit 6aaa81f4d8ebd124c74d58b091aa113fdaede218)
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 68308ab2af9b..3f5e0bde1a17 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.15.0";
+  version = "5.16.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cniDQSJJ+koznu57kQwgOD7ATCg65umNf56T8PinZIM=";
+    hash = "sha256-RzaQpDHo4LGvOcV6DOmAJxuMZKyMA1FFHLT6QTSIHqU=";
   };
 
   outputs = [
