From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] pythonPackages.py-gfm: Shorten length of description
Date: Tue, 13 Nov 2018 21:44:46 +0000
Message-ID: <50328.patch.9e0430cb9197@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/9e0430cb91971a8e26dd02f4d4b391b0dd55a093
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-gfm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-gfm/default.nix b/pkgs/development/python-modules/py-gfm/default.nix
index ecdbae69411c..4fe5e5bfc39d 100644
--- a/pkgs/development/python-modules/py-gfm/default.nix
+++ b/pkgs/development/python-modules/py-gfm/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = https://github.com/zopieux/py-gfm;
-    description = "This is an implementation of GitHub-Flavored Markdown written as an extension to the Python Markdown library. It aims for maximal compatibility with GitHub's rendering.";
+    description = "GitHub-Flavored Markdown as an extension to the Python Markdown library.";
     license = licenses.bsd3;
   };
 }
