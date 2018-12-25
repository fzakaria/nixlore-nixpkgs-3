From: "Andrey Komarov" <taukus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.intelhex: 2.1 -> 2.2.1
Date: Tue, 25 Dec 2018 23:29:56 +0000
Message-ID: <52878.patch.8ba5974f47ca@nixpkgs.nixlore.dev>
In-Reply-To: <52878@nixpkgs.nixlore.dev>
References: <52878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52878/commits/8ba5974f47ca347d878c1fc5e56f70cbf7881c9a
X-GitHub-Login: andrey-komarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intelhex/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/intelhex/default.nix b/pkgs/development/python-modules/intelhex/default.nix
index 82b5880f4658..6e18dcf37210 100644
--- a/pkgs/development/python-modules/intelhex/default.nix
+++ b/pkgs/development/python-modules/intelhex/default.nix
@@ -6,17 +6,17 @@
 
 buildPythonPackage rec {
   pname = "intelhex";
-  version = "2.1";
+  version = "2.2.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0k5l1mn3gv1vb0jd24ygxksx8xqr57y1ivgyj37jsrwpzrp167kw";
+    sha256 = "009d8511e0d50639230c39af9607deee771cf026f67ef7507a8c3fd4fa927832";
   };
 
   patches = [
     (fetchurl {
-      url = https://github.com/bialix/intelhex/commit/f251aef214daa2116e15ff7f7dcec1639eb12d5b.patch;
-      sha256 = "02i15qjmcz7mwbwvyj3agl5y7098rag2iwypdilkaadhbslsl9b9";
+      url = https://github.com/bialix/intelhex/commit/1597874d2bce3e5cefa1c0bf10cf2e98b6181337.patch;
+      sha256 = "19a5b535brgpsm1y9b37i4465k0z7skxijw44ykv7kpirh8mzxaq";
     })
   ];
 
