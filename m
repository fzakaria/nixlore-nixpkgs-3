From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.forecast-solar: 6.0.0 -> 6.1.0
Date: Sat, 26 Dec 2026 04:08:28 +0000
Message-ID: <607499.patch.90ad6c4d43c3@nixpkgs.nixlore.dev>
In-Reply-To: <607499@nixpkgs.nixlore.dev>
References: <607499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607499/commits/90ad6c4d43c39645a6bef6b226a493d175889b26
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/forecast_solar/compare/v6.0.0...v6.1.0

Changelog: https://github.com/home-assistant-libs/forecast_solar/releases/tag/v6.1.0
---
 pkgs/development/python-modules/forecast-solar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index 9209549a1c3a..91478d807247 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "forecast-solar";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "forecast_solar";
     tag = "v${version}";
-    hash = "sha256-7UOkk4u4fSRyNEH9dA0qQxNZQjIIVqrnOnNOEQB1mYc=";
+    hash = "sha256-vRISC/LoP3Lv9/DcB+Unfsy6nxSoBrFjR1ZI4AqcKzc=";
   };
 
   build-system = [ uv-build ];
