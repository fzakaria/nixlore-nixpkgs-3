From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-lc: 5.18.0 -> 5.19.0
Date: Tue, 22 Dec 2026 01:55:05 +0000
Message-ID: <605812.patch.d208c4fd84a6@nixpkgs.nixlore.dev>
In-Reply-To: <605812@nixpkgs.nixlore.dev>
References: <605812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605812/commits/d208c4fd84a6ebc11b8f313e0db546a5d2e6500d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/aws/aws-lc/releases/tag/v5.19.0
diff: https://github.com/aws/aws-lc/compare/v5.18.0...v5.19.0
(cherry picked from commit 049f0fffe42ba9b4ec6eb1a16eca5aff3e7b662c)
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index b4177e4dc732..702903cadbf4 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,13 +49,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.18.0";
+  version = "5.19.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DsZoPftAhmwTULkRTJHrn+VDyh4KTzMgIzKuE6qQvDM=";
+    hash = "sha256-MRnl1jTmsO6AUpYF1CnOC2vs5cjAF3QUxwWverCrH00=";
   };
 
   goDeps =
