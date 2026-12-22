From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 2.3.27 -> 2.3.32
Date: Tue, 22 Dec 2026 08:28:01 +0000
Message-ID: <605912.patch.7b640ca1ac1e@nixpkgs.nixlore.dev>
In-Reply-To: <605912@nixpkgs.nixlore.dev>
References: <605912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605912/commits/7b640ca1ac1ea929068550a670f563debb314cfc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AnswerDotAI/fastcore/compare/2.3.27...2.3.32

Changelog: https://github.com/AnswerDotAI/fastcore/blob/2.3.32/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index ae61eb19f5cb..59e3a68f6019 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastcore";
-  version = "2.3.27";
+  version = "2.3.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnswerDotAI";
     repo = "fastcore";
     tag = finalAttrs.version;
-    hash = "sha256-ITAK0ShZRMhD/Sa+CoD0Gzq86ZMl47NR05z1Pj/7ODg=";
+    hash = "sha256-z5KEhuXwUadria/OChVG2JFgc6NOlVW4SPJxg4wWt04=";
   };
 
   build-system = [ setuptools ];
