From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.190.0 -> 1.191.0
Date: Fri, 25 Dec 2026 08:59:59 +0000
Message-ID: <607151.patch.f2e5969fe100@nixpkgs.nixlore.dev>
In-Reply-To: <607151@nixpkgs.nixlore.dev>
References: <607151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607151/commits/f2e5969fe100a15ae6aa5182e1450235e6f1a4fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.190.0...v1.191.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.191.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 1b888eb7506a..5f742a41b0c6 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,16 +10,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.190.0";
+  version = "1.191.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gzLuRz/S/TgGlPRRPrRoPAlLj07uNt2SGbn0DFLCOhY=";
+    hash = "sha256-nxVgh+JLhmwGHYnVnrJbDOfaF0d9bCuWTOYdTrJJpOA=";
   };
 
-  vendorHash = "sha256-DKVmWARwAAYQHRrN/sOqW4jEUNwMHiJanai+OR8LaEc=";
+  vendorHash = "sha256-xJ0t56TQsi2STJVvWHGsDecjYDURBcULLZ/sX+H02l8=";
 
   env.CGO_ENABLED = 0;
 
