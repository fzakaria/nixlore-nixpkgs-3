From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python: testtools: 1.8.0 -> 1.8.1
Date: Sun, 14 Jan 2018 00:02:08 +0000
Message-ID: <33844.patch.78feea98616c@nixpkgs.nixlore.dev>
In-Reply-To: <33844@nixpkgs.nixlore.dev>
References: <33844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33844/commits/78feea98616c733919d34b767d3433b23943dc33
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testtools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index d1f3a5feeaaa..123d05e3a65c 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "testtools";
-  version = "1.8.0";
+  version = "1.8.1";
   name = "${pname}-${version}";
 
   # Python 2 only judging from SyntaxError
@@ -20,7 +20,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "15yxz8d70iy1b1x6gd7spvblq0mjxjardl4vnaqasxafzc069zca";
+    sha256 = "155ed29086e48156519e15f7801b702c15ba34d8700d80ba606101f448a3839f";
   };
 
   propagatedBuildInputs = [ pbr python_mimeparse extras lxml unittest2 ];
