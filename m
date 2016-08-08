From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.virtualenv: 13.1.2 -> 15.0.2
Date: Mon, 08 Aug 2016 06:38:01 +0000
Message-ID: <17590.patch.8dc22c373d3a@nixpkgs.nixlore.dev>
In-Reply-To: <17590@nixpkgs.nixlore.dev>
References: <17590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17590/commits/8dc22c373d3afd44c91379b008da9449d3e2e25a
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5fdec46277d..46045e545ff8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23997,11 +23997,11 @@ in modules // {
   };
 
   virtualenv = buildPythonPackage rec {
-    name = "virtualenv-13.1.2";
+    name = "virtualenv-15.0.2";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/v/virtualenv/${name}.tar.gz";
-      sha256 = "1p732accxwqfjbdna39k8w8lp9gyw91vr4kzkhm8mgfxikqqxg5a";
+      sha256 = "0rvis57rsdn8z0y8914sad96v8856l3z6q520jx8yaddv4r0zd7s";
     };
 
     pythonPath = [ self.recursivePthLoader ];
