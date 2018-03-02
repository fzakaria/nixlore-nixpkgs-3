From: "Andrey Golovizin" <ag@sologoc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.pymetar: 0.20 -> 0.21
Date: Fri, 02 Mar 2018 16:02:08 +0000
Message-ID: <36224.patch.a862a0e55959@nixpkgs.nixlore.dev>
In-Reply-To: <36224@nixpkgs.nixlore.dev>
References: <36224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36224/commits/a862a0e559593623b4f965bd9042490ec42dab22
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04ac8cecc463..e8a9f7b24736 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12420,13 +12420,13 @@ in {
   pymetar = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "pymetar";
-    version = "0.20";
+    version = "0.21";
 
     disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/${pname}/${name}.tar.gz";
-      sha256 = "1rxyg9465cp6nc47pqxqf092wmbvv2zhffzvaf2w74laal43pgxw";
+      sha256 = "1sh3nm5ilnsgpnzbb2wv4xndnizjayw859qp72798jadqpcph69k";
     };
 
     meta = {
