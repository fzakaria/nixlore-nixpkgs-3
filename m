From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-metadata: 1.21.0 -> 1.22.0
Date: Sun, 27 Dec 2026 08:51:32 +0000
Message-ID: <607962.patch.09977d713764@nixpkgs.nixlore.dev>
In-Reply-To: <607962@nixpkgs.nixlore.dev>
References: <607962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607962/commits/09977d71376428a832729a02bf2bc29653521877
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/metadata/compare/v1.21.0...v1.22.0

Changelog: https://github.com/tensorflow/metadata/releases/tag/v1.22.0
---
 .../python-modules/tensorflow-metadata/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-metadata/default.nix b/pkgs/development/python-modules/tensorflow-metadata/default.nix
index 239bd572b029..10665e6b27fd 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/default.nix
+++ b/pkgs/development/python-modules/tensorflow-metadata/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensorflow-metadata";
-  version = "1.21.0";
+  version = "1.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "metadata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k+SJmR5n4S31wpSuMhJwrjJfX/Bow0QwLpw+TwRPS7U=";
+    hash = "sha256-J1CG0hMjkYxm+XHiLxBSZiOUdCeoqgRVeBnSDZ/lFns=";
   };
 
   patches = [ ./build.patch ];
