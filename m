From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.9.3 -> 3.9.4
Date: Wed, 23 Dec 2026 01:39:21 +0000
Message-ID: <606239.patch.ca44e295d5fa@nixpkgs.nixlore.dev>
In-Reply-To: <606239@nixpkgs.nixlore.dev>
References: <606239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606239/commits/ca44e295d5faf2b1988b361e746247198b551bae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.9.3...v3.9.4

Changelog: https://github.com/Kozea/Radicale/releases/tag/v3.9.4
---
 pkgs/by-name/ra/radicale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index c07e9890434a..0c66f66d867e 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.9.3";
+  version = "3.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wqnumb/i25CWFYi2LA7YE2phosOzESHzZge7+RAQk84=";
+    hash = "sha256-Vzpydx9o43YF3Ra/Fp1oJniZQZ62/eFA23IA4V+MOr0=";
   };
 
   build-system = with python3.pkgs; [
