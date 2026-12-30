From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.43 -> 2.3.47
Date: Wed, 30 Dec 2026 10:57:45 +0000
Message-ID: <609387.patch.087dfde6cc6c@nixpkgs.nixlore.dev>
In-Reply-To: <609387@nixpkgs.nixlore.dev>
References: <609387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609387/commits/087dfde6cc6c5642330dc206f65f7ed8b97b90f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230105745.7_Auqnt-sXtS1KMVbuG2xdM532K6hSWZr10mueE6beE@z>

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.43...2.3.47

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.47/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index b11160254c86..b39a124f0038 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.43";
+  version = "2.3.47";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-xYNLBu3q/oN5WI0HAE0wCNb3A92AdktbRxXXQaDJTx4=";
+    hash = "sha256-432V0MG8pgIT/frYSr4cJvFr+7cvmGoZvizznh5KXsQ=";
   };
 
   build-system = [ setuptools ];
