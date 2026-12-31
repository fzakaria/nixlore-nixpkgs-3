From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/74] python3Packages.momonga: 0.7.0 -> 0.8.0
Date: Thu, 31 Dec 2026 04:00:10 +0000
Message-ID: <609704.patch.9b7dda9f792b@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/9b7dda9f792b0da89d471a387b703c76031f736f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbtk/momonga/compare/v0.7.0...v0.8.0

Changelog: https://github.com/nbtk/momonga/releases/tag/v0.8.0
---
 pkgs/development/python-modules/momonga/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/momonga/default.nix b/pkgs/development/python-modules/momonga/default.nix
index 95faf75fa29f..b3dfbcd6e1d1 100644
--- a/pkgs/development/python-modules/momonga/default.nix
+++ b/pkgs/development/python-modules/momonga/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "momonga";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nbtk";
     repo = "momonga";
     tag = "v${version}";
-    hash = "sha256-3Ngm30Bo6hKeLLAOMyYxcgfiwOIessi5S0BB92Ye/rM=";
+    hash = "sha256-xbchez4lYNKhO//WjTK9rB9yU37Mx6MJsTmdYcj2JpY=";
   };
 
   build-system = [ setuptools ];
