From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-lc: 5.16.0 -> 5.18.0
Date: Wed, 16 Dec 2026 09:06:18 +0000
Message-ID: <603115.patch.6461131d46b0@nixpkgs.nixlore.dev>
In-Reply-To: <603115@nixpkgs.nixlore.dev>
References: <603115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603115/commits/6461131d46b06330162b226d8ffb079ec0d186ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog v5.17.0: https://github.com/aws/aws-lc/releases/tag/v5.17.0
changelog v5.18.0: https://github.com/aws/aws-lc/releases/tag/v5.18.0
diff: https://github.com/aws/aws-lc/compare/v5.16.0...v5.18.0

(cherry picked from commit 15611c388b15aa8f639ad3b38e796327e9ca54f9)
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index a9f1126e141b..b4177e4dc732 100644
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
