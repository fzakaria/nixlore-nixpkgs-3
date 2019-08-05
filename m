From: "Chris Hodapp" <hodapp87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python*Packages.msgpack-numpy: Update wrong description
Date: Mon, 05 Aug 2019 22:16:51 +0000
Message-ID: <66130.patch.eb69c899e8fb@nixpkgs.nixlore.dev>
In-Reply-To: <66130@nixpkgs.nixlore.dev>
References: <66130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66130/commits/eb69c899e8fbe1299981f232594ece51f5a07d3e
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msgpack-numpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/msgpack-numpy/default.nix b/pkgs/development/python-modules/msgpack-numpy/default.nix
index 45b64355e45b..c23f0b6572eb 100644
--- a/pkgs/development/python-modules/msgpack-numpy/default.nix
+++ b/pkgs/development/python-modules/msgpack-numpy/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "Practical Machine Learning for NLP in Python";
+    description = "Numpy data type serialization using msgpack";
     homepage = https://github.com/lebedov/msgpack-numpy;
     license = licenses.bsd3;
     maintainers = with maintainers; [ aborsu ];
