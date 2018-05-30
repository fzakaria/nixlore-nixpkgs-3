From: "Udo Spallek" <udono@virtual-things.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trytond: 4.8.0 -> 4.8.1
Date: Wed, 30 May 2018 19:34:48 +0000
Message-ID: <41280.patch.93555b0c199d@nixpkgs.nixlore.dev>
In-Reply-To: <41280@nixpkgs.nixlore.dev>
References: <41280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41280/commits/93555b0c199d5e1f2025e1792642f99d21dfa69a
X-GitHub-Login: udono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/trytond/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/trytond/default.nix b/pkgs/applications/office/trytond/default.nix
index 31c6a7059fc0..d1b3cb1b1a17 100644
--- a/pkgs/applications/office/trytond/default.nix
+++ b/pkgs/applications/office/trytond/default.nix
@@ -5,10 +5,10 @@ with stdenv.lib;
 
 python2Packages.buildPythonApplication rec {
   pname = "trytond";
-  version = "4.8.0";
+  version = "4.8.1";
   src = python2Packages.fetchPypi {
     inherit pname version;
-    sha256 = "114c0ea15b8395117bf8c669b7da8af4961001297fbd034c780a42a40e079e3a";
+    sha256 = "8e72a24bdf2fd090c5e12ce5f73a00322e31519608b31db44d7bb76382078db9";
   };
 
   # Tells the tests which database to use
