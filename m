From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/39] pythonPackages.zope_testrunner: 4.4.3 -> 4.4.10
Date: Tue, 17 Nov 2015 10:53:39 +0000
Message-ID: <11086.patch.64b5e1ce923a@nixpkgs.nixlore.dev>
In-Reply-To: <11086@nixpkgs.nixlore.dev>
References: <11086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11086/commits/64b5e1ce923a4c78cbd96e2f720e37e5aca9dfdb
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b25c9f624565..17a66033ca4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19679,11 +19679,11 @@ let
 
   zope_testrunner = buildPythonPackage rec {
     name = "zope.testrunner-${version}";
-    version = "4.4.3";
+    version = "4.4.10";
 
     src = pkgs.fetchurl {
       url = "http://pypi.python.org/packages/source/z/zope.testrunner/${name}.zip";
-      sha256 = "1dwk35kg0bmj2lzp4fd2bgp6dv64q5sda09bf0y8j63y53vqbsw8";
+      sha256 = "1w09wbqiqmq6hvrammi4fzc7fr129v63gdnzlk4qi2b1xy5qpqab";
     };
 
     propagatedBuildInputs = with self; [ zope_interface zope_exceptions zope_testing six ] ++ optional (!python.is_py3k or false) subunit;
