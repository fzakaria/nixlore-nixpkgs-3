From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xcffib: 1.12.0 -> 1.14.0
Date: Fri, 18 Dec 2026 11:37:29 +0000
Message-ID: <604175.patch.807374b95dcf@nixpkgs.nixlore.dev>
In-Reply-To: <604175@nixpkgs.nixlore.dev>
References: <604175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604175/commits/807374b95dcfec28ff70c0abcdbc4c10330dc51f
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xcffib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index ef40831c9516..ee797a419979 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -9,15 +9,14 @@
   xeyes,
   xvfb,
 }:
-
 buildPythonPackage rec {
   pname = "xcffib";
-  version = "1.12.0";
+  version = "1.14.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Q0Ut5QnBJk1bzqS8Alyhv2gnLSQO8m0zQLRuEfY9PUo=";
+    hash = "sha256-GsMtBRp2kbKSLnlg8E5CF2JsGXQsO3ihLLeO2j5uqXc=";
   };
 
   postPatch = ''
