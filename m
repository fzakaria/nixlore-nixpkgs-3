From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reportlab: 5.1.3 -> 5.2.0
Date: Thu, 24 Dec 2026 11:17:44 +0000
Message-ID: <606862.patch.f5d72605047e@nixpkgs.nixlore.dev>
In-Reply-To: <606862@nixpkgs.nixlore.dev>
References: <606862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606862/commits/f5d72605047e1ba16899089fc420320010b7b04d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 76047bee1f02..8e906d594055 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -17,7 +17,7 @@ let
 in
 buildPythonPackage rec {
   pname = "reportlab";
-  version = "5.1.3";
+  version = "5.2.0";
   pyproject = true;
 
   # See https://bitbucket.org/pypy/compatibility/wiki/reportlab%20toolkit
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jmotD7SEEHLyFKFH3MTqY56OJ2806XQvvRAoSVvXqmo=";
+    hash = "sha256-S7kn/au/9uxS1M31OiZoOIxakmHlCXl3gncsnNJaHaI=";
   };
 
   postPatch = ''
