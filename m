From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinygrad: 0.14.0 -> 0.15.0
Date: Sat, 26 Dec 2026 09:53:59 +0000
Message-ID: <607577.patch.f8e7f4425169@nixpkgs.nixlore.dev>
In-Reply-To: <607577@nixpkgs.nixlore.dev>
References: <607577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607577/commits/f8e7f44251695b87b2f24b9665fe37bb262f4095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinygrad/tinygrad/compare/v0.14.0...v0.15.0

Changelog: https://github.com/tinygrad/tinygrad/releases/tag/v0.15.0
---
 pkgs/development/python-modules/tinygrad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 7d5916bdff47..f34ac5842997 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -60,14 +60,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tinygrad";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinygrad";
     repo = "tinygrad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oiLzxSc+gpECQMjteI9q/CBI+fRopsm67tqR2pwz18U=";
+    hash = "sha256-ZQzJ/B/1JZYT1bdFP6GYSSLbsDwvgJ0YHUzsAEfkLL4=";
   };
 
   patches =
