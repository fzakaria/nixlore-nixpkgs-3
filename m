From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyclopts: 5.7.6 -> 5.9.0
Date: Wed, 23 Dec 2026 20:33:04 +0000
Message-ID: <606624.patch.0296a966d15a@nixpkgs.nixlore.dev>
In-Reply-To: <606624@nixpkgs.nixlore.dev>
References: <606624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606624/commits/0296a966d15a36962bf9a83763c97ce34e8581b3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BrianPugh/cyclopts/compare/v5.7.6...v5.9.0

Changelog: https://github.com/BrianPugh/cyclopts/releases/tag/v5.9.0
---
 pkgs/development/python-modules/cyclopts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
index 9436490f39eb..96805711260b 100644
--- a/pkgs/development/python-modules/cyclopts/default.nix
+++ b/pkgs/development/python-modules/cyclopts/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyclopts";
-  version = "5.7.6";
+  version = "5.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "cyclopts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JwBkHHge1c5HoftV1q/fKsyvvFWCCisnB2ZFufUHTtI=";
+    hash = "sha256-NhT/WA3dG+lSg4TF15d/dz2OwX3iCd/iYUM5hxDamO0=";
   };
 
   pythonRelaxDeps = [ "rich-rst" ];
