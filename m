From: "Dzmitry Sudnik" <dev.Sudnik.Dzmitry@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: pytest: 3.7.4 -> 3.8.1
Date: Wed, 07 Nov 2018 03:23:04 +0000
Message-ID: <49852.patch.2765bb4b8fad@nixpkgs.nixlore.dev>
In-Reply-To: <49852@nixpkgs.nixlore.dev>
References: <49852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49852/commits/2765bb4b8fad7fe053600ca444dda0fae9a7266f
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index cdfdb8a64c95..2910e6262653 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -3,7 +3,7 @@
 , atomicwrites, mock, writeText, pathlib2
 }:
 buildPythonPackage rec {
-  version = "3.7.4";
+  version = "3.8.1";
   pname = "pytest";
 
   preCheck = ''
@@ -13,7 +13,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2d7c49e931316cc7d1638a3e5f54f5d7b4e5225972b3c9838f3584788d27f349";
+    sha256 = "95529588ff4e85114a0b0ad8e9cf0131ca47d46b28230e25366c5aba66b1d854";
   };
 
   checkInputs = [ hypothesis mock ];
