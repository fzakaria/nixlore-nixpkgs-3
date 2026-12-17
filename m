From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yte: 1.9.4 -> 1.9.5
Date: Thu, 17 Dec 2026 07:31:11 +0000
Message-ID: <603545.patch.9e10b954501e@nixpkgs.nixlore.dev>
In-Reply-To: <603545@nixpkgs.nixlore.dev>
References: <603545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603545/commits/9e10b954501ea4b1ae516ef5f4c737360d6894c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yte-template-engine/yte/compare/v1.9.4...v1.9.5

Changelog: https://github.com/yte-template-engine/yte/blob/v1.9.5/CHANGELOG.md
---
 pkgs/development/python-modules/yte/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yte/default.nix b/pkgs/development/python-modules/yte/default.nix
index 743a7c67396b..466bd94e9bd5 100644
--- a/pkgs/development/python-modules/yte/default.nix
+++ b/pkgs/development/python-modules/yte/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yte";
-  version = "1.9.4";
+  version = "1.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yte-template-engine";
     repo = "yte";
     tag = "v${version}";
-    hash = "sha256-TpY13HYBZ4qL2W6sPdoM+bpHcEOi0rwubCbFa4zm2I0=";
+    hash = "sha256-8iThmrzIDIVJ5K+bk+x9J2NBkOR5se9t8WWT/DJRisA=";
   };
 
   build-system = [ uv-build ];
