From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] aws-c-s3: 1.1.2 -> 1.5.3
Date: Sat, 12 Dec 2026 15:20:03 +0000
Message-ID: <601400.patch.886619dafdd5@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/886619dafdd576598d2ae1a6c0c2ab9a5175c879
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152003.uPAG1z2C5MuN0DtTJNoXCSgjRG_GxHwFlnmHZ2Bqgss@z>

Diff: https://github.com/awslabs/aws-c-s3/compare/v1.1.2...v1.5.3
---
 pkgs/by-name/aw/aws-c-s3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-s3/package.nix b/pkgs/by-name/aw/aws-c-s3/package.nix
index 29ff6f97cd60..4d85c8ea6ba7 100644
--- a/pkgs/by-name/aw/aws-c-s3/package.nix
+++ b/pkgs/by-name/aw/aws-c-s3/package.nix
@@ -17,13 +17,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-s3";
   # nixpkgs-update: no auto update
-  version = "1.1.2";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-s3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s3oH2Z7pctiH00W2TN6WTDrTX1dLhZ/mes1JmPemIGw=";
+    hash = "sha256-p7VHV4I8EFhJn2qs0vf7H1o3SRY+gE7BfoDNXlDaKjY=";
   };
 
   nativeBuildInputs = [
