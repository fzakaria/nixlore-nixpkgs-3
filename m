From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdfium2: 5.15.2 -> 5.16.1
Date: Sun, 27 Dec 2026 12:27:14 +0000
Message-ID: <608028.patch.ef92be5fe2e6@nixpkgs.nixlore.dev>
In-Reply-To: <608028@nixpkgs.nixlore.dev>
References: <608028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608028/commits/ef92be5fe2e691890a7f77f6b55fbe8f9db6b4ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypdfium2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
index a853f3db30da..05807e2217f2 100644
--- a/pkgs/development/python-modules/pypdfium2/default.nix
+++ b/pkgs/development/python-modules/pypdfium2/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pypdfium2";
-  version = "5.15.2";
+  version = "5.16.1";
   pyproject = true;
 
   # Use pypi source distribution because it includes their ctypegen fork,
   # which saves us some hassle keeping multiple checkouts aligned.
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AYUZO73wzDnwvzGVTCXxLtuBBIvLYo6k/D3M+NLOKu8=";
+    hash = "sha256-0PuCvFdG//0ZlDsrcaDZgvc9gzkmpSpgelu7g8gbIAo=";
   };
 
   build-system = [
