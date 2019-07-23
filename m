From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jsondiff: 1.1.2 -> 1.2.0
Date: Tue, 23 Jul 2019 21:19:58 +0000
Message-ID: <65316.patch.c555bc38a34b@nixpkgs.nixlore.dev>
In-Reply-To: <65316@nixpkgs.nixlore.dev>
References: <65316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65316/commits/c555bc38a34b899dfba66663a18c7ea343935b5e
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsondiff/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsondiff/default.nix b/pkgs/development/python-modules/jsondiff/default.nix
index fd31dc93fbfa..73017ee68b10 100644
--- a/pkgs/development/python-modules/jsondiff/default.nix
+++ b/pkgs/development/python-modules/jsondiff/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "jsondiff";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "7e18138aecaa4a8f3b7ac7525b8466234e6378dd6cae702b982c9ed851d2ae21";
+    sha256 = "00v3689175aqzdscrxpffm712ylp8jvcpqdg51ca22ni6721p51l";
   };
 
   # No tests
@@ -20,5 +20,4 @@ buildPythonPackage rec {
     homepage = https://github.com/ZoomerAnalytics/jsondiff;
     license = lib.licenses.mit;
   };
-
-}
\ No newline at end of file
+}
