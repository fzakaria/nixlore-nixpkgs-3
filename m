From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loro: 1.17.1 -> 1.21.3
Date: Tue, 29 Dec 2026 09:53:02 +0000
Message-ID: <608863.patch.afb816fdb974@nixpkgs.nixlore.dev>
In-Reply-To: <608863@nixpkgs.nixlore.dev>
References: <608863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608863/commits/afb816fdb974fd49a90b9eda0a6f108dcb28f4d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/loro/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
index 96191a290a7c..1eaaa8c59608 100644
--- a/pkgs/development/python-modules/loro/default.nix
+++ b/pkgs/development/python-modules/loro/default.nix
@@ -8,17 +8,17 @@
 
 buildPythonPackage rec {
   pname = "loro";
-  version = "1.17.1";
+  version = "1.21.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-aXFyehLvLYwjLjrVTZ0Ao/vQR3TROwrg50TQpgtlGEM=";
+    hash = "sha256-B6YZbgOKHbt8nXKkKp+mgwdt4/YKLRybEtBnJJKjMCw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-/sApOFiC+n3yKhVW8v8FhT1k5BcS0xhiBaCHMfUyKgc=";
+    hash = "sha256-qae+4NoyGbsCft3nwdlxYhUBPhynuuOHjKwXE1I455I=";
   };
 
   build-system = [
