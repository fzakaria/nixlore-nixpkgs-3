From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-roborock: 7.26.1 -> 7.41.0
Date: Thu, 17 Dec 2026 07:38:36 +0000
Message-ID: <603555.patch.fd9ce1289551@nixpkgs.nixlore.dev>
In-Reply-To: <603555@nixpkgs.nixlore.dev>
References: <603555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603555/commits/fd9ce1289551b896ea2e657b01234fc73208cf16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.26.1...v7.41.0

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.41.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index 818ef652747a..8c165fb5e586 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.26.1";
+  version = "7.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4PHNnlFauzD8SAQ/OYTszAdH5BEjcjFBkavasSr7diI=";
+    hash = "sha256-vVMX15+lFxFlTa7DzniyrFFRtZvtehhpoeNJFN6H2o8=";
   };
 
   build-system = [ hatchling ];
