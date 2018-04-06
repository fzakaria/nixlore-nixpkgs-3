From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: 3.5.1 -> 3.5.2
Date: Fri, 06 Apr 2018 11:57:47 +0000
Message-ID: <38508.patch.945eb861675a@nixpkgs.nixlore.dev>
In-Reply-To: <38508@nixpkgs.nixlore.dev>
References: <38508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38508/commits/945eb861675ab7db8083c29098a20f11153d4dc9
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/platformio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/platformio/default.nix b/pkgs/development/python-modules/platformio/default.nix
index 01d47b458606..e7d9001c836d 100644
--- a/pkgs/development/python-modules/platformio/default.nix
+++ b/pkgs/development/python-modules/platformio/default.nix
@@ -9,12 +9,12 @@ buildPythonPackage rec {
   disabled = isPy3k || isPyPy;
 
   pname = "platformio";
-  version="3.5.1";
+  version="3.5.2";
   name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0cc15mzh7p1iykip0jpxldz81yz946vrgvhwmfl8w3z5kgjjgx3n";
+    sha256 = "1v74qb7jlfw7kbbb8wi4zcr3cyl8lhk1c1y28ny9ab7ip3jiqcdv";
   };
 
   propagatedBuildInputs =  [
