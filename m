From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylibsrtp: 1.0.0 -> 1.2.0
Date: Wed, 02 Dec 2026 17:59:39 +0000
Message-ID: <596733.patch.04685ec13bf4@nixpkgs.nixlore.dev>
In-Reply-To: <596733@nixpkgs.nixlore.dev>
References: <596733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596733/commits/04685ec13bf47cfe94a857775d302ba6fe869af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylibsrtp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibsrtp/default.nix b/pkgs/development/python-modules/pylibsrtp/default.nix
index ae22699c2b1e..66fff9bbdef9 100644
--- a/pkgs/development/python-modules/pylibsrtp/default.nix
+++ b/pkgs/development/python-modules/pylibsrtp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pylibsrtp";
-  version = "1.0.0";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "pylibsrtp";
     tag = version;
-    hash = "sha256-Q8EyGAJKkq14sqSEMWLB8arKvj/wuALK/XwOZ27F1nQ=";
+    hash = "sha256-Q3JAiQnEyxS7+5rlEhHYIgo19msWxhB2LNeGlTuLt/Y=";
   };
 
   build-system = [
