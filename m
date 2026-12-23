From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.aioaudiobookshelf: 0.1.25 -> 0.2.2
Date: Wed, 23 Dec 2026 16:08:14 +0000
Message-ID: <606534.patch.4b7f7ca84777@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/4b7f7ca84777ddbbe8e07dcad75175905ce3843b
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160814.iTjP0JUOw36kCRPF6uaN5GjMvKRjWk3H97BaJRc45fg@z>

---
 pkgs/development/python-modules/aioaudiobookshelf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioaudiobookshelf/default.nix b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
index 91bc1c68ba98..27afd24c1454 100644
--- a/pkgs/development/python-modules/aioaudiobookshelf/default.nix
+++ b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aioaudiobookshelf";
-  version = "0.1.25";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "aioaudiobookshelf";
     tag = version;
-    hash = "sha256-i5S9rrC4Ap4RG7PEfqCiS3wNw7drlI0cvbWwm8Lx1hA=";
+    hash = "sha256-cAb8CUiIuMbBdJZqLFoLbHjTJXzS2t5/BODibHJ4XQo=";
   };
 
   build-system = [
