From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.191.0 -> 1.192.0
Date: Mon, 28 Dec 2026 14:15:51 +0000
Message-ID: <608510.patch.a1ccd539d04a@nixpkgs.nixlore.dev>
In-Reply-To: <608510@nixpkgs.nixlore.dev>
References: <608510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608510/commits/a1ccd539d04a4c4185de094fe10976e2c8ffbdaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.191.0...v1.192.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.192.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 5f742a41b0c6..4d800da972bc 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.191.0";
+  version = "1.192.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nxVgh+JLhmwGHYnVnrJbDOfaF0d9bCuWTOYdTrJJpOA=";
+    hash = "sha256-y8FTbwk+s6L1KtbA0hA997fF5CyKydf1HMazJXff93w=";
   };
 
-  vendorHash = "sha256-xJ0t56TQsi2STJVvWHGsDecjYDURBcULLZ/sX+H02l8=";
+  vendorHash = "sha256-OhVglbCS9IOXzkz6o6WrVFe4KzrSQdxTzpUYzNojHTQ=";
 
   env.CGO_ENABLED = 0;
 
