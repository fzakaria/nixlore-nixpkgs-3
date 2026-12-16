From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.41 -> 2.5.42
Date: Wed, 16 Dec 2026 10:33:06 +0000
Message-ID: <603143.patch.4fa9e9f0cce9@nixpkgs.nixlore.dev>
In-Reply-To: <603143@nixpkgs.nixlore.dev>
References: <603143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603143/commits/4fa9e9f0cce94c2f0fb23c3bf85a8a9a9e661bb3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.41...2.5.42

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.42
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 3276d8b6095b..d69fa07e03a8 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.41";
+  version = "2.5.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-T1M5VGEe2+AwZ6be4FCTs7WdUp0SSDvO8XETSj2a/NU=";
+    hash = "sha256-gyuCmJpndkw5dHZAe3MyR0vCS+kOxDHjz7FmgwVOVxo=";
   };
 
   build-system = [
