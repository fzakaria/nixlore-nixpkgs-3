From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python3Packages.timm: 1.0.32 -> 1.1.0
Date: Sat, 02 Jan 2027 05:25:04 +0000
Message-ID: <610441.patch.51065dd8add1@nixpkgs.nixlore.dev>
In-Reply-To: <610441@nixpkgs.nixlore.dev>
References: <610441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610441/commits/51065dd8add12da7528f4458581c7f6b4080788a
X-GitHub-Login: R1n4eu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/v1.0.32...v1.1.0

Changelog: https://github.com/huggingface/pytorch-image-models/blob/refs/tags/v1.1.0/README.md#whats-new
---
 pkgs/development/python-modules/timm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index b4b235d3310e..16ea01ef271b 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timm";
-  version = "1.0.32";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EneVMWgKiDkZdr17owlzTiNxp312HfhXRdIgTKyGHUQ=";
+    hash = "sha256-8z+O9gJKG6385nNqmdMoIXltixhQvKM3azGBlFGTawE=";
   };
 
   postPatch =
