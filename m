From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python: pygal: 2.3.1 -> 2.4.0
Date: Mon, 12 Nov 2018 13:19:25 +0000
Message-ID: <50269.patch.67394b2b8b26@nixpkgs.nixlore.dev>
In-Reply-To: <50269@nixpkgs.nixlore.dev>
References: <50269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50269/commits/67394b2b8b26775b3dcb38a378000d5a189fd205
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
index d1a25caabbee..8336640443bc 100644
--- a/pkgs/development/python-modules/pygal/default.nix
+++ b/pkgs/development/python-modules/pygal/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "pygal";
-  version = "2.3.1";
+  version = "2.4.0";
 
   doCheck = !isPyPy;  # one check fails with pypy
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "7ba5a191233d0c2d8bf4b4d26b06e42bd77483a59ba7d3e5b884d81d1a870667";
+    sha256 = "9204f05380b02a8a32f9bf99d310b51aa2a932cba5b369f7a4dc3705f0a4ce83";
   };
 
   buildInputs = [ flask pyquery pytest ];
