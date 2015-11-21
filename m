From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix licenses
Date: Sat, 21 Nov 2015 17:24:02 +0000
Message-ID: <11189.patch.367170236df8@nixpkgs.nixlore.dev>
In-Reply-To: <11189@nixpkgs.nixlore.dev>
References: <11189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11189/commits/367170236df84f22c54dc46d3fbf369886ed8639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0c5277274d3..04d68744dabd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9232,7 +9232,7 @@ let
     meta = {
       description = "A module for monitoring memory usage of a python program";
       homepage = http://pypi.python.org/pypi/memory_profiler;
-      license = licenses.bsd;
+      license = licenses.bsd3;
     };
   };
 
@@ -10176,7 +10176,7 @@ let
     meta = {
       homepage = http://nipy.org/nipype/;
       description = "Neuroimaging in Python: Pipelines and Interfaces";
-      license = "BSD";
+      license = licenses.bsd3;
     };
   };
 
@@ -13540,7 +13540,7 @@ let
     meta = {
       homepage = http://babel.edgewall.org;
       description = "A collection of tools for internationalizing Python applications";
-      license = "BSD";
+      license = licenses.bsd3;
       maintainers = with maintainers; [ garbas ];
     };
   });
