From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.fastcore: 2.3.43 -> 2.3.47
Date: Fri, 01 Jan 2027 23:55:44 +0000
Message-ID: <610364.patch.087dfde6cc6c@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/087dfde6cc6c5642330dc206f65f7ed8b97b90f9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
