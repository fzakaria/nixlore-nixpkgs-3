From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] additional meta fixes
Date: Wed, 13 Dec 2017 00:32:49 +0000
Message-ID: <32620.patch.a26894217405@nixpkgs.nixlore.dev>
In-Reply-To: <32620@nixpkgs.nixlore.dev>
References: <32620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32620/commits/a268942174056d7133a08bf4a35db108967037d8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/languagetool/default.nix | 2 +-
 pkgs/top-level/python-packages.nix       | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
index 8aed674a644a..03f69d1fd1ec 100644
--- a/pkgs/tools/text/languagetool/default.nix
+++ b/pkgs/tools/text/languagetool/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
       edwtjo
       jgeerds
     ];
-    descrption = "A proofreading program for English, French German, Polish, and more";
+    description = "A proofreading program for English, French German, Polish, and more";
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a4a3186b511..085e8fd5efb8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6313,7 +6313,7 @@ in {
     meta = {
       description = "A Task-Based Parallelization Framework";
       license = licenses.mit;
-      url = https://jug.readthedocs.io/;
+      homepage = https://jug.readthedocs.io/;
       maintainers = with maintainers; [ luispedro ];
     };
   };
@@ -18546,7 +18546,7 @@ in {
       description = "Download files using requests and save them to a target path";
       homepage = https://www.github.com/takluyver/requests_download;
       license = licenses.mit;
-      maintainer = maintainers.fridh;
+      maintainers = [ maintainers.fridh ];
     };
   };
 
@@ -22125,7 +22125,7 @@ in {
       description = "Collection of utilities for interacting with PyPI";
       homepage = https://github.com/pypa/twine;
       license = licenses.asl20;
-      maintainer = with maintainers; [ fridh ];
+      maintainers = with maintainers; [ fridh ];
     };
   };
 
@@ -26991,7 +26991,7 @@ EOF
       description = "Read and write ZIP files - backport of the zipfile module from Python 3.6";
       homepage = https://gitlab.com/takluyver/zipfile36;
       license = licenses.psfl;
-      maintainer = maintainers.fridh;
+      maintainers = [ maintainers.fridh ];
     };
   };
 
