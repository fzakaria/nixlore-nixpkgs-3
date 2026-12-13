From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: 5.16.0 -> 5.18.0
Date: Sun, 13 Dec 2026 01:29:58 +0000
Message-ID: <601628.patch.4918673d5f4c@nixpkgs.nixlore.dev>
In-Reply-To: <601628@nixpkgs.nixlore.dev>
References: <601628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601628/commits/4918673d5f4cb2e66259fcdf2f3dd6077b6af23d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog v5.17.0: https://github.com/aws/aws-lc/releases/tag/v5.17.0
changelog v5.17.0: https://github.com/aws/aws-lc/releases/tag/v5.18.0
diff: https://github.com/aws/aws-lc/compare/v5.16.0...v5.18.0
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 3a4b81a6c651..5f599a322caa 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,13 +49,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.16.0";
+  version = "5.18.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RzaQpDHo4LGvOcV6DOmAJxuMZKyMA1FFHLT6QTSIHqU=";
+    hash = "sha256-DsZoPftAhmwTULkRTJHrn+VDyh4KTzMgIzKuE6qQvDM=";
   };
 
   goDeps =
