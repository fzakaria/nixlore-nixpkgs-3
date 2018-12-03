From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python: pymongo: 2.9.1 -> 2.9.5
Date: Mon, 03 Dec 2018 11:21:36 +0000
Message-ID: <51444.patch.3e563523a8dd@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444/commits/3e563523a8dd3955a875a9c7237fcda94c08fe1a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymongo/2_9_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo/2_9_1.nix b/pkgs/development/python-modules/pymongo/2_9_1.nix
index 181d99a93f6f..8e0b0858754d 100644
--- a/pkgs/development/python-modules/pymongo/2_9_1.nix
+++ b/pkgs/development/python-modules/pymongo/2_9_1.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "pymongo";
-  version = "2.9.1";
+  version = "2.9.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1nrr1fxyrlxd69bgxl7bvaj2j4z7v3zaciij5sbhxg0vqiz6ny50";
+    sha256 = "912516ac6a355d7624374a38337b8587afe3eb535c0a5456b3bd12df637a6e70";
   };
 
   # Tests call a running mongodb instance
