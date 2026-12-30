From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.boto3-stubs: 1.45.8 -> 1.45.10
Date: Wed, 30 Dec 2026 08:51:29 +0000
Message-ID: <609342.patch.44a64295372b@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/44a64295372b1c085f6178cb9e73267e1f5e81cd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 08ab07d87894..91f1d22d2ae8 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.45.8";
+  version = "1.45.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-tvbR7w8tXvmMvWzJ34/nJkKCkJMrwbjEctIOmwykj1I=";
+    hash = "sha256-M64FyWrb2vl5rp9bQCOkm47c20zKDS2dRVQXN5Qwxjo=";
   };
 
   build-system = [ setuptools ];
