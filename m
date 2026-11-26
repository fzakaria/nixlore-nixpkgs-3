From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.tree-sitter-c-sharp: 0.23.5 -> 0.24.0
Date: Thu, 26 Nov 2026 14:40:48 +0000
Message-ID: <593662.patch.f3878f9a32aa@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/f3878f9a32aabfeb3c88ba7ecc652d5529f139ec
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144048.shBR6dxvWIRd845af178VyHspekyy30nVM0fzlRTEk4@z>

---
 .../python-modules/tree-sitter-c-sharp/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
index dbb7d60eef0c..99c83b21edd2 100644
--- a/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-c-sharp/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter-c-sharp";
-  version = "0.23.5";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "tree-sitter-c-sharp";
     tag = "v${version}";
-    hash = "sha256-N5AAlwQFGGi47cj0m7Te08bA486gwY6NBOx4Qcy4lpo=";
+    hash = "sha256-O1gIlpFNJOao/JsKgYkXxwkxLro0y5pPFIlEZhxfQyg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-fPjCguwWE+beoOiLR2EyMtogiv1JRXI8NP4vCuvGHss=";
+    hash = "sha256-lV5uG7l+VFDtOL+xLpKaNuIXhB/H72d7gmZ+AuclWLU=";
   };
 
   build-system = [
