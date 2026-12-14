From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.librosa: 1.0.1 -> 1.1.0
Date: Mon, 14 Dec 2026 16:50:03 +0000
Message-ID: <602394.patch.b9bc9d619631@nixpkgs.nixlore.dev>
In-Reply-To: <602394@nixpkgs.nixlore.dev>
References: <602394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602394/commits/b9bc9d61963131dff28f8f4e944fbdd6a8e80bcd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/librosa/librosa/compare/1.0.1...1.1.0

Changelog: https://github.com/librosa/librosa/releases/tag/1.1.0
---
 pkgs/development/python-modules/librosa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 28cc809d6aec..c5e8f01cb398 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -33,7 +33,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "librosa";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     repo = "librosa";
     tag = finalAttrs.version;
     fetchSubmodules = true; # for test data
-    hash = "sha256-A3Pc33UMegFFe30H3J35+t5yKoVRGRV74VoWVUBDmy0=";
+    hash = "sha256-qfOdVyz06+5ferQc+9gvDLUOQ4tdYKyWHGd9mOjFT6Q=";
   };
 
   build-system = [ setuptools ];
