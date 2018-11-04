From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python: wptserve: 1.4.0 -> 2.0
Date: Sun, 04 Nov 2018 10:44:17 +0000
Message-ID: <49741.patch.8f2b57f5055e@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741/commits/8f2b57f5055eabbb73bd010e85ad9c07bc6f6565
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wptserve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wptserve/default.nix b/pkgs/development/python-modules/wptserve/default.nix
index 32145623e4da..8ae617830f17 100644
--- a/pkgs/development/python-modules/wptserve/default.nix
+++ b/pkgs/development/python-modules/wptserve/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "wptserve";
-  version = "1.4.0";
+  version = "2.0";
 
   disabled = isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0rkq4dpl41hx64m3ad0bwn0r5i7sf8qpgazgkq905j3wgk5aaspg";
+    sha256 = "9d0c6adc279748abea81ac12b7a2cac97ebbdd87826dc11f6dbd85b781e9442a";
   };
 
   propagatedBuildInputs = [ ];
