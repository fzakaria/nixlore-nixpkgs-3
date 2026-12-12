From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] aws-c-common: 1.0.0 -> 1.0.7
Date: Sat, 12 Dec 2026 15:19:49 +0000
Message-ID: <601400.patch.07da23f38be5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/07da23f38be51d9db9adf3620c2fc8eff08e1875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151949.S6TZNDa3MRE7x4cr4C7qkGl5_AY7FJRAuf6ryb2VokA@z>

Diff: https://github.com/awslabs/aws-c-common/compare/v1.0.0...v1.0.7
---
 pkgs/by-name/aw/aws-c-common/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index 5e9efd561414..ef1111c5401c 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -9,13 +9,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-common";
   # nixpkgs-update: no auto update
-  version = "1.0.0";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-common";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m3CZwGUDnI+DIrxMPGpjVszZ0UI2aSQ18afbscafW6o=";
+    hash = "sha256-TuTqEzF+YhxHPVOkmP1avEt7pUw2Frnpp8jqoXgaQCs=";
   };
 
   nativeBuildInputs = [ cmake ];
