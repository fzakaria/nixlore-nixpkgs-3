From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-modelopt: 0.48.0 -> 0.50.0dev
Date: Tue, 22 Dec 2026 23:59:05 +0000
Message-ID: <606211.patch.9eec18b520fa@nixpkgs.nixlore.dev>
In-Reply-To: <606211@nixpkgs.nixlore.dev>
References: <606211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606211/commits/9eec18b520faf4d7583bd05db380bd12635583c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/Model-Optimizer/compare/0.48.0...0.50.0dev

Changelog: https://github.com/NVIDIA/Model-Optimizer/blob/0.50.0dev/CHANGELOG.rst
---
 pkgs/development/python-modules/nvidia-modelopt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-modelopt/default.nix b/pkgs/development/python-modules/nvidia-modelopt/default.nix
index d05f4e049d82..826689044a8b 100644
--- a/pkgs/development/python-modules/nvidia-modelopt/default.nix
+++ b/pkgs/development/python-modules/nvidia-modelopt/default.nix
@@ -68,14 +68,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvidia-modelopt";
-  version = "0.48.0";
+  version = "0.50.0dev";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "Model-Optimizer";
     tag = finalAttrs.version;
-    hash = "sha256-yxG+FMxA0RS7BdaCclzQ/DyNBMXoAB9R1pKZpyrRXUc=";
+    hash = "sha256-ukW2IV9Bg9nTC1IUcjo2KeWic6fulhwOmoC3erT4LgE=";
   };
 
   patches = [
