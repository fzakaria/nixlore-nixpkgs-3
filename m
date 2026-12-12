From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.syrupy: 6.1.1 -> 7.0.4
Date: Sat, 12 Dec 2026 15:20:35 +0000
Message-ID: <601400.patch.58c2419b462c@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/58c2419b462c9428c459616b636fad22a4d0add9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152035.Nh5dlUlhlXChvq0f4RSfd4vaIrB-7jkSBwMWrEEe1so@z>

Diff: https://github.com/syrupy-project/syrupy/compare/v6.1.1...v7.0.4

Changelog: https://github.com/syrupy-project/syrupy/blob/v7.0.4/CHANGELOG.md
---
 pkgs/development/python-modules/syrupy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index d9ff97878d31..5238973d9854 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "syrupy";
-  version = "6.1.1";
+  version = "7.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+WuG0UDxbAIVci+/IfRqvKr4YM3ewzvEAtk6PEiBcpw=";
+    hash = "sha256-JGMT3YZATFmO+QUg+ZHmRfYAPmTc00ptSLtIWGMA+xU=";
   };
 
   build-system = [ hatchling ];
