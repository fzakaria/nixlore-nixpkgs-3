From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] elpa-packages: 2018-01-08
Date: Mon, 08 Jan 2018 18:03:30 +0000
Message-ID: <33622.patch.2da2275ca1fe@nixpkgs.nixlore.dev>
In-Reply-To: <33622@nixpkgs.nixlore.dev>
References: <33622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33622/commits/2da2275ca1fe3ce2147718f25ad698669b8a46df
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
 - org - removed from elpa
---
 .../editors/emacs-modes/elpa-generated.nix    | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/elpa-generated.nix b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
index 9c3be2e6ac18..6a438672601b 100644
--- a/pkgs/applications/editors/emacs-modes/elpa-generated.nix
+++ b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
@@ -768,10 +768,10 @@
     el-search = callPackage ({ elpaBuild, emacs, fetchurl, lib, stream }:
     elpaBuild {
         pname = "el-search";
-        version = "1.4.0.12";
+        version = "1.4.0.14";
         src = fetchurl {
-          url = "https://elpa.gnu.org/packages/el-search-1.4.0.12.tar";
-          sha256 = "140p1ian8dwip6305spg4rvm3rqxhznlq0w5msixw6ykwm735a8z";
+          url = "https://elpa.gnu.org/packages/el-search-1.4.0.14.tar";
+          sha256 = "1qc30dia59i2bklhivfhmsghirnpgz5mvcjdc78n0r8nizb68jfp";
         };
         packageRequires = [ emacs stream ];
         meta = {
@@ -1595,19 +1595,6 @@
           license = lib.licenses.free;
         };
       }) {};
-    org = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
-        pname = "org";
-        version = "20171225";
-        src = fetchurl {
-          url = "https://elpa.gnu.org/packages/org-20171225.tar";
-          sha256 = "0jq410l1d4gz8qz01kmpgf9n77hghnknbcmhhznnq4dxiypgigc2";
-        };
-        packageRequires = [];
-        meta = {
-          homepage = "https://elpa.gnu.org/packages/org.html";
-          license = lib.licenses.free;
-        };
-      }) {};
     osc = callPackage ({ elpaBuild, fetchurl, lib }: elpaBuild {
         pname = "osc";
         version = "0.1";
