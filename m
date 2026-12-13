From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.galois: 0.4.12 -> 0.5.1
Date: Sun, 13 Dec 2026 04:10:25 +0000
Message-ID: <601665.patch.35db4460aba0@nixpkgs.nixlore.dev>
In-Reply-To: <601665@nixpkgs.nixlore.dev>
References: <601665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601665/commits/35db4460aba099ab8b9b4bb17cb16c856db9ea14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/galois/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/galois/default.nix b/pkgs/development/python-modules/galois/default.nix
index 548553c72b73..3dbd45286dc4 100644
--- a/pkgs/development/python-modules/galois/default.nix
+++ b/pkgs/development/python-modules/galois/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "galois";
-  version = "0.4.12";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mhostetter";
     repo = "galois";
     tag = "v${version}";
-    hash = "sha256-52JzdKBbPDhrCG826k38EeWBdEs6T1BI+M8zGqvePP8=";
+    hash = "sha256-+nZAKBEGNA/fuDpzZJM/6FqXuCCMYOntVBI0GZjkTx4=";
   };
 
   pythonRelaxDeps = [
