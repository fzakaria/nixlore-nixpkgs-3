From: "Adam Finn Tulinius" <mail@adamtulinius.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gmpy: update homepage
Date: Tue, 18 Sep 2018 12:26:00 +0000
Message-ID: <46829.patch.74d1f4c20b8a@nixpkgs.nixlore.dev>
In-Reply-To: <46829@nixpkgs.nixlore.dev>
References: <46829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46829/commits/74d1f4c20b8aec44da2e57d5ce85393314876bf5
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gmpy/default.nix b/pkgs/development/python-modules/gmpy/default.nix
index 81af4b5e5501..73f1175e0bd6 100644
--- a/pkgs/development/python-modules/gmpy/default.nix
+++ b/pkgs/development/python-modules/gmpy/default.nix
@@ -19,6 +19,6 @@ buildPythonPackage {
 
   meta = {
     description = "GMP or MPIR interface to Python 2.4+ and 3.x";
-    homepage = http://code.google.com/p/gmpy/;
+    homepage = https://github.com/aleaxit/gmpy/;
   };
 }
