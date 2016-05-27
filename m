From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] beancount: 2016-04-10 -> 2016-05-27
Date: Fri, 27 May 2016 13:08:12 +0000
Message-ID: <15753.patch.76803b1ad82f@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/76803b1ad82fdb92cebc2e74a46007074c96d91a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/beancount/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/beancount/default.nix b/pkgs/applications/office/beancount/default.nix
index 8811183dfc8f..02169b932921 100644
--- a/pkgs/applications/office/beancount/default.nix
+++ b/pkgs/applications/office/beancount/default.nix
@@ -1,14 +1,13 @@
 { stdenv, fetchhg, pkgs, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
-  version = "2016-04-10-b5721f1c6f01bd168a5781652e5e3167f7f8ceb3";
+  version = "2016-05-27-0d9321ab5322ced861bd7254af3fa81df5652ca0";
   name = "beancount-${version}";
-  namePrefix = "";
 
   src = fetchhg {
     url = "https://bitbucket.org/blais/beancount";
-    rev = "b5721f1c6f01bd168a5781652e5e3167f7f8ceb3";
-    sha256 = "10nv3p9cix7yp23a9hnq5163rpl8cfs3hv75h90ld57dc24nxzn2";
+    rev = "0d9321ab5322ced861bd7254af3fa81df5652ca0";
+    sha256 = "0kav53dlmqicb1vsf9c0ail8fxjqkyq8jqna98ckd1g7mylfzvxy";
   };
 
   buildInputs = with pythonPackages; [ nose ];
