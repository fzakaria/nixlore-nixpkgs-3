From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sc-im: 0.8.5 -> 0.8.6
Date: Wed, 30 Dec 2026 01:56:01 +0000
Message-ID: <609240.patch.272e50e96000@nixpkgs.nixlore.dev>
In-Reply-To: <609240@nixpkgs.nixlore.dev>
References: <609240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609240/commits/272e50e96000ef05b3baf6dd912c17c3b159d009
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/andmarti1424/sc-im/compare/v0.8.5...v0.8.6

Changelog: https://github.com/andmarti1424/sc-im/blob/v0.8.6/CHANGES
---
 pkgs/by-name/sc/sc-im/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/sc-im/package.nix b/pkgs/by-name/sc/sc-im/package.nix
index cbfc5c281ea0..15141e57e3a0 100644
--- a/pkgs/by-name/sc/sc-im/package.nix
+++ b/pkgs/by-name/sc/sc-im/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sc-im";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "andmarti1424";
     repo = "sc-im";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-V2XwzZwn+plMxQuTCYxbeTaqdud69z77oMDDDi+7Jw0=";
+    sha256 = "sha256-mFJV5iUGM+6FJQ3YS8mpOEb7r5w6lNQ+zUH+J45Tc3s=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
