From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.validate-pyproject-schema-store: 2026.12.29 -> 2026.12.30
Date: Sat, 02 Jan 2027 14:10:58 +0000
Message-ID: <610635.patch.51220f79c587@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/51220f79c587c8f056a8933df7b2653d10596998
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henryiii/validate-pyproject-schema-store/compare/2026.12.29...2026.12.30

Changelog: https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/2026.12.30
---
 .../validate-pyproject-schema-store/default.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
index 569f7b01e956..9136b0914d45 100644
--- a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "validate-pyproject-schema-store";
-  version = "2026.12.29";
+  version = "2026.12.30";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "henryiii";
     repo = "validate-pyproject-schema-store";
     tag = finalAttrs.version;
-    hash = "sha256-kH9jBxqseRT+liFiD3tQIEypJBpIC+oCz4/E/NJE5iQ=";
+    hash = "sha256-QbmAV3iCJaHn4r4Pds8r3kDwR+QzOrSVFuY+izAXjtc=";
   };
 
   build-system = [ hatchling ];
