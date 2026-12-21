From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/49] python3Packages.publicsuffixlist: 1.1.2.20261218 -> 1.1.2.20261220
Date: Mon, 21 Dec 2026 09:32:19 +0000
Message-ID: <605404.patch.2e1b138f52c8@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/2e1b138f52c8d842214fd4cbd3122b74cc2f63cb
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261220-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 6e2246cd95ef..11689277c618 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261218";
+  version = "1.1.2.20261220";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-ucxPgmE753yJtPHKPFPiVdKRkuV+Nisv573Yrv/fRpo=";
+    hash = "sha256-4uyEu26Y6TnjOczoNaUuyK258ezYKB3RLlJo33FWNVU=";
   };
 
   postPatch = ''
