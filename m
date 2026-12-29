From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.karton-core: 6.1.2 -> 6.2.0
Date: Tue, 29 Dec 2026 21:41:47 +0000
Message-ID: <609138.patch.281d36c4c7bb@nixpkgs.nixlore.dev>
In-Reply-To: <609138@nixpkgs.nixlore.dev>
References: <609138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609138/commits/281d36c4c7bb9840b89c68ceef1ad54ed86635fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229214147.OekenjI4i7ZgvjqWFZZ-JxYE0bIWeQPr5ENZARruLSk@z>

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
