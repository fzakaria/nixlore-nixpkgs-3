From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.grpcio-reflection: 1.85.1 -> 1.86.0
Date: Sun, 13 Dec 2026 23:22:44 +0000
Message-ID: <602114.patch.e0822bdde2b7@nixpkgs.nixlore.dev>
In-Reply-To: <602114@nixpkgs.nixlore.dev>
References: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114/commits/e0822bdde2b7fe38f1b3ca5be9a9eec39580741f
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpcio-reflection/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-reflection/default.nix b/pkgs/development/python-modules/grpcio-reflection/default.nix
index 5d9431b72ed5..3e20ec97aa7f 100644
--- a/pkgs/development/python-modules/grpcio-reflection/default.nix
+++ b/pkgs/development/python-modules/grpcio-reflection/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-reflection";
-  version = "1.85.1";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_reflection";
     inherit version;
-    hash = "sha256-oyV/NcyBfjcs/jMLo0EfwMYfI7CalN0tj5EYWVXFUzw=";
+    hash = "sha256-qoje9agiVEzoW8IRKhDhYp/ooLbZiyrPmDFQGgE/rI0=";
   };
 
   build-system = [ setuptools ];
