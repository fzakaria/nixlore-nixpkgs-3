From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.indexed-bzip2: 1.6.0 -> 2.1.0
Date: Thu, 24 Dec 2026 15:27:45 +0000
Message-ID: <606953.patch.354423e35a73@nixpkgs.nixlore.dev>
In-Reply-To: <606953@nixpkgs.nixlore.dev>
References: <606953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606953/commits/354423e35a73aea2d394849795815cc6726c22af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/indexed-bzip2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/indexed-bzip2/default.nix b/pkgs/development/python-modules/indexed-bzip2/default.nix
index 7f11176f0841..ef44fb00da3f 100644
--- a/pkgs/development/python-modules/indexed-bzip2/default.nix
+++ b/pkgs/development/python-modules/indexed-bzip2/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "indexed_bzip2";
-  version = "1.6.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3HUiigZR91/nbOAMOuSHGcPtqkkEaj3VepyMhmKOHpI=";
+    hash = "sha256-vQC22lweicOjvo16iMbI8OS6ux05PtpWyz3BU3WBRg8=";
   };
 
   nativeBuildInputs = [
