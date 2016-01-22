From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] pythonPackages.pygraphviz: 1.3 -> 1.3.1
Date: Fri, 22 Jan 2016 18:01:50 +0000
Message-ID: <12552.patch.97762604753b@nixpkgs.nixlore.dev>
In-Reply-To: <12552@nixpkgs.nixlore.dev>
References: <12552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12552/commits/97762604753bb25a3feec511059050c7b5126f8c
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 858daabf4734..de738a619a4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11439,12 +11439,12 @@ in modules // {
   };
 
   pygraphviz = buildPythonPackage rec {
-    version = "1.3";
+    version = "1.3.1";
     name = "pygraphviz-${version}";
 
     src = pkgs.fetchurl {
       url = "https://github.com/pygraphviz/pygraphviz/archive/${name}.tar.gz";
-      sha256 = "1fhn123hy4qj0zmmmbx0q0r4hwikay13yirsp74niiw5d52y7ib8";
+      sha256 = "7c294cbc9d88946be671cc0d8602aac176d8c56695c0a7d871eadea75a958408";
     };
 
     buildInputs = with self; [ doctest-ignore-unicode ];
