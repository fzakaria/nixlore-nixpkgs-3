From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward: 2.15.1 -> 2.16.0
Date: Thu, 24 Dec 2026 16:18:14 +0000
Message-ID: <606968.patch.850436361de2@nixpkgs.nixlore.dev>
In-Reply-To: <606968@nixpkgs.nixlore.dev>
References: <606968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606968/commits/850436361de2eee2baae486692ace3f627ab32eb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/awkward/compare/v2.15.1...v2.16.0

Changelog: https://github.com/scikit-hep/awkward/releases/tag/v2.16.0
---
 pkgs/development/python-modules/awkward/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 13183c88f57e..3dc4aadeb7e4 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "awkward";
-  version = "2.15.1";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xRk+OCkEZsYD/CPcY8JKoL3YsdCXbCXgcl7nmMG7a3w=";
+    hash = "sha256-jL+n6FetGkyu0rg95CrYQ7UisObuz9J/claYxUp2CxM=";
   };
 
   build-system = [
