From: "regnat" <rg@regnat.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.pafy: 0.5.2 -> 0.5.3.1
Date: Wed, 20 Sep 2017 09:38:38 +0000
Message-ID: <29588.patch.e3a9175920fe@nixpkgs.nixlore.dev>
In-Reply-To: <29588@nixpkgs.nixlore.dev>
References: <29588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29588/commits/e3a9175920fe4a91ea846307f564c6615ef64215
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc55c414aa05..63b81e59348a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25835,11 +25835,11 @@ EOF
 
   pafy = buildPythonPackage rec {
     name = "pafy-${version}";
-    version = "0.5.2";
+    version = "0.5.3.1";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pafy/${name}.tar.gz";
-      sha256 = "1ckvrypyvb7jbqlgwdz0y337ajagjv7dgxyns326nqwypn1wpq0i";
+      sha256 = "1a7dxi95m1043rxx1r5x3ngb66nwlq6aqcasyqqjzmmmjps4zrim";
     };
 
     # No tests included in archive
