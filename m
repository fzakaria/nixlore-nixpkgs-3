From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.boto3-stubs: 1.45.6 -> 1.45.7
Date: Wed, 23 Dec 2026 20:17:27 +0000
Message-ID: <606609.patch.b40abe5a9b54@nixpkgs.nixlore.dev>
In-Reply-To: <606609@nixpkgs.nixlore.dev>
References: <606609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606609/commits/b40abe5a9b54057db66a255f742e817d388bb294
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index dae49373fb14..84d439d11be4 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.45.6";
+  version = "1.45.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-7h9jHQPT0Acq45XLQckTxdT1WnVKVELiKCjrXc+XXUA=";
+    hash = "sha256-9q+zcxFQpvkZbVA/sKjdAOrGwn3+741SJp5l7lNSY6A=";
   };
 
   build-system = [ setuptools ];
