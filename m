From: "Udo Spallek" <udono@virtual-things.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tryton: 4.8.3 -> 4.8.4
Date: Tue, 07 Aug 2018 07:47:26 +0000
Message-ID: <44594.patch.da670ed2975a@nixpkgs.nixlore.dev>
In-Reply-To: <44594@nixpkgs.nixlore.dev>
References: <44594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44594/commits/da670ed2975aaa96ca2adb1b6a3327a7fcef74cb
X-GitHub-Login: udono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/tryton/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/tryton/default.nix b/pkgs/applications/office/tryton/default.nix
index ec9528bdbf0c..8037cc636ae0 100644
--- a/pkgs/applications/office/tryton/default.nix
+++ b/pkgs/applications/office/tryton/default.nix
@@ -14,10 +14,10 @@ with stdenv.lib;
 
 python2Packages.buildPythonApplication rec {
   pname = "tryton";
-  version = "4.8.3";
+  version = "4.8.4";
   src = python2Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1e2862bbe7c943afbbdf2232cdc55f75d2357640115c7f1483f0814b2c5a6882";
+    sha256 = "6cf3091424853e1270d61f3a9b15ad8e6b36a44c28becf216c324ca8dc1474b0";
   };
   nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
   propagatedBuildInputs = with python2Packages; [
