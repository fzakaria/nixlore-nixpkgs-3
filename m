From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.boto3-stubs: 1.45.5 -> 1.45.6
Date: Tue, 22 Dec 2026 16:43:05 +0000
Message-ID: <606026.patch.fa70c8e3cd56@nixpkgs.nixlore.dev>
In-Reply-To: <606026@nixpkgs.nixlore.dev>
References: <606026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606026/commits/fa70c8e3cd56089449751d298642fde8ffc99b76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 36ca9acdefcd..dae49373fb14 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.45.5";
+  version = "1.45.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-pqrRwcvB6vKXIHL8En1U1K/9/X8SNMZ2LexlhKNscac=";
+    hash = "sha256-7h9jHQPT0Acq45XLQckTxdT1WnVKVELiKCjrXc+XXUA=";
   };
 
   build-system = [ setuptools ];
