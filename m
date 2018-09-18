From: "Adam Finn Tulinius" <mail@adamtulinius.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gmpy2: update homepage
Date: Tue, 18 Sep 2018 12:30:07 +0000
Message-ID: <46831.patch.c7e35b256c77@nixpkgs.nixlore.dev>
In-Reply-To: <46831@nixpkgs.nixlore.dev>
References: <46831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46831/commits/c7e35b256c773e4df700e61385a832428211859b
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index 5d1f82356a01..a03188bb8f2c 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage {
 
   meta = with stdenv.lib; {
     description = "GMP/MPIR, MPFR, and MPC interface to Python 2.6+ and 3.x";
-    homepage = http://code.google.com/p/gmpy/;
+    homepage = https://github.com/aleaxit/gmpy/;
     license = licenses.gpl3Plus;
   };
 }
