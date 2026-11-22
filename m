From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylsqpack: 0.3.24 -> 1.1.1
Date: Sun, 22 Nov 2026 08:01:32 +0000
Message-ID: <591631.patch.5be5374a36ac@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/5be5374a36ac76893fa01c4497483705bd7a762e
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylsqpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylsqpack/default.nix b/pkgs/development/python-modules/pylsqpack/default.nix
index 16e84e80b6c6..4bbdbd4f6d7d 100644
--- a/pkgs/development/python-modules/pylsqpack/default.nix
+++ b/pkgs/development/python-modules/pylsqpack/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pylsqpack";
-  version = "1.0.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-RnStwsgzwccKNkVPV3Tp3vlPwxCeSoRk2ASvKiAwlXo=";
+    hash = "sha256-0g2SDMrIqsX/osZfooFrdvbRHEe5sBFFrXhvwjmcGzs=";
   };
 
   build-system = [ setuptools ];
