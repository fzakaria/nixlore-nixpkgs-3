From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ohme: 1.9.3 -> 1.10.0
Date: Thu, 31 Dec 2026 13:30:00 +0000
Message-ID: <609833.patch.01a4584ff437@nixpkgs.nixlore.dev>
In-Reply-To: <609833@nixpkgs.nixlore.dev>
References: <609833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609833/commits/01a4584ff43748723f4bea9a8df0e1647f4c40b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dan-r/ohmepy/compare/v1.9.3...v1.10.0

Changelog: https://github.com/dan-r/ohmepy/releases/tag/v1.10.0
---
 pkgs/development/python-modules/ohme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ohme/default.nix b/pkgs/development/python-modules/ohme/default.nix
index 82fe5c63f253..e0f0005c79bc 100644
--- a/pkgs/development/python-modules/ohme/default.nix
+++ b/pkgs/development/python-modules/ohme/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ohme";
-  version = "1.9.3";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dan-r";
     repo = "ohmepy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uLEsE/Toe69Ncv9cl++oW62wxkN/ZHiDzJ5YyMX5ImQ=";
+    hash = "sha256-15gJxjHhEKPgm76KJaIRvIwMs1uta5bKh2lth4NYQc4=";
   };
 
   build-system = [ setuptools ];
