From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jc: 1.26.3 -> 1.27.0
Date: Thu, 24 Dec 2026 01:07:30 +0000
Message-ID: <606725.patch.2dcfb67b55cc@nixpkgs.nixlore.dev>
In-Reply-To: <606725@nixpkgs.nixlore.dev>
References: <606725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606725/commits/2dcfb67b55ccd358c07e2d1fdb81d2004231a059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
index d68752724bae..c3cb07e94334 100644
--- a/pkgs/development/python-modules/jc/default.nix
+++ b/pkgs/development/python-modules/jc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "jc";
-  version = "1.26.3";
+  version = "1.27.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
     repo = "jc";
     tag = "v${version}";
-    hash = "sha256-2D3VcbgNnuyocS7jspQWm+FL5N9YA/NfT1YB9NPWLX0=";
+    hash = "sha256-CWr3S56PD37eV/mn9d3Q7675sapBp+bJ4jX0XlZmseY=";
   };
 
   propagatedBuildInputs = [
