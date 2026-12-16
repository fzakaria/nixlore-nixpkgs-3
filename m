From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.41 -> 2.5.43
Date: Wed, 16 Dec 2026 10:33:06 +0000
Message-ID: <603143.patch.47e87a26b5a7@nixpkgs.nixlore.dev>
In-Reply-To: <603143@nixpkgs.nixlore.dev>
References: <603143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603143/commits/47e87a26b5a7ea8eeb2047483239592842bebc86
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.41...2.5.43

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.43
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 3276d8b6095b..5c1a83b1300a 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.41";
+  version = "2.5.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-T1M5VGEe2+AwZ6be4FCTs7WdUp0SSDvO8XETSj2a/NU=";
+    hash = "sha256-Ufx5VeLv5eE+NKLnMInFUMeY+rJP4l4crarz6iH1OiQ=";
   };
 
   build-system = [
