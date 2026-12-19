From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.dsmr-parser: 1.11.3 -> 1.13.0
Date: Sat, 19 Dec 2026 09:40:04 +0000
Message-ID: <604580.patch.cb608baa9e30@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/cb608baa9e30946959e56493e27794440ef03306
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ndokter/dsmr_parser/compare/v1.11.3...v1.13.0

Changelog: https://github.com/ndokter/dsmr_parser/releases/tag/v1.13.0
---
 pkgs/development/python-modules/dsmr-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsmr-parser/default.nix b/pkgs/development/python-modules/dsmr-parser/default.nix
index b226f31e0ee2..32941eb575ec 100644
--- a/pkgs/development/python-modules/dsmr-parser/default.nix
+++ b/pkgs/development/python-modules/dsmr-parser/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dsmr-parser";
-  version = "1.11.3";
+  version = "1.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndokter";
     repo = "dsmr_parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eL3kyfJY+/PKjWMoRj4dYLMd9AgNP/TUArZDmdBf0Fc=";
+    hash = "sha256-E9LWsri1Tf1mOxDdUzlgBz/98/GimB+q9Xg0XyYVKMg=";
   };
 
   pythonRelaxDeps = [ "dlms_cosem" ];
