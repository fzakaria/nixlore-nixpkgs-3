From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.boto3-stubs: 1.45.10 -> 1.45.11
Date: Sat, 02 Jan 2027 14:11:16 +0000
Message-ID: <610635.patch.402d661813f0@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/402d661813f0a6d5b903baf6fe5ed9a7b50d781e
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 91f1d22d2ae8..7886cecfd913 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.45.10";
+  version = "1.45.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-M64FyWrb2vl5rp9bQCOkm47c20zKDS2dRVQXN5Qwxjo=";
+    hash = "sha256-H1OF9MZygepkb/xHR/PSqJK/qQI2S7qvdlbX0yyiCYk=";
   };
 
   build-system = [ setuptools ];
