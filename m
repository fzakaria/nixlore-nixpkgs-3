From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/81] python3Packages.validate-pyproject-schema-store: 2026.12.15 -> 2026.12.24
Date: Sat, 26 Dec 2026 17:02:44 +0000
Message-ID: <607698.patch.bbac13f3bed2@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/bbac13f3bed2ecfd403cabb59e52368269523145
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.15...2026.12.24

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.24
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 5806ecd7593c..ee2f0de66846 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.15";
+  version = "2026.12.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-5EE6JtoBejGtpxCSoaM2RAPJo6XnwQX5gwCQuaSKxvU=";
+    hash = "sha256-j+W93xI3bMZmoMm7c2RGDRn/NcW70L63vCLURmEt2uE=";
   };
 
   build-system = [ hatchling ];
