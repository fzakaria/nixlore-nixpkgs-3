From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261220 -> 1.1.2.20261224
Date: Fri, 25 Dec 2026 08:52:14 +0000
Message-ID: <607148.patch.90c6533f64b6@nixpkgs.nixlore.dev>
In-Reply-To: <607148@nixpkgs.nixlore.dev>
References: <607148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607148/commits/90c6533f64b6e2ca6f6fa72f0073b9ea337a843b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261224-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 11689277c618..3e49ebf97049 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261220";
+  version = "1.1.2.20261224";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-4uyEu26Y6TnjOczoNaUuyK258ezYKB3RLlJo33FWNVU=";
+    hash = "sha256-7/DdJ7c4HCfkIbsnMaeC7MljX8+cgushhz59uUIgx9Q=";
   };
 
   postPatch = ''
