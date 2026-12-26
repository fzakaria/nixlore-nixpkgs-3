From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentype-feature-freezer: 1.32.4 -> 1.32.5
Date: Sat, 26 Dec 2026 03:26:27 +0000
Message-ID: <607490.patch.558dcde11641@nixpkgs.nixlore.dev>
In-Reply-To: <607490@nixpkgs.nixlore.dev>
References: <607490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607490/commits/558dcde116412a9b86e3322b3dc04305ca427749
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentype-feature-freezer/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
index 64b3aeb19c92..f6a6b1ac5207 100644
--- a/pkgs/development/python-modules/opentype-feature-freezer/default.nix
+++ b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "opentype-feature-freezer";
-  version = "1.32.4";
+  version = "1.32.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twardoch";
     repo = "fonttools-opentype-feature-freezer";
     tag = "v${version}";
-    hash = "sha256-KfNHi4LPKSvRWivBcyP5JZWbn6bAB+ccmmvIf05bAUc=";
+    hash = "sha256-Vcj+WEsB2EFw047svzRb9IGX0spT4BpAUH+By4+gqFs=";
   };
 
   build-system = [
