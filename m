From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.allure-python-commons-test: 2.16.2 -> 2.17.0
Date: Thu, 31 Dec 2026 20:13:39 +0000
Message-ID: <609936.patch.b6f7ff864be9@nixpkgs.nixlore.dev>
In-Reply-To: <609936@nixpkgs.nixlore.dev>
References: <609936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609936/commits/b6f7ff864be9a852f10e6d34f41cb526a5de1f4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/allure-python-commons-test/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/allure-python-commons-test/default.nix b/pkgs/development/python-modules/allure-python-commons-test/default.nix
index f05f1cacd62f..fbacc74965bc 100644
--- a/pkgs/development/python-modules/allure-python-commons-test/default.nix
+++ b/pkgs/development/python-modules/allure-python-commons-test/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "allure-python-commons-test";
-  version = "2.16.2";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "allure_python_commons_test";
     inherit version;
-    hash = "sha256-2W2kmIWF6vgPRKKDwK+/jhnQk8LZoe710U0iqmQnKaE=";
+    hash = "sha256-mXG0KsLEcvSn5Gzhh4z4VHqgOg2h+BCG5+QwYRZIjSk=";
   };
 
   postPatch = ''
