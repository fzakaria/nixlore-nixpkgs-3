From: "Philipp Middendorf" <middendorf@plapadoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sortedcontainers: 2.0.5 -> 2.1.0
Date: Tue, 19 Feb 2019 07:39:36 +0000
Message-ID: <56036.patch.55a6f8be1535@nixpkgs.nixlore.dev>
In-Reply-To: <56036@nixpkgs.nixlore.dev>
References: <56036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56036/commits/55a6f8be1535f187e2fb6fa585ae31c2102c6242
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sortedcontainers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sortedcontainers/default.nix b/pkgs/development/python-modules/sortedcontainers/default.nix
index 5362e0b00375..c9983367add7 100644
--- a/pkgs/development/python-modules/sortedcontainers/default.nix
+++ b/pkgs/development/python-modules/sortedcontainers/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "sortedcontainers";
-  version = "2.0.5";
+  version = "2.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b74f2756fb5e23512572cc76f0fe0832fd86310f77dfee54335a35fb33f6b950";
+    sha256 = "0fm0w5id2yhqld95hg2m636vjgkz377rvgdfqaxc25vbylr9lklp";
   };
 
   # pypi tarball does not come with tests
