From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flowjax: 18.0.0 -> 19.2.1
Date: Sun, 27 Dec 2026 15:27:07 +0000
Message-ID: <608098.patch.f57e0c65916c@nixpkgs.nixlore.dev>
In-Reply-To: <608098@nixpkgs.nixlore.dev>
References: <608098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608098/commits/f57e0c65916cd53cb20575d4ef50f358504df60c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielward27/flowjax/compare/v18.0.0...v19.2.1

Changelog: https://github.com/danielward27/flowjax/releases/tag/v19.2.1
---
 pkgs/development/python-modules/flowjax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flowjax/default.nix b/pkgs/development/python-modules/flowjax/default.nix
index b7d66bd711a6..b922282f87b9 100644
--- a/pkgs/development/python-modules/flowjax/default.nix
+++ b/pkgs/development/python-modules/flowjax/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flowjax";
-  version = "18.0.0";
+  version = "19.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "flowjax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c7KuU5SQe3NIkcYCRHJXk2dkAWUXp6l37nci5qX1s38=";
+    hash = "sha256-9i6MTDi2Iu1RIsFJWnR8xptXWKWn4cPiDh9FUfrY3uA=";
   };
 
   build-system = [
