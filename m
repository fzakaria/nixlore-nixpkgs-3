From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.executorch: 1.6.0 -> 1.7.0
Date: Tue, 29 Dec 2026 18:49:57 +0000
Message-ID: <609061.patch.4a5ea1baad57@nixpkgs.nixlore.dev>
In-Reply-To: <609061@nixpkgs.nixlore.dev>
References: <609061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609061/commits/4a5ea1baad574a14ad7793a29e517044c45f11cc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.6.0...v1.7.0

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.7.0
---
 pkgs/development/python-modules/executorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 9ea70d69932c..a01318a2cb32 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -69,7 +69,7 @@ let
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "executorch";
-  version = "1.6.0";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -82,7 +82,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-ypN2/wHsL6wNcw7ra/bq10sraR1CVkXGljUk3XIcs8M=";
+    hash = "sha256-foq3t2s5nT1z6D3vb7GJt37xVLMyxcEBTVVg8jA1XnQ=";
   };
 
   postPatch =
