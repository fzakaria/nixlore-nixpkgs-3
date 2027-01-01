From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rapidfuzz: 4.0.1 -> 4.1.0
Date: Fri, 01 Jan 2027 08:01:51 +0000
Message-ID: <610076.patch.4da0d633c5b9@nixpkgs.nixlore.dev>
In-Reply-To: <610076@nixpkgs.nixlore.dev>
References: <610076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610076/commits/4da0d633c5b9b3c617532633d3c21c91bf5cd649
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rapidfuzz/RapidFuzz/compare/v4.0.1...v4.1.0

Changelog: https://github.com/rapidfuzz/RapidFuzz/blob/v4.1.0/CHANGELOG.rst
---
 pkgs/development/python-modules/rapidfuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index b4a0b424905f..adda3a0118c2 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rapidfuzz";
-  version = "4.0.1";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "RapidFuzz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZofIos5Zy6STKgcLNpb5DQGFxTYG1SKF5xWwkGgEZM8=";
+    hash = "sha256-YKptk4FjtNR2Q+G399nUmiS/5A3LDTg5RkPUPe086KM=";
   };
 
   postPatch = ''
