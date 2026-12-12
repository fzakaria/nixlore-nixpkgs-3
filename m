From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] aws-c-io: 1.0.0 -> 1.1.4
Date: Sat, 12 Dec 2026 15:20:01 +0000
Message-ID: <601400.patch.ec864f24b451@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/ec864f24b45115e6847f11700fe72f88bd9fb9da
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152001.WxTpGvxICHQyvxFeGsz4U6Y7UGJHziCUHOgrw_zg1go@z>

Diff: https://github.com/awslabs/aws-c-io/compare/v1.0.0...v1.1.4
---
 pkgs/by-name/aw/aws-c-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-c-io/package.nix b/pkgs/by-name/aw/aws-c-io/package.nix
index 8bde4b117ace..8043ccd14b76 100644
--- a/pkgs/by-name/aw/aws-c-io/package.nix
+++ b/pkgs/by-name/aw/aws-c-io/package.nix
@@ -12,13 +12,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-c-io";
   # nixpkgs-update: no auto update
-  version = "1.0.0";
+  version = "1.1.4";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = "aws-c-io";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gdu1v6ui9y5Y+tp0K0fpbE2e2O4Ky/WPEekphWbhUDQ=";
+    hash = "sha256-IIJvCMRIJDJOdXshUx/IuI2hTYHMBQOnvdSFtD/9wsY=";
   };
 
   nativeBuildInputs = [ cmake ];
