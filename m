From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python: zdaemon: 4.0.0 -> 4.3
Date: Sun, 04 Nov 2018 10:44:27 +0000
Message-ID: <49741.patch.a8de2d66e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <49741@nixpkgs.nixlore.dev>
References: <49741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49741/commits/a8de2d66e9a4c4124a9dd7c70a9432a3aa024b67
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zbaemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zbaemon/default.nix b/pkgs/development/python-modules/zbaemon/default.nix
index 1a7627bf5dd9..c15e46e5d0d8 100644
--- a/pkgs/development/python-modules/zbaemon/default.nix
+++ b/pkgs/development/python-modules/zbaemon/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "zdaemon";
-  version = "4.0.0";
+  version = "4.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "82d7eaa4d831ff1ecdcffcb274f3457e095c0cc86e630bc72009a863c341ab9f";
+    sha256 = "f249fc6885646d165d7d6b228a7b71f5170fc7117de9e0688271f8fb97840f72";
   };
 
   propagatedBuildInputs = [ zconfig ];
