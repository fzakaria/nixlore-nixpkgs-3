From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-spelling: 8.0.3 -> 9.3.2
Date: Thu, 31 Dec 2026 20:54:53 +0000
Message-ID: <609954.patch.1996c14461b3@nixpkgs.nixlore.dev>
In-Reply-To: <609954@nixpkgs.nixlore.dev>
References: <609954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609954/commits/1996c14461b333a0daf16d93841b1bce5103ce09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-spelling/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index 3fec01f6ca1f..dd656c26a3aa 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "sphinxcontrib-spelling";
-  version = "8.0.3";
+  version = "9.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sphinx-contrib";
     repo = "spelling";
     tag = version;
-    hash = "sha256-JCDocpEbkkAhlhTZ/GverzDWyFXru4Yj2hZPUyy2dzc=";
+    hash = "sha256-onJe+wadyNnZR7HPrlfipRKB4jTK+/J2Y1iLpXUyc9U=";
   };
 
   nativeBuildInputs = [
