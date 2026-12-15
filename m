From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mill-local: 0.7.0 -> 0.8.1
Date: Tue, 15 Dec 2026 01:25:26 +0000
Message-ID: <602598.patch.dc43288b5ab9@nixpkgs.nixlore.dev>
In-Reply-To: <602598@nixpkgs.nixlore.dev>
References: <602598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602598/commits/dc43288b5ab9310372227d590054f7297540d506
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mill-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mill-local/default.nix b/pkgs/development/python-modules/mill-local/default.nix
index f4c56a518b88..7ee4f9c4c4e7 100644
--- a/pkgs/development/python-modules/mill-local/default.nix
+++ b/pkgs/development/python-modules/mill-local/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mill-local";
-  version = "0.7.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyMillLocal";
     tag = finalAttrs.version;
-    hash = "sha256-KlytsnjzeWJGF2k+vBhj75AMNxTfCiboF/xV7ROzSRs=";
+    hash = "sha256-i9EnVbNT0fj6WQk3IjXNnbpZ+YXY6Hn8W/A3xyJQ7HY=";
   };
 
   buildInputs = [ setuptools_80 ];
