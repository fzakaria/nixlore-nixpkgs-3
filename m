From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-ibm-models: 4.0.5 -> 4.0.6
Date: Mon, 28 Dec 2026 06:36:04 +0000
Message-ID: <608366.patch.c4e8a4260566@nixpkgs.nixlore.dev>
In-Reply-To: <608366@nixpkgs.nixlore.dev>
References: <608366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608366/commits/c4e8a426056612576e6ba1ea12bb1f789ed2c081
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/docling-ibm-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index 76fb356e85f3..8ce9d2105a86 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-ibm-models";
-  version = "4.0.5";
+  version = "4.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-ibm-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k8TYpe5bkMtfgZ4UARokkO9XJZ/K45WJKJF0FZosRck=";
+    hash = "sha256-GzsDJQrwJfFXjwxhnGVsDT1jJBsS3owzVoMbfFR8pz0=";
   };
 
   # No [build-system] table upstream, so it falls back to setuptools
