From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-hcl2: 7.3.1 -> 8.3.0
Date: Wed, 08 Apr 2026 14:16:21 +0000
Message-ID: <507956.patch.a48340350f58@nixpkgs.nixlore.dev>
In-Reply-To: <507956@nixpkgs.nixlore.dev>
References: <507956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507956/commits/a48340350f58052740eb1575d2aaa6f9c1708104
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-hcl2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hcl2/default.nix b/pkgs/development/python-modules/python-hcl2/default.nix
index 45366f2811a3..06090d228a0e 100644
--- a/pkgs/development/python-modules/python-hcl2/default.nix
+++ b/pkgs/development/python-modules/python-hcl2/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-hcl2";
-  version = "7.3.1";
+  version = "8.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amplify-education";
     repo = "python-hcl2";
     tag = "v${version}";
-    hash = "sha256-aHaDZvgpiINUEdSYlUVwa0l80mujb9F04eboAdiuzDc=";
+    hash = "sha256-YF1469/PkDma++dDqy/p9aWBQqdrQaH+tPpw03+c620=";
   };
 
   build-system = [
