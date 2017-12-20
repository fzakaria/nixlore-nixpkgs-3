From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmensamenu: 1.1.0 -> 1.1.1
Date: Wed, 20 Dec 2017 11:03:13 +0000
Message-ID: <32888.patch.0f6bc0e87076@nixpkgs.nixlore.dev>
In-Reply-To: <32888@nixpkgs.nixlore.dev>
References: <32888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32888/commits/0f6bc0e870766748a74126c6aa38deb3539203ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dmensamenu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/dmensamenu/default.nix b/pkgs/applications/misc/dmensamenu/default.nix
index e83d07ef1c88..924b95d8b6a9 100644
--- a/pkgs/applications/misc/dmensamenu/default.nix
+++ b/pkgs/applications/misc/dmensamenu/default.nix
@@ -2,7 +2,7 @@
 
 buildPythonApplication rec {
   name = "dmensamenu-${version}";
-  version = "1.1.0";
+  version = "1.1.1";
 
   propagatedBuildInputs = [
     requests
@@ -13,7 +13,7 @@ buildPythonApplication rec {
     owner = "dotlambda";
     repo = "dmensamenu";
     rev = version;
-    sha256 = "126gidid53blrpfq1vd85iim338qrk7n8r4nyhh2hvsi7cfaab1y";
+    sha256 = "0gc23k2zbv9zfc0v27y4spiva8cizxavpzd5pch5qbawh2lak6a3";
   };
 
   meta = with stdenv.lib; {
