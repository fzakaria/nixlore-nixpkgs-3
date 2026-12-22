From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indexed-bzip2: 1.6.0 -> 2.1.0
Date: Tue, 22 Dec 2026 13:42:12 +0000
Message-ID: <605983.patch.f6338aa89b5a@nixpkgs.nixlore.dev>
In-Reply-To: <605983@nixpkgs.nixlore.dev>
References: <605983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605983/commits/f6338aa89b5a94cb91fb5ecc9a3479b3f7103918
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
