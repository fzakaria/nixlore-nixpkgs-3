From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.karton-core: 6.1.2 -> 6.2.0
Date: Fri, 01 Jan 2027 23:55:42 +0000
Message-ID: <610364.patch.281d36c4c7bb@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/281d36c4c7bb9840b89c68ceef1ad54ed86635fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CERT-Polska/karton/compare/v6.1.2...v6.2.0

Changelog: https://github.com/CERT-Polska/karton/releases/tag/v6.2.0
---
 pkgs/development/python-modules/karton-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
index d77968acc9d5..a87abe5e93a2 100644
--- a/pkgs/development/python-modules/karton-core/default.nix
+++ b/pkgs/development/python-modules/karton-core/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "karton-core";
-  version = "6.1.2";
+  version = "6.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-misk1DzsyOCFi4So+eV2JIieaja2K0F4cSbiIFLTSII=";
+    hash = "sha256-CYTPLr470/gjrhoL1W5FekHagb9oeNFrXEWCq34l4lA=";
   };
 
   build-system = [ setuptools ];
