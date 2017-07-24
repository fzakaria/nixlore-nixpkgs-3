From: "Patrick Callahan" <patrick.callahan@sigfig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.yapf: 0.11.0 -> 0.16.3
Date: Mon, 24 Jul 2017 18:22:30 +0000
Message-ID: <27620.patch.251043e89d5a@nixpkgs.nixlore.dev>
In-Reply-To: <27620@nixpkgs.nixlore.dev>
References: <27620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27620/commits/251043e89d5a40db541235e0d15c9d42c43ff0a6
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yapf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
index b7f9d7139278..86ef792a437c 100644
--- a/pkgs/development/python-modules/yapf/default.nix
+++ b/pkgs/development/python-modules/yapf/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "yapf";
-  version = "0.11.0";
+  version = "0.16.3";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "14kb9gxw39zhvrijhp066b4bm6bgv35iw56c394y4dyczpha0dij";
+    sha256 = "1qxq41y65saljw0jk5fzinvynr9fhwzqcjsxxs8bn78in073x7a2";
   };
 
   meta = with stdenv.lib; {
